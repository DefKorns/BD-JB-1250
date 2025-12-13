#   Copyright (C) 2022 John Törnblom
#
# This program is free software; you can redistribute it and/or modify it
# under the terms of the GNU General Public License as published by
# the Free Software Foundation; either version 3 of the License, or
# (at your option) any later version.
#
# This program is distributed in the hope that it will be useful, but
# WITHOUT ANY WARRANTY; without even the implied warranty of
# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
# General Public License for more details.
#
# You should have received a copy of the GNU General Public License
# along with this program; see the file COPYING. If not see
# <http://www.gnu.org/licenses/>.

#
# Host tools
#
MAKEFILE_DIR	:= $(dir $(realpath $(lastword $(MAKEFILE_LIST))))
BDJSDK_HOME		?= $(MAKEFILE_DIR)/../../
BDSIGNER		:= $(BDJSDK_HOME)/host/bin/bdsigner
MAKEFS			:= $(BDJSDK_HOME)/host/bin/makefs
AVCHD_RESOURCES := $(BDJSDK_HOME)/resources/AVCHD
TARGET_LIB_PATH	:= $(BDJSDK_HOME)/target/lib
JAVA8_HOME		?= $(BDJSDK_HOME)/host/jdk8
JAVAC			:= $(JAVA8_HOME)/bin/javac
JAR				:= $(JAVA8_HOME)/bin/jar

export JAVA8_HOME

#
# Compilation artifacts
#
CLASSPATH		:= $(TARGET_LIB_PATH)/enhanced-stubs.zip:$(TARGET_LIB_PATH)/bdjstack.jar:$(TARGET_LIB_PATH)/rt.jar
SOURCES			:= $(wildcard src/org/bdj/*.java) \
					$(wildcard src/org/bdj/sandbox/*.java) \
					$(wildcard src/org/bdj/api/*.java)
JFLAGS			:= -Xlint:-options -source 1.4 -target 1.4
DISC			:= discdir
BD_JAR			:= $(DISC)/BDMV/JAR
BD_JAR_FILE		:= $(BD_JAR)/00000.jar

##
# Disc files (selectable payload)
PAYLOAD_TYPE ?= poops
DISC_LABEL		:= $(if $(filter $(PAYLOAD_TYPE),poops),PoopsLoader,LapseLoader)
PAYLOAD_JAR_SRC := $(if $(filter $(PAYLOAD_TYPE),poops),payloads/poops/Poops.jar,payloads/lapse/Lapse.jar)
PAYLOAD_JAR_DST := src/org/bdj/payload.jar
#
TMPL_DIRS		:= $(shell find $(AVCHD_RESOURCES)/ -type d)
TMPL_FILES		:= $(shell find $(AVCHD_RESOURCES)/ -type f)
DISC_DIRS		:= $(patsubst $(AVCHD_RESOURCES)%,$(DISC)%,$(TMPL_DIRS)) $(BD_JAR)
DISC_FILES		:= $(patsubst $(AVCHD_RESOURCES)%,$(DISC)%,$(TMPL_FILES)) $(BD_JAR_FILE)
TOOLCHECKS		:= $(JAVAC) $(JAR) $(MAKEFS) $(BDSIGNER)

.PHONY: all build check-tools help clean distclean iso

all: help

build: check-tools $(DISC_FILES) $(PAYLOAD_JAR_DST)
	$(RM) -r $(BD_JAR_FILE)
	$(MAKE) $(BD_JAR_FILE)
	@echo "All disc files and dependencies are ready (except ISO)."

check-tools:
	@for tool in $(TOOLCHECKS); do \
		command -v $$tool >/dev/null 2>&1 || { echo "Error: $$tool not found"; exit 1; }; \
	done

help:
	@echo "BD-JB-1252 $(if $(filter $(PAYLOAD_TYPE),poops),Poops,Lapse) Makefile Help"
	@echo ""
	@echo "Targets:"
	@echo "  all			- Show this help message (default)"
	@echo "  build			- Build everything except the ISO (payloads/$(PAYLOAD_TYPE) and disc files)"
	@echo "  iso			- Build only the ISO image (requires all dependencies built)"
	@echo "  clean			- Remove build artifacts"
	@echo "  distclean		- Remove all generated files, including payloads/$(PAYLOAD_TYPE) outputs"
	@echo "  help			- Show this help message"
	@echo ""
	@echo "Usage examples:"
	@echo "  make clean		# Remove build artifacts"
	@echo "  make build		# Build payloads/$(PAYLOAD_TYPE) and all disc files, but not the ISO"
	@echo "  make distclean	# Remove all generated files including payloads/$(PAYLOAD_TYPE)"
	@echo "  make iso		# Build only the ISO image (after 'make build')"

$(PAYLOAD_JAR_SRC):
ifeq ($(PAYLOAD_TYPE),poops)
	$(MAKE) -C payloads/poops
else ifeq ($(PAYLOAD_TYPE),lapse)
	$(MAKE) -C payloads/lapse
else
	$(error Unknown PAYLOAD_TYPE: $(PAYLOAD_TYPE))
endif

$(PAYLOAD_JAR_DST): $(PAYLOAD_JAR_SRC)
	cp -u $(PAYLOAD_JAR_SRC) $@

$(DISC):
	mkdir -p $(DISC_DIRS)

$(BD_JAR_FILE): $(DISC) $(SOURCES)
	$(JAVAC) $(JFLAGS) -cp $(CLASSPATH) $(SOURCES)
	$(JAR) cf $@ -C src/ .
	$(BDSIGNER) -keystore $(BDJSDK_HOME)/resources/sig.ks $@

$(DISC)/%: $(DISC)
	cp $(AVCHD_RESOURCES)/$* $@
	if [ "$*" = "BDMV/META/DL/bdmt_eng.xml" ]; then \
		sed -i 's/HenLoader LP/$(DISC_LABEL)/g' $@; \
	fi

iso: check-tools $(DISC_LABEL).iso

$(DISC_LABEL).iso: $(DISC_FILES)
	$(MAKEFS) -m 16m -t udf -o T=bdre,v=2.50,L=$(DISC_LABEL) $@ $(DISC)

clean:
	$(RM) -r META-INF $(DISC_LABEL).iso $(DISC) \
		src/org/bdj/*.class \
		src/org/bdj/sandbox/*.class \
		src/org/bdj/api/*.class

distclean: clean
	$(RM) -r $(PAYLOAD_JAR_SRC) payloads/$(PAYLOAD_TYPE)/build payloads/$(PAYLOAD_TYPE)/src/org/bdj/external/*.class payloads/references/src/org/bdj/external/*.class

