# Debugging Shell Scripts: Comprehensive Guide

## 1. Built-in Debugging Options

### 1.1 -x Option: Print Commands as They Execute

```shell
#!/bin/bash -x
# xtrace_example.sh

echo "=== -x Option Example ==="
TEST_VAR="hello world"
echo "$TEST_VAR"
ls -la
date
```
o/p:
```text
+ echo '=== -x Option Example ==='
=== -x Option Example ===
+ TEST_VAR='hello world'
+ echo 'hello world'
hello world
+ ls -la
total 8
-rwxr-xr-x 1 user user 231 Oct 15 10:30 xtrace_example.sh
+ date
Mon Oct 15 10:30:45 UTC 2023
```

### 1.2 Selective Debugging with set -x and set +x

```shell
#!/bin/bash
# selective_debugging.sh

echo "Starting script..."

# Enable debugging for specific section
set -x
TEST_VAR="debug section"
echo "Debug variable: $TEST_VAR"
ls -l
set +x

# Debugging disabled here
echo "Back to normal execution"
hostname
whoami

# Enable debugging again
set -x
echo "Final debug section"
date
set +x

echo "Script completed"
```
o/p:
```text
Starting script...
+ TEST_VAR='debug section'
+ echo 'Debug variable: debug section'
Debug variable: debug section
+ ls -l
total 8
-rwxr-xr-x 1 user user 385 Oct 15 10:32 selective_debugging.sh
+ set +x
Back to normal execution
hostname
mycomputer
whoami
user
+ echo 'Final debug section'
Final debug section
+ date
Mon Oct 15 10:32:15 UTC 2023
+ set +x
Script completed
```

## 2. Combining Debugging Options

### 2.1 -e Option: Exit on Error

```shell
#!/bin/bash -e
# exit_on_error.sh

echo "=== -e Option: Exit on Error ==="
echo "This will execute"
ls /nonexistent_directory  # This command will fail
echo "This line will never execute because script exited on previous error"
```
o/p:
```text
=== -e Option: Exit on Error ===
This will execute
ls: cannot access '/nonexistent_directory': No such file or directory
```

### 2.2 Combining -e and -x Options
```shell
#!/bin/bash -ex
# combined_ex_example.sh

echo "=== Combined -e and -x ==="
mkdir /tmp/test_dir
cd /tmp/test_dir
touch file1.txt file2.txt
ls -la
rm /tmp/nonexistent_file  # This will cause exit
echo "This won't execute"
```
o/p:
```text
+ echo '=== Combined -e and -x ==='
=== Combined -e and -x ===
+ mkdir /tmp/test_dir
+ cd /tmp/test_dir
+ touch file1.txt file2.txt
+ ls -la
total 8
drwxr-xr-x 2 user user 4096 Oct 15 10:35 .
drwxrwxrwt 1 root root 4096 Oct 15 10:35 ..
-rw-r--r-- 1 user user    0 Oct 15 10:35 file1.txt
-rw-r--r-- 1 user user    0 Oct 15 10:35 file2.txt
+ rm /tmp/nonexistent_file
rm: cannot remove '/tmp/nonexistent_file': No such file or directory
```

### 2.3 -v Option: Print Shell Input Lines

```shell
#!/bin/bash -v
# verbose_example.sh

echo "=== -v Option: Print Input Lines ==="
TEST_VAR="verbose test"
echo "Variable value: $TEST_VAR"
ls *.sh
date +"%Y-%m-%d"
```
o/p:
```text
echo "=== -v Option: Print Input Lines ==="
=== -v Option: Print Input Lines ===
TEST_VAR="verbose test"
echo "Variable value: $TEST_VAR"
Variable value: verbose test
ls *.sh
combined_ex_example.sh  exit_on_error.sh  selective_debugging.sh  verbose_example.sh  xtrace_example.sh
date +"%Y-%m-%d"
2023-10-15
```

### 2.4 Comparing -v and -x Options

```shell
#!/bin/bash
# compare_v_x.sh

echo "=== Comparing -v and -x ==="
FILE_PATTERN="*.txt"
echo "Creating test files..."

# Create test files
touch file1.txt file2.txt

echo "=== With -v (before expansion) ==="
set -v
echo "Files: $FILE_PATTERN"
ls $FILE_PATTERN
set +v

echo -e "\n=== With -x (after expansion) ==="
set -x
echo "Files: $FILE_PATTERN"
ls $FILE_PATTERN
set +x
```
o/p:
```text
=== Comparing -v and -x ===
Creating test files...
=== With -v (before expansion) ===
echo "Files: $FILE_PATTERN"
Files: *.txt
ls $FILE_PATTERN
file1.txt  file2.txt
set +v

=== With -x (after expansion) ===
+ echo 'Files: *.txt'
Files: *.txt
+ ls file1.txt file2.txt
file1.txt  file2.txt
+ set +x
```

### 2.5 Using -vx Combination

```shell
#!/bin/bash -vx
# vx_combination.sh

echo "=== Combined -vx Example ==="
USER_NAME=$(whoami)
CURRENT_DIR=$(pwd)
echo "User: $USER_NAME, Directory: $CURRENT_DIR"

for file in *.sh; do
    echo "Processing: $file"
done
```
o/p:
```text
echo "=== Combined -vx Example ==="
+ echo '=== Combined -vx Example ==='
=== Combined -vx Example ===
USER_NAME=$(whoami)
+ whoami
+ USER_NAME=user
CURRENT_DIR=$(pwd)
+ pwd
+ CURRENT_DIR=/home/user/scripts
echo "User: $USER_NAME, Directory: $CURRENT_DIR"
+ echo 'User: user, Directory: /home/user/scripts'
User: user, Directory: /home/user/scripts
for file in *.sh; do
    echo "Processing: $file"
done
+ for file in '*.sh'
+ echo 'Processing: compare_v_x.sh'
Processing: compare_v_x.sh
+ for file in '*.sh'
+ echo 'Processing: vx_combination.sh'
Processing: vx_combination.sh
```

### 2.6 help set Output for Debugging Options

```shell
#!/bin/bash
# help_set_example.sh

echo "=== Debugging Options from 'help set' ==="
echo "Relevant options:"
echo "-e  Exit immediately if a command exits with a non-zero status."
echo "-x  Print commands and their arguments as they are executed."
echo "-v  Print shell input lines as they are read."

# Show all set options
echo -e "\nCurrent set options:"
echo $-
```
o/p:
```text
=== Debugging Options from 'help set' ===
Relevant options:
-e  Exit immediately if a command exits with a non-zero status.
-x  Print commands and their arguments as they are executed.
-v  Print shell input lines as they are read.

Current set options:
himBHs
```

## 3. Manual Debugging Techniques

### 3.1 Using DEBUG Variable

```shell
#!/bin/bash
# debug_variable.sh

DEBUG=true

if $DEBUG; then
    echo "Debug mode ON."
    set -x
else
    echo "Debug mode OFF."
fi

echo "Main script execution..."
ls -la
date

if $DEBUG; then
    set +x
    echo "Debug mode turned off."
fi
```

### 3.2 DEBUG as Command Prefix

```shell
#!/bin/bash
# debug_command.sh

# Method 1: DEBUG as command prefix
DEBUG="echo"
$DEBUG "This would execute: ls -la"
$DEBUG "This would execute: whoami"

# Uncomment to actually execute commands
# DEBUG=""
# $DEBUG ls -la
# $DEBUG whoami

# Method 2: Using a debug function
debug() {
    if [ "$DEBUG" = "true" ]; then
        echo "DEBUG: Executing -> $@"
        $@
    else
        $@
    fi
}

DEBUG="true"
debug ls -la
debug echo "Hello World"

DEBUG="false"
debug echo "This won't show debug prefix"
```

### 3.3 Advanced Debug Function

```shell
#!/bin/bash
# advanced_debug_function.sh

# Debug levels
DEBUG_LEVEL=${DEBUG_LEVEL:-0}  # 0=off, 1=basic, 2=verbose, 3=very verbose

debug() {
    local level=$1
    shift
    local message="$@"
    
    if [ $DEBUG_LEVEL -ge $level ]; then
        case $level in
            1) echo "[DEBUG] $message" ;;
            2) echo "[DEBUG_VERBOSE] $message" ;;
            3) echo "[DEBUG_VVERBOSE] $message" ;;
        esac
    fi
}

# Test different debug levels
echo "=== Testing Debug Levels ==="

debug 1 "Basic debug message"
debug 2 "Verbose debug message" 
debug 3 "Very verbose debug message"

# Using in a function
process_file() {
    local file=$1
    debug 2 "Starting to process file: $file"
    
    if [ ! -f "$file" ]; then
        debug 1 "File not found: $file"
        return 1
    fi
    
    debug 3 "File details: $(ls -la "$file")"
    echo "Processing $file..."
    debug 2 "Finished processing $file"
}

# Test with different debug levels
echo -e "\n=== DEBUG_LEVEL=1 ==="
DEBUG_LEVEL=1
process_file "/etc/hosts"
process_file "/nonexistent"

echo -e "\n=== DEBUG_LEVEL=3 ==="
DEBUG_LEVEL=3
process_file "/etc/hosts"
```

### 3.4 Manual Copy-Paste Debugging

```shell
#!/bin/bash
# manual_debug_template.sh

echo "=== Manual Debugging Template ==="
echo "Copy and paste these commands into another terminal:"

# Commands to debug
cat << 'EOF'

# Test variable assignments
NAME="Test User"
AGE=30
echo "Name: $NAME, Age: $AGE"

# Test command substitutions
CURRENT_DIR=$(pwd)
FILES=$(ls -1 | wc -l)
echo "Directory: $CURRENT_DIR, Files: $FILES"

# Test conditionals
if [ -f "/etc/passwd" ]; then
    echo "Password file exists"
else
    echo "Password file missing"
fi

# Test loops
for i in {1..3}; do
    echo "Iteration: $i"
done

# Test function
my_function() {
    local input=$1
    echo "Function received: $input"
}
my_function "test argument"

EOF

echo "Enable tracing in the other terminal with: set -x"
echo "Disable with: set +x"
```

## 4. Advanced Debugging Variables

### 4.1 Customizing PS4 for Better Debug Output

```shell
#!/bin/bash
# custom_ps4.sh

echo "=== Custom PS4 Examples ==="

# Default PS4
echo "1. Default PS4:"
set -x
echo "Test with default PS4"
set +x

# Simple custom PS4
echo -e "\n2. Custom PS4 with script name and line number:"
PS4='+ ${BASH_SOURCE}:${LINENO} '
set -x
echo "Test with custom PS4"
ls -la
set +x

# More detailed PS4
echo -e "\n3. Detailed PS4 with function name:"
PS4='+ [${BASH_SOURCE}:${LINENO} in ${FUNCNAME[0]:-main}()] '
set -x

debug_function() {
    local var=$1
    echo "Inside function: $var"
}

echo "Main execution"
debug_function "test argument"
set +x

# Colorized PS4
echo -e "\n4. Colorized PS4:"
PS4='+\033[1;33m [${BASH_SOURCE}:${LINENO}]\033[0m '
set -x
echo "Colorized debug output"
set +x
```

### 4.2 Using BASH_SOURCE, LINENO, and FUNCNAME

```shell
#!/bin/bash
# debug_variables.sh

debug_info() {
    echo "=== Debug Information ==="
    echo "BASH_SOURCE: ${BASH_SOURCE[0]}"
    echo "LINENO: $LINENO"
    echo "FUNCNAME: ${FUNCNAME[0]}"
    echo "BASH_LINENO: ${BASH_LINENO[*]}"
    echo "BASH_ARGC: ${BASH_ARGC[*]}"
    echo "BASH_ARGV: ${BASH_ARGV[*]}"
}

nested_function() {
    echo "=== Nested Function Debug ==="
    echo "BASH_SOURCE[0]: ${BASH_SOURCE[0]}"
    echo "BASH_SOURCE[1]: ${BASH_SOURCE[1]}"
    echo "LINENO: $LINENO"
    echo "FUNCNAME[0]: ${FUNCNAME[0]}"
    echo "FUNCNAME[1]: ${FUNCNAME[1]}"
    echo "FUNCNAME[2]: ${FUNCNAME[2]}"
}

outer_function() {
    echo "=== Outer Function ==="
    nested_function
}

# Test the debug information
debug_info
echo
outer_function
```

### 4.3 Advanced PS4 with Timing

```shell
#!/bin/bash
# ps4_with_timing.sh

# PS4 with timestamp and duration
PS4='+ [$(date "+%H:%M:%S")] [${BASH_SOURCE}:${LINENO}] '

set -x

echo "Starting operations..."
sleep 1

process_data() {
    echo "Processing data..."
    sleep 0.5
    echo "Data processed"
}

process_data

echo "Operations completed"
set +x

# More advanced PS4 with execution time
echo -e "\n=== PS4 with execution time ==="
PS4='+ [\t] [\D{%H:%M:%S}] [${BASH_SOURCE##*/}:${LINENO}] '

set -x
echo "Timed execution"
sleep 1
ls -la
set +x
```

## 5. File Type Issues

### 5.1 Detecting DOS/Windows Line Endings

```shell
#!/bin/bash
# detect_dos_line_endings.sh

echo "=== Detecting DOS/Windows Line Endings ==="

# Create a test file with DOS line endings
cat > test_dos.sh << 'EOF' && unix2dos test_dos.sh 2>/dev/null || sed -i 's/$/\r/' test_dos.sh
#!/bin/bash
echo "Hello World"
# This file has Windows line endings
ls -la
EOF

echo "1. Using cat -v to show non-printable characters:"
cat -v test_dos.sh

echo -e "\n2. Using od (octal dump) to see characters:"
od -c test_dos.sh | head -5

echo -e "\n3. Using file command:"
file test_dos.sh

echo -e "\n4. Using hexdump:"
hexdump -C test_dos.sh | head -5

# Clean up
rm -f test_dos.sh

# Check current script for DOS line endings
echo -e "\n5. Checking this script for DOS line endings:"
if grep -q $'\r' "$0"; then
    echo "❌ This script contains DOS line endings!"
else
    echo "✅ This script has Unix line endings"
fi
```

### 5.2 Fixing DOS Line Endings

```shell
#!/bin/bash
# fix_dos_line_endings.sh

echo "=== Fixing DOS/Windows Line Endings ==="

# Create a problematic file with DOS endings
cat > problematic_script.sh << 'EOF'
#!/bin/bash
echo "This file has Windows line endings"
ls -la
date
EOF

# Convert to DOS line endings
if command -v unix2dos >/dev/null 2>&1; then
    unix2dos problematic_script.sh
else
    sed -i 's/$/\r/' problematic_script.sh
fi

echo "Before fixing:"
file problematic_script.sh
echo "First line with cat -v:"
cat -v problematic_script.sh | head -1

# Fix the line endings
echo -e "\nFixing line endings..."

if command -v dos2unix >/dev/null 2>&1; then
    dos2unix problematic_script.sh
    echo "Used dos2unix"
else
    sed -i 's/\r$//' problematic_script.sh
    echo "Used sed to remove carriage returns"
fi

echo "After fixing:"
file problematic_script.sh
echo "First line with cat -v:"
cat -v problematic_script.sh | head -1

# Clean up
rm -f problematic_script.sh

# Function to check and fix files
check_and_fix_file() {
    local file=$1
    if grep -q $'\r' "$file"; then
        echo "❌ $file has DOS line endings - fixing..."
        sed -i 's/\r$//' "$file"
        echo "✅ Fixed: $file"
    else
        echo "✅ $file has proper Unix line endings"
    fi
}

# Test the function
echo -e "\n=== Testing check_and_fix_file function ==="
check_and_fix_file "$0"
```

### 5.3 Symptoms of DOS Line Ending Issues

```shell
#!/bin/bash
# dos_symptoms.sh

echo "=== Symptoms of DOS Line Ending Issues ==="

# Create a script with DOS line endings that will fail
cat > bad_script.sh << 'EOF'
#!/bin/bash
echo "Line 1"
echo "Line 2"
echo "Line 3"
EOF

# Add DOS line endings
sed -i 's/$/\r/' bad_script.sh
chmod +x bad_script.sh

echo "Symptoms you might see:"
echo "1. Command not found errors on seemingly correct lines"
echo "2. Syntax errors near unexpected tokens"
echo "3. Script works in Windows but not Linux"
echo "4. ^M characters visible in editors"

echo -e "\nTrying to execute the bad script:"
./bad_script.sh || echo "Execution failed as expected"

echo -e "\nDebugging with bash -x:"
bash -x bad_script.sh 2>&1 | head -5

# Clean up
rm -f bad_script.sh

echo -e "\nCommon fixes:"
echo "• dos2unix filename.sh"
echo "• sed -i 's/\\r$//' filename.sh" 
echo "• In vim: :set ff=unix"
echo "• In VS Code: Change 'CRLF' to 'LF' in status bar"
```

## 6. Practical Debugging Examples

### 6.1 Real-World Debugging Scenario

```shell
#!/bin/bash
# real_world_debugging.sh

# Simulate a script that needs debugging
process_data() {
    local input_file=$1
    local output_file=$2
    
    # Debug: Check if files exist
    if [ ! -f "$input_file" ]; then
        echo "ERROR: Input file not found: $input_file" >&2
        return 1
    fi
    
    # Debug: Show what we're processing
    echo "Processing $input_file -> $output_file"
    
    # Simulate processing (this might fail)
    if ! cp "$input_file" "$output_file"; then
        echo "ERROR: Failed to process $input_file" >&2
        return 1
    fi
    
    echo "Successfully processed $input_file"
}

main() {
    local debug=${1:-false}
    
    if [ "$debug" = "true" ]; then
        set -ex
        PS4='+ [${BASH_SOURCE##*/}:${LINENO}] '
    fi
    
    echo "Starting data processing..."
    
    # Create test files
    mkdir -p /tmp/debug_test
    echo "test data" > /tmp/debug_test/input.txt
    
    # Process files
    process_data "/tmp/debug_test/input.txt" "/tmp/debug_test/output.txt"
    
    # This will fail - good for debugging
    process_data "/tmp/nonexistent.txt" "/tmp/debug_test/output2.txt"
    
    echo "Processing completed"
    
    if [ "$debug" = "true" ]; then
        set +ex
    fi
}

# Run with or without debugging
echo "=== Without Debugging ==="
main false

echo -e "\n=== With Debugging ==="
main true

# Cleanup
rm -rf /tmp/debug_test
```
### 6.2 Comprehensive Debugging Wrapper

```shell
#!/bin/bash
# debugging_wrapper.sh

# Debugging configuration
DEBUG=${DEBUG:-false}
VERBOSE=${VERBOSE:-false}
STRICT=${STRICT:-false}

# Set options based on configuration
if [ "$DEBUG" = "true" ]; then
    set -x
    PS4='+ [DEBUG ${BASH_SOURCE##*/}:${LINENO} ${FUNCNAME[0]:-main}] '
fi

if [ "$VERBOSE" = "true" ]; then
    set -v
fi

if [ "$STRICT" = "true" ]; then
    set -euo pipefail
fi

# Debug logging function
log_debug() {
    if [ "$DEBUG" = "true" ] || [ "$VERBOSE" = "true" ]; then
        echo "[DEBUG] $@" >&2
    fi
}

# Error handling
handle_error() {
    local exit_code=$?
    local line_no=$1
    local command=$2
    
    log_debug "Error occurred: line $line_no, command: $command, exit code: $exit_code"
    exit $exit_code
}

trap 'handle_error $LINENO "$BASH_COMMAND"' ERR

# Main script logic
main() {
    log_debug "Script started with PID: $$"
    
    # Example operations
    log_debug "Creating test directory"
    mkdir -p /tmp/debug_demo
    
    log_debug "Creating test files"
    for i in {1..3}; do
        echo "File $i content" > "/tmp/debug_demo/file$i.txt"
    done
    
    log_debug "Listing created files"
    ls -la /tmp/debug_demo/
    
    # Simulate a potential error
    log_debug "Attempting to copy non-existent file"
    cp /tmp/debug_demo/nonexistent.txt /tmp/ 2>/dev/null || true
    
    log_debug "Script completed successfully"
}

# Parse command line options
while getopts "dvs" opt; do
    case $opt in
        d) DEBUG=true ;;
        v) VERBOSE=true ;;
        s) STRICT=true ;;
        *) echo "Usage: $0 [-d] [-v] [-s]" >&2
           exit 1 ;;
    esac
done

# Run main function
main

# Cleanup
rm -rf /tmp/debug_demo
```

### 6.3

```shell
#!/bin/bash
# interactive_debugging.sh

show_debug_menu() {
    cat << EOF
=== Debugging Options ===

1. Run with basic debugging (-x)
2. Run with verbose output (-v)  
3. Run with exit on error (-e)
4. Run with all debugging options (-xve)
5. Custom PS4 formatting
6. Check for DOS line endings
7. Show variable values
8. Exit

Choose an option [1-8]:
EOF
}

debug_with_options() {
    local options=$1
    echo "Running: bash $options $0"
    bash $options "$0"
}

check_dos_endings() {
    if grep -q $'\r' "$0"; then
        echo "❌ This script contains DOS line endings!"
        read -p "Fix them? (y/n): " fix
        if [ "$fix" = "y" ]; then
            sed -i 's/\r$//' "$0"
            echo "✅ Fixed line endings"
        fi
    else
        echo "✅ Script has proper Unix line endings"
    fi
}

show_variables() {
    echo "=== Current Variables ==="
    set | grep -E "^(DEBUG|VERBOSE|STRICT|PS4)=" || echo "No debug variables set"
}

main() {
    while true; do
        show_debug_menu
        read choice
        
        case $choice in
            1) debug_with_options "-x" ;;
            2) debug_with_options "-v" ;;
            3) debug_with_options "-e" ;;
            4) debug_with_options "-xve" ;;
            5) 
                PS4='+ [${BASH_SOURCE}:${LINENO}] '
                debug_with_options "-x"
                ;;
            6) check_dos_endings ;;
            7) show_variables ;;
            8) echo "Goodbye!"; break ;;
            *) echo "Invalid option" ;;
        esac
        
        echo
        read -p "Press Enter to continue..."
    done
}

# If script is being debugged, show actual content
if [ "${1:-}" != "" ]; then
    echo "=== Script Content for Debugging ==="
    echo "This would be your actual script content"
    echo "Running with options: $@"
    # Actual script logic would go here
    exit 0
fi

main
```

### 6.4 Common Debugging Patterns

```shell
# Quick debugging for specific sections
set -x
# problematic code
set +x

# Debug entire script
#!/bin/bash -x

# Conditional debugging
if [ "$DEBUG" = "true" ]; then
    set -x
fi

# Custom debug output
PS4='+ [${BASH_SOURCE}:${LINENO}] '
set -x
```