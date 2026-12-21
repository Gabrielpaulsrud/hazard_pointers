CC          := gcc
STACK       ?= plain
TEST       ?= true
SRC_DIR     := src
BUILD_DIR   := build
TARGET_NAME := experiment_$(STACK)
TARGET      := $(BUILD_DIR)/$(TARGET_NAME)
ASM_DIR     := $(BUILD_DIR)/asm

WARNINGS := -Wall -Wextra -Wpedantic
THREADS  := -pthread
SANFLAGS := -fsanitize=address -fno-omit-frame-pointer

GLIB_CFLAGS := #$(shell pkg-config --cflags glib-2.0)
GLIB_LIBS   := #$(shell pkg-config --libs glib-2.0)

CFLAGS   := -std=c11 $(WARNINGS) -O3 -MMD -MP $(THREADS) -Iinclude $(GLIB_CFLAGS) $(CFLAGS_EXTRA)
LDFLAGS  := $(THREADS) $(GLIB_LIBS) $(LDFLAGS_EXTRA)

STACK_SRCS := $(SRC_DIR)/lock_free_stack_$(STACK).c
STACK_DEFS :=
UTILS_SRCS :=

ifeq ($(STACK),hp)
STACK_DEFS += -DSTACK_HP
STACK_SRCS += $(SRC_DIR)/hp.c
# STACK_DEFS += -DUSE_HP_STACK
STACK_SRCS += $(SRC_DIR)/thread_data_hp.c
UTILS_SRCS := $(wildcard $(SRC_DIR)/utils/*.c)
endif

ifeq ($(STACK),tagged)
STACK_DEFS += -DSTACK_TAGGED
# STACK_DEFS += -DUSE_TAGGED_STACK
STACK_SRCS += $(SRC_DIR)/thread_data_tagged.c
# STACK_SRCS += $(SRC_DIR)/h.c
endif

ifeq ($(STACK),plain)
STACK_DEFS += -DSTACK_PLAIN
STACK_SRCS += $(SRC_DIR)/thread_data_plain.c
endif


ifeq ($(TEST), true)
CFLAGS += -DTEST
endif

SRCS := experiment.c $(STACK_SRCS) $(UTILS_SRCS)

OBJS := $(patsubst %.c,$(BUILD_DIR)/%.o,$(SRCS))
DEPS := $(OBJS:.o=.d)

.PHONY: all run clean debug dbg asan profile asm disasm
.PHONY: x86

.DEFAULT_GOAL := all

# Build on an x86_64 Linux machine for gem5 (adds libatomic for 16-byte atomics)
x86: LDFLAGS := $(LDFLAGS) -latomic
x86: $(TARGET)

all: $(TARGET)

run: $(TARGET)
	$(TARGET) $(ARGS)

debug: CFLAGS := $(filter-out -O3,$(CFLAGS))
debug: CFLAGS += -O0 -g -fno-omit-frame-pointer
debug: clean $(TARGET)

asan: CFLAGS := $(filter-out -O3,$(CFLAGS))
asan: CFLAGS += -O3 -g $(SANFLAGS)
# asan: LDFLAGS += -fsanitize=address -latomic # on linux
asan: LDFLAGS += -fsanitize=address # on mac
asan: clean $(TARGET)

profile: CFLAGS := $(filter-out -O3,$(CFLAGS))
profile: CFLAGS += -O1 -g -fno-omit-frame-pointer -fno-inline
profile: clean $(TARGET)

# Generate per-source annotated assembly (.s)
asm: CFLAGS := $(filter-out -O3,$(CFLAGS))
asm: CFLAGS += -O3 -g -fno-omit-frame-pointer -fno-inline -fverbose-asm
asm: clean
	@mkdir -p $(ASM_DIR)
	$(CC) $(CFLAGS) $(STACK_DEFS) -S -o $(ASM_DIR)/lock_free_stack_$(STACK).s $(SRC_DIR)/lock_free_stack_$(STACK).c
	@if [ -f $(SRC_DIR)/hp.c ]; then \
		$(CC) $(CFLAGS) $(STACK_DEFS) -S -o $(ASM_DIR)/hp.s $(SRC_DIR)/hp.c; \
	fi
	@if [ -f $(SRC_DIR)/thread_data_$(STACK).c ]; then \
		$(CC) $(CFLAGS) $(STACK_DEFS) -S -o $(ASM_DIR)/thread_data_$(STACK).s $(SRC_DIR)/thread_data_$(STACK).c; \
	fi
	@echo "Wrote annotated assembly to $(ASM_DIR)/"

# Generate a mixed C/asm disassembly from the final binary.
disasm: CFLAGS := $(filter-out -O3,$(CFLAGS))
disasm: CFLAGS += -O0 -g -fno-omit-frame-pointer -fno-inline -fverbose-asm
disasm: clean $(TARGET)
	objdump -d -S --no-show-raw-insn -Mintel $(TARGET) > $(BUILD_DIR)/$(TARGET_NAME).dump
	objdump -d -S $(TARGET) > $(BUILD_DIR)/$(TARGET_NAME).dump
	@echo "Wrote disassembly to $(BUILD_DIR)/$(TARGET_NAME).dump"

$(TARGET): $(OBJS)
	@mkdir -p $(dir $@)
	$(CC) $(CFLAGS) $(STACK_DEFS) $^ -o $@ $(LDFLAGS)

$(BUILD_DIR)/%.o: %.c
	@mkdir -p $(dir $@)
	$(CC) $(CFLAGS) $(STACK_DEFS) -c $< -o $@

clean:
	rm -rf $(BUILD_DIR)

-include $(DEPS)
