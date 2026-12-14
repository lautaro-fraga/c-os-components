CC = gcc
CFLAGS := -ggdb3 -O2 -Wall -std=c11
CFLAGS += -Wno-unused-function -Wvla
CFLAGS += $(shell pkg-config fuse --cflags 2>/dev/null)

# Flags for FUSE
LDLIBS := $(shell pkg-config fuse --cflags --libs 2>/dev/null)
FUSE_AVAILABLE := $(shell pkg-config --exists fuse 2>/dev/null && echo yes)

# Name for the filesystem!
FS_NAME := fisopfs

OBJS := fisopfs.o fs.o

ifeq ($(FUSE_AVAILABLE),yes)
all: $(FS_NAME)
else
all: build
	./dock make
endif

$(FS_NAME): $(OBJS)
	$(CC) $(OBJS) -o $@ $(LDLIBS)

format: .clang-files .clang-format
	xargs -r clang-format -i <$<

build:
	./dock build

run:
	./dock run

exec:
	./dock exec

test: build
	./dock test

clean:
	rm -f $(OBJS) core vgcore.* $(FS_NAME)

.PHONY: all build clean format run exec test
