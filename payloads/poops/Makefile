JAR_NAME := Poops.jar
BUILD_DIR := build

MAKEFILE_DIR := $(dir $(realpath $(lastword $(MAKEFILE_LIST))))
BDJSDK_HOME  ?= $(MAKEFILE_DIR)/../../../../
JAVA8_HOME    ?= $(BDJSDK_HOME)/host/jdk8
JAVAC        := $(JAVA8_HOME)/bin/javac
JAR          := $(JAVA8_HOME)/bin/jar

export JAVA8_HOME


CLASSPATH	 := $(TARGET_LIB_PATH)/enhanced-stubs.zip:$(TARGET_LIB_PATH)/bdjstack.jar:$(TARGET_LIB_PATH)/rt.jar:../../discdir/BDMV/JAR/00000.jar
JFLAGS		:= -Xlint:-options -source 1.4 -target 1.4


.PHONY: all clean jar prepare_build

all: jar

jar: $(JAR_NAME)

$(JAR_NAME): prepare_build manifest.txt
	$(JAVAC) $(JFLAGS) -cp $(CLASSPATH) $(wildcard $(BUILD_DIR)/org/bdj/external/*.java)
	$(JAR) cfm $@ manifest.txt -C $(BUILD_DIR) .

prepare_build:
	$(RM) -rf $(BUILD_DIR)
	mkdir -p $(BUILD_DIR)
	cp -r src/* $(BUILD_DIR)/
	cp -r ../shared/src/* $(BUILD_DIR)/

clean:
	$(RM) -f $(JAR_NAME)
	$(RM) -rf $(BUILD_DIR)