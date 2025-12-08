JAR_NAME	  := Poops.jar
PAYLOAD_NAME  := aiofix_USBpayload
PAYLOAD_SRC   := src/org/bdj/external/$(PAYLOAD_NAME).c
PAYLOAD_OUT   := src/org/bdj/external/$(PAYLOAD_NAME).elf

MAKEFILE_DIR  := $(dir $(realpath $(lastword $(MAKEFILE_LIST))))
BDJSDK_HOME   ?= $(MAKEFILE_DIR)/../../../../
TARGET_LIB_PATH	:= $(BDJSDK_HOME)/target/lib
JAVA8_HOME	?= $(BDJSDK_HOME)/host/jdk8
JAVAC		 := $(JAVA8_HOME)/bin/javac
JAR		   := $(JAVA8_HOME)/bin/jar
PS4_PAYLOAD_SDK ?= /opt/ps4-payload-sdk

export JAVA8_HOME

CLASSPATH	 := $(TARGET_LIB_PATH)/enhanced-stubs.zip:$(TARGET_LIB_PATH)/bdjstack.jar:$(TARGET_LIB_PATH)/rt.jar:../../discdir/BDMV/JAR/00000.jar
SOURCES	   := $(wildcard src/org/bdj/external/*.java)
JFLAGS		:= -Xlint:-options -source 1.4 -target 1.4
CFLAGS		:= -Wall -Werror -g -fPIC -ffunction-sections -Wl,--gc-sections

.PHONY: all clean jar payload

# Only include orbis.mk if it exists
ifneq ("$(wildcard $(PS4_PAYLOAD_SDK)/toolchain/orbis.mk)","")
  include $(PS4_PAYLOAD_SDK)/toolchain/orbis.mk
  BUILD_PAYLOAD := 1
else
  $(warning PS4_PAYLOAD_SDK or orbis.mk not found, skipping payload build)
  BUILD_PAYLOAD := 0
endif

# Build rules
ifeq ($(BUILD_PAYLOAD),1)
all: $(PAYLOAD_OUT) $(JAR_NAME)
$(PAYLOAD_OUT): $(PAYLOAD_SRC)
	$(RM) -rf $@
	$(CC) $(CFLAGS) $^ -o $@
else
all: $(JAR_NAME)
endif

$(JAR_NAME): $(SOURCES) manifest.txt
	$(JAVAC) $(JFLAGS) -cp $(CLASSPATH) $(SOURCES)
	$(JAR) cfm $@ manifest.txt -C src/ .

clean:
	$(RM) -r src/org/bdj/external/*.class src/org/bdj/external/*.o $(JAR_NAME) $(PAYLOAD_OUT)