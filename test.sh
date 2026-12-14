#!/bin/bash

set -e
set -u

MOUNT_DIR="prueba"
FS_BINARY="./fisopfs"
TEST_PASSED=0
TEST_FAILED=0

RUN_ID="$(date +%s%N)-$$"
FS_MOUNTED=0

# Helpers

log_info() { printf '\033[34m[INFO]\033[0m %s\n' "$1"; }
log_success() { printf '\033[32m[PASS]\033[0m %s\n' "$1"; TEST_PASSED=$((TEST_PASSED+1)); }
log_error() { printf '\033[31m[FAIL]\033[0m %s\n' "$1"; TEST_FAILED=$((TEST_FAILED+1)); }

assert_equals() {
    local expected="$1"
    local actual="$2"
    local msg="$3"

    if [ "$expected" == "$actual" ]; then
        log_success "$msg"
    else
        log_error "$msg (Expected: '$expected', Actual: '$actual')"
    fi
}

assert_true() {
    local condition="$1"
    local msg="$2"

    if eval "$condition"; then
        log_success "$msg"
    else
        log_error "$msg"
    fi
}

setup() {
    log_info "Configuring the environment..."

    mkdir -p "$MOUNT_DIR"

    if mountpoint -q "$MOUNT_DIR"; then
        echo "Critical error: $MOUNT_DIR is already a mount point."
        exit 1
    fi

    "$FS_BINARY" "$MOUNT_DIR/"

    sleep 1

    if mountpoint -q "$MOUNT_DIR"; then
        FS_MOUNTED=1
        log_info "Filesystem mounted successfully."
    else
        echo "Critical error: Could not mount the filesystem."
        exit 1
    fi
}

cleanup_fs() {
    rm -f "$MOUNT_DIR/test_attr_${RUN_ID}.txt" 2>/dev/null || true
    rm -f "$MOUNT_DIR/test_rw_${RUN_ID}.txt" 2>/dev/null || true
    rm -f "$MOUNT_DIR/test_unlink_${RUN_ID}.txt" 2>/dev/null || true

    rm -f "$MOUNT_DIR/lvl1_dir_${RUN_ID}/data.txt" 2>/dev/null || true

    rmdir "$MOUNT_DIR/lvl1_dir_${RUN_ID}" 2>/dev/null || true
    rmdir "$MOUNT_DIR/test_dir_${RUN_ID}" 2>/dev/null || true
}

teardown() {
    local status=$?
    trap - EXIT

    log_info "Cleaning up test files..."

    cleanup_fs

    if [ "$FS_MOUNTED" -eq 1 ]; then
        log_info "Cleaning up and unmounting..."
        if command -v fusermount >/dev/null 2>&1; then
            fusermount -u "$MOUNT_DIR" || status=1
        elif command -v fusermount3 >/dev/null 2>&1; then
            fusermount3 -u "$MOUNT_DIR" || status=1
        elif [ "$(id -u)" -eq 0 ]; then
            umount "$MOUNT_DIR" || status=1
        else
            echo "Could not unmount $MOUNT_DIR: no FUSE unmount helper is available."
            status=1
        fi
    fi

    rmdir "$MOUNT_DIR" 2>/dev/null || true

    printf '[INFO] Results: %s Passed, %s Failed.\n' "$TEST_PASSED" "$TEST_FAILED"
    if [ "$TEST_FAILED" -ne 0 ]; then
        status=1
    fi
    exit "$status"
}

trap teardown EXIT

# Tests

test_getattr() {
    log_info "Testing: getattr..."

    local test_file="$MOUNT_DIR/test_attr_${RUN_ID}.txt"

    touch "$test_file"

    assert_equals "0" "$(stat -c%s "$test_file")" \
        "new file size is 0"

    echo -n "hola mundo" > "$test_file"

    assert_equals "10" "$(stat -c%s "$test_file")" \
        "size updated after write"

    assert_true "[ -f \"$test_file\" ]" \
        "file type is regular file"

    local mtime
    mtime=$(stat -c%Y "$test_file")

    assert_true "[ \"$mtime\" -gt 0 ]" \
        "mtime is valid"

    cat "$test_file" >/dev/null

    local atime
    atime=$(stat -c%X "$test_file")

    assert_true "[ \"$atime\" -gt 0 ]" \
        "atime is valid"
}

test_write_read() {
    log_info "Testing: write and read..."

    local test_file="$MOUNT_DIR/test_rw_${RUN_ID}.txt"
    local test_string="Hello, FisopFS!"

    echo "$test_string" > "$test_file"

    local read_string
    read_string=$(cat "$test_file")

    assert_equals "$test_string" "$read_string" \
        "written and read data match"
}

test_unlink() {
    log_info "Testing: unlink..."

    local test_file="$MOUNT_DIR/test_unlink_${RUN_ID}.txt"

    touch "$test_file"
    rm "$test_file"

    set +e
    cat "$test_file" >/dev/null 2>&1
    local exit_code=$?
    set -e

    if [ $exit_code -ne 0 ]; then
        log_success "unlink removed the file correctly"
    else
        log_error "unlink failed: file can still be read"
    fi
}

test_mkdir_rmdir() {
    log_info "Testing: mkdir and rmdir..."

    local test_dir="$MOUNT_DIR/test_dir_${RUN_ID}"

    mkdir "$test_dir"
    rmdir "$test_dir"

    set +e
    mkdir "$test_dir" >/dev/null 2>&1
    local exit_code=$?
    set -e

    if [ $exit_code -eq 0 ]; then
        log_success "directory can be recreated after rmdir"
    else
        log_error "rmdir failed"
    fi

}

test_combined_and_constraints() {
    log_info "Testing: combined operations and constraints..."

    local dir_lvl1="$MOUNT_DIR/lvl1_dir_${RUN_ID}"
    local file_lvl1="$dir_lvl1/data.txt"
    local dir_lvl2="$dir_lvl1/lvl2_dir_${RUN_ID}"

    mkdir "$dir_lvl1"
    touch "$file_lvl1"

    echo -n "Data" > "$file_lvl1"

    local content
    content=$(cat "$file_lvl1")

    assert_equals "Data" "$content" \
        "file creation/read/write inside first-level directory"

    echo -n "123" >> "$file_lvl1"

    content=$(cat "$file_lvl1")

    assert_equals "Data123" "$content" \
        "append (>>) works correctly"

    ls -a "$dir_lvl1" | grep -q '^\.$'
    assert_true "[ $? -eq 0 ]" \
        "directory listing includes '.'"

    ls -a "$dir_lvl1" | grep -q '^\.\.$'
    assert_true "[ $? -eq 0 ]" \
        "directory listing includes '..'"

    set +e
    rmdir "$dir_lvl1" >/dev/null 2>&1
    local exit_code=$?
    set -e

    if [ $exit_code -ne 0 ]; then
        log_success "rmdir rejects non-empty directories"
    else
        log_error "rmdir removed a non-empty directory"
    fi

    log_info "Validating depth constraint..."

    set +e
    mkdir "$dir_lvl2" >/dev/null 2>&1
    exit_code=$?
    set -e

    if [ $exit_code -ne 0 ]; then
        log_success "depth restriction enforced"
    else
        log_error "filesystem allowed a second-level directory"
    fi

}

# Main

setup

test_getattr
test_write_read
test_unlink
test_mkdir_rmdir
test_combined_and_constraints

if [ "$TEST_FAILED" -ne 0 ]; then
    exit 1
fi