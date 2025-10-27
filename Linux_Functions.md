# Shell Functions: Comprehensive Guide

## 1. Function Basics

- **Don't Repeat Yourself (DRY):** Write once, use many times
- **Modularity:** Break complex scripts into manageable pieces
- **Maintainability:** Single place to edit and troubleshoot
- **Reusability:** Use across multiple scripts
- **Readability:** Self-documenting code with meaningful function names
- **Testing:** Isolate and test individual components

```shell
#!/bin/bash
# basic_functions.sh

# Function definition
greet() {
    echo "Hello, World!"
}

# Function call
greet

# Multiple calls
greet
greet
greet
```
o/p:
```text
Hello, World!
Hello, World!
Hello, World!
```

## 2. Function Syntax and Definition

### Two Ways to Define Functions

```shell
#!/bin/bash
# function_keyword.sh

function welcome_message {
    echo "Welcome to the script!"
    echo "Today is $(date)"
}

function system_info {
    echo "Hostname: $(hostname)"
    echo "User: $(whoami)"
    echo "Uptime: $(uptime -p)"
}

# Call functions
welcome_message
system_info
```

```shell
#!/bin/bash
# posix_functions.sh

welcome_message() {
    echo "Welcome to the script!"
    echo "Today is $(date)"
}

system_info() {
    echo "Hostname: $(hostname)"
    echo "User: $(whoami)"
    echo "Uptime: $(uptime -p)"
}

# Call functions
welcome_message
system_info
```

### Function Definition Rules

```shell
#!/bin/bash
# function_rules.sh

# ✅ Correct: Define before calling
hello() {
    echo "Hello from hello()"
}

hello  # This works

# ❌ Incorrect: Calling before defining
# goodbye  # This would fail

goodbye() {
    echo "Goodbye from goodbye()"
}

goodbye  # This works
```

### Functions Calling Other Functions

```shell
#!/bin/bash
# nested_functions.sh

# Correct order: Define all functions first
function display_time() {
    echo "Current time: $(date +%T)"
}

function display_date() {
    echo "Today's date: $(date +%F)"
}

function show_greeting() {
    echo "=== System Information ==="
    display_date
    display_time
    echo "=========================="
}

# Main script execution
show_greeting
```
o/p:
```text
=== System Information ===
Today's date: 2023-10-15
Current time: 14:30:25
==========================
```

### Common Mistake: Calling Undefined Functions

```shell
#!/bin/bash
# common_mistake.sh

# ❌ WRONG: Function called before definition
hello

function hello() {
    echo "This won't execute because hello() is called before definition"
}

# ✅ CORRECT: Define first, then call
function goodbye() {
    echo "This works - defined before calling"
}

goodbye
```

## 3. Function Parameters

### Basic Parameter Usage

```shell
#!/bin/bash
# function_parameters.sh

# Function with parameters
greet_person() {
    local name=$1
    local time_of_day=$2
    echo "Good $time_of_day, $name!"
}

# Call with parameters
greet_person "Alice" "morning"
greet_person "Bob" "evening"
greet_person "Charlie" "afternoon"
```
o/p:
```text
Good morning, Alice!
Good evening, Bob!
Good afternoon, Charlie!
```

### Multiple Parameters and $@

```shell
#!/bin/bash
# multiple_parameters.sh

# Function to greet multiple people
greet_all() {
    echo "Number of people to greet: $#"
    echo "All parameters: $@"
    
    for person in "$@"; do
        echo "Hello, $person!"
    done
}

# Call with multiple parameters
greet_all "Alice" "Bob" "Charlie" "Diana"

# Function with fixed and variable parameters
introduce() {
    local host=$1
    shift
    local guests=$@
    
    echo "Host: $host"
    echo "Guests: $guests"
    
    for guest in $guests; do
        echo "Welcome $guest, I'm your host $host"
    done
}

introduce "John" "Alice" "Bob" "Charlie"
```
o/p:

```text
Number of people to greet: 4
All parameters: Alice Bob Charlie Diana
Hello, Alice!
Hello, Bob!
Hello, Charlie!
Hello, Diana!
Host: John
Guests: Alice Bob Charlie
Welcome Alice, I'm your host John
Welcome Bob, I'm your host John
Welcome Charlie, I'm your host John
```

### Advanced Parameter Handling

```shell
#!/bin/bash
# advanced_parameters.sh

# Function with parameter validation
create_user() {
    if [ $# -ne 2 ]; then
        echo "Error: create_user requires 2 parameters - username and group" >&2
        return 1
    fi
    
    local username=$1
    local group=$2
    
    echo "Creating user: $username"
    echo "Assigning to group: $group"
    # Actual user creation commands would go here
    # useradd -G "$group" "$username"
}

# Function with default parameters
backup_file() {
    local file=${1:-/etc/hosts}  # Default file
    local backup_dir=${2:-/tmp/backups}  # Default directory
    
    echo "Backing up $file to $backup_dir"
    mkdir -p "$backup_dir"
    cp "$file" "$backup_dir/$(basename "$file").backup"
}

# Usage examples
create_user "alice" "developers"
create_user "bob" "admin"

backup_file "/etc/passwd"
backup_file "/etc/group" "/opt/backups"
```

### Real-world Example: File Processor

```shell
#!/bin/bash
# file_processor.sh

process_files() {
    local operation=$1
    shift
    local files=$@
    
    case $operation in
        "compress")
            echo "Compressing files: $files"
            for file in $files; do
                if [ -f "$file" ]; then
                    gzip "$file" && echo "Compressed: $file"
                else
                    echo "Warning: $file not found" >&2
                fi
            done
            ;;
        "encrypt")
            echo "Encrypting files: $files"
            for file in $files; do
                if [ -f "$file" ]; then
                    # Simulate encryption
                    cp "$file" "$file.enc" && echo "Encrypted: $file"
                fi
            done
            ;;
        "backup")
            echo "Backing up files: $files"
            for file in $files; do
                if [ -f "$file" ]; then
                    cp "$file" "/backup/$(basename "$file")" && echo "Backed up: $file"
                fi
            done
            ;;
        *)
            echo "Error: Unknown operation '$operation'" >&2
            return 1
            ;;
    esac
}

# Create some test files
touch file1.txt file2.txt file3.txt

# Usage
process_files "compress" file1.txt file2.txt
process_files "backup" file1.txt file2.txt file3.txt
process_files "encrypt" file1.txt file2.txt
```

## 4. Variable Scope

### Global Variables

```shell
#!/bin/bash
# global_variables.sh

GLOBAL_VAR="I'm global"

function demonstrate_global() {
    echo "Inside function: $GLOBAL_VAR"
    GLOBAL_VAR="Modified inside function"
}

echo "Before function: $GLOBAL_VAR"
demonstrate_global
echo "After function: $GLOBAL_VAR"
```
o/p:
```text
Before function: I'm global
Inside function: I'm global
After function: Modified inside function
```

### Local Variables

```shell
#!/bin/bash
# local_variables.sh

GLOBAL_VAR="Global value"

function test_scoping() {
    local LOCAL_VAR="Local value"
    GLOBAL_VAR="Modified global"
    
    echo "Inside function:"
    echo "  LOCAL_VAR: $LOCAL_VAR"
    echo "  GLOBAL_VAR: $GLOBAL_VAR"
}

echo "Before function:"
echo "  GLOBAL_VAR: $GLOBAL_VAR"
# echo "  LOCAL_VAR: $LOCAL_VAR"  # This would fail

test_scoping

echo "After function:"
echo "  GLOBAL_VAR: $GLOBAL_VAR"
# echo "  LOCAL_VAR: $LOCAL_VAR"  # This would fail
```

o/p:
```text
Before function:
  GLOBAL_VAR: Global value
Inside function:
  LOCAL_VAR: Local value
  GLOBAL_VAR: Modified global
After function:
  GLOBAL_VAR: Modified global
```

### Variable Scope Pitfalls and Solutions

```shell
#!/bin/bash
# scope_pitfalls.sh

counter=0

# ❌ Problem: Function modifies global variable unintentionally
increment_bad() {
    counter=$((counter + 1))
    echo "Counter: $counter"
}

# ✅ Solution: Use local variables
increment_good() {
    local local_counter=${1:-0}
    local_counter=$((local_counter + 1))
    echo "Local counter: $local_counter"
    return $local_counter
}

# ❌ Problem: Variable timing issue
problematic_timing() {
    result="Calculated result"
    # Some processing...
}

echo "Global counter: $counter"
increment_bad
echo "Global counter after increment_bad: $counter"

# Reset counter
counter=0
echo "Reset global counter: $counter"
increment_good "$counter"
echo "Global counter after increment_good: $counter"

# Using return value instead
increment_good 5
echo "Return value: $?"
```

### Advanced Scope Management
```shell
#!/bin/bash
# advanced_scope.sh

# Global configuration
readonly CONFIG_FILE="/etc/app.conf"
readonly LOG_DIR="/var/log/app"

# Function with isolated scope
process_data() {
    local input_file=$1
    local output_file=$2
    local temp_file="/tmp/process_$$.tmp"  # $$ gives PID for uniqueness
    
    # All variables are local to this function
    local line_count=0
    local success_count=0
    local error_count=0
    
    echo "Processing $input_file -> $output_file"
    echo "Temp file: $temp_file"
    
    # Process file
    while IFS= read -r line; do
        ((line_count++))
        # Simulate processing
        if [[ $line =~ ^[A-Za-z]+$ ]]; then
            ((success_count++))
            echo "$line" >> "$temp_file"
        else
            ((error_count++))
            echo "Invalid line: $line" >&2
        fi
    done < "$input_file"
    
    # Move temp file to output
    mv "$temp_file" "$output_file"
    
    echo "Processed $line_count lines: $success_count success, $error_count errors"
    return $success_count
}

# Main script
main() {
    local input="input.txt"
    local output="output.txt"
    
    # Create test input
    echo -e "hello\nWORLD\n123\ntest\n456" > "$input"
    
    # Process data
    process_data "$input" "$output"
    local processed_count=$?
    
    echo "Successfully processed $processed_count valid lines"
    
    # Cleanup
    rm -f "$input" "$output"
}

main
```

## 5. Return Codes and Exit Status

### Implicit Return Status

```shell
#!/bin/bash
# implicit_return.sh

# Function returns status of last command
check_file_exists() {
    local file=$1
    [ -f "$file" ]
}

check_directory_empty() {
    local dir=$1
    [ -z "$(ls -A "$dir" 2>/dev/null)" ]
}

# Usage
if check_file_exists "/etc/passwd"; then
    echo "/etc/passwd exists"
else
    echo "/etc/passwd not found"
fi

if check_directory_empty "/tmp"; then
    echo "/tmp is empty"
else
    echo "/tmp is not empty"
fi

# Check exit status explicitly
check_file_exists "/nonexistent"
echo "Exit status for nonexistent file: $?"
```

### Explicit Return Status

```shell
#!/bin/bash
# explicit_return.sh

validate_user() {
    local username=$1
    
    # Check if username is provided
    if [ -z "$username" ]; then
        echo "Error: Username cannot be empty" >&2
        return 1
    fi
    
    # Check if username is alphanumeric
    if [[ ! "$username" =~ ^[a-zA-Z0-9_]+$ ]]; then
        echo "Error: Username must be alphanumeric" >&2
        return 2
    fi
    
    # Check if username already exists
    if id "$username" &>/dev/null; then
        echo "Error: User $username already exists" >&2
        return 3
    fi
    
    echo "User $username is valid"
    return 0
}

# Test different scenarios
echo "Testing user validation:"

validate_user "alice123"
echo "Exit status: $?"

validate_user ""
echo "Exit status: $?"

validate_user "invalid-user!"
echo "Exit status: $?"

validate_user "root"
echo "Exit status: $?"
```

### Advanced Return Code Handling

```shell
#!/bin/bash
# advanced_return_codes.sh

# Define meaningful return codes
readonly SUCCESS=0
readonly ERR_MISSING_ARG=1
readonly ERR_FILE_NOT_FOUND=2
readonly ERR_PERMISSION_DENIED=3
readonly ERR_INVALID_FORMAT=4
readonly ERR_DEPENDENCY_MISSING=5

backup_file() {
    local source_file=$1
    local backup_dir=${2:-/tmp/backups}
    
    # Validate arguments
    if [ $# -lt 1 ]; then
        echo "Usage: backup_file <source_file> [backup_dir]" >&2
        return $ERR_MISSING_ARG
    fi
    
    # Check if source file exists
    if [ ! -f "$source_file" ]; then
        echo "Error: Source file '$source_file' not found" >&2
        return $ERR_FILE_NOT_FOUND
    fi
    
    # Check if we can read source file
    if [ ! -r "$source_file" ]; then
        echo "Error: Cannot read '$source_file'" >&2
        return $ERR_PERMISSION_DENIED
    fi
    
    # Create backup directory if needed
    if [ ! -d "$backup_dir" ]; then
        mkdir -p "$backup_dir" || {
            echo "Error: Cannot create backup directory '$backup_dir'" >&2
            return $ERR_PERMISSION_DENIED
        }
    fi
    
    # Create backup
    local backup_file="$backup_dir/$(basename "$source_file").$(date +%Y%m%d_%H%M%S).bak"
    if cp "$source_file" "$backup_file"; then
        echo "Backup created: $backup_file"
        return $SUCCESS
    else
        echo "Error: Failed to create backup" >&2
        return $ERR_PERMISSION_DENIED
    fi
}

# Test function with different scenarios
test_backup() {
    local test_file=$1
    local expected_code=$2
    
    backup_file "$test_file"
    local actual_code=$?
    
    if [ $actual_code -eq $expected_code ]; then
        echo "✅ PASS: $test_file (expected $expected_code, got $actual_code)"
    else
        echo "❌ FAIL: $test_file (expected $expected_code, got $actual_code)"
    fi
}

# Run tests
echo "Running backup tests:"

# Test 1: Valid file
touch /tmp/test_file.txt
test_backup "/tmp/test_file.txt" $SUCCESS

# Test 2: Missing file
test_backup "/nonexistent/file.txt" $ERR_FILE_NOT_FOUND

# Test 3: No arguments
test_backup "" $ERR_MISSING_ARG

# Cleanup
rm -f /tmp/test_file.txt
```

## 6. Advanced Function Patterns

### Function Libraries

```shell
#!/bin/bash
# function_library.sh

# Math functions
math_add() {
    echo $(($1 + $2))
}

math_multiply() {
    echo $(($1 * $2))
}

math_power() {
    echo $(($1 ** $2))
}

# String functions
string_length() {
    local str=$1
    echo ${#str}
}

string_upper() {
    local str=$1
    echo "$str" | tr '[:lower:]' '[:upper:]'
}

string_lower() {
    local str=$1
    echo "$str" | tr '[:upper:]' '[:lower:]'
}

# File functions
file_size() {
    local file=$1
    if [ -f "$file" ]; then
        stat -c%s "$file"
    else
        echo "0"
    fi
}

file_backup() {
    local file=$1
    local backup_dir=${2:-/tmp/backups}
    local timestamp=$(date +%Y%m%d_%H%M%S)
    
    mkdir -p "$backup_dir"
    cp "$file" "$backup_dir/$(basename "$file").$timestamp.bak"
    echo "$backup_dir/$(basename "$file").$timestamp.bak"
}

# Usage examples
main() {
    echo "Math operations:"
    echo "5 + 3 = $(math_add 5 3)"
    echo "5 * 3 = $(math_multiply 5 3)"
    echo "2 ^ 8 = $(math_power 2 8)"
    
    echo -e "\nString operations:"
    local text="Hello World"
    echo "Original: $text"
    echo "Length: $(string_length "$text")"
    echo "Upper: $(string_upper "$text")"
    echo "Lower: $(string_lower "$text")"
    
    echo -e "\nFile operations:"
    touch /tmp/test.txt
    echo "Test file size: $(file_size /tmp/test.txt) bytes"
    local backup_path=$(file_backup /tmp/test.txt)
    echo "Backup created: $backup_path"
    
    # Cleanup
    rm -f /tmp/test.txt "$backup_path"
}

main
```

### Recursive Functions

```shell
#!/bin/bash
# recursive_functions.sh

# Factorial calculation
factorial() {
    local n=$1
    if [ $n -le 1 ]; then
        echo 1
    else
        local prev=$(factorial $((n - 1)))
        echo $((n * prev))
    fi
}

# Fibonacci sequence
fibonacci() {
    local n=$1
    if [ $n -eq 0 ]; then
        echo 0
    elif [ $n -eq 1 ]; then
        echo 1
    else
        local fib1=$(fibonacci $((n - 1)))
        local fib2=$(fibonacci $((n - 2)))
        echo $((fib1 + fib2))
    fi
}

# Directory tree traversal
list_tree() {
    local dir=$1
    local indent=${2:-""}
    
    echo "${indent}📁 $(basename "$dir")"
    
    for item in "$dir"/*; do
        if [ -d "$item" ]; then
            list_tree "$item" "$indent  "
        elif [ -f "$item" ]; then
            echo "${indent}  📄 $(basename "$item")"
        fi
    done
}

# Usage
echo "Factorial of 5: $(factorial 5)"
echo "Fibonacci sequence:"
for i in {0..10}; do
    echo "  F($i) = $(fibonacci $i)"
done

echo -e "\nDirectory tree:"
list_tree "$(pwd)"
```

### Callback Functions

```shell
#!/bin/bash
# callback_functions.sh

# Higher-order function that takes another function as "callback"
process_numbers() {
    local callback=$1
    shift
    local numbers=("$@")
    
    for number in "${numbers[@]}"; do
        # Call the callback function with current number
        $callback "$number"
    done
}

# Different callback functions
square() {
    local num=$1
    local result=$((num * num))
    echo "Square of $num: $result"
}

cube() {
    local num=$1
    local result=$((num * num * num))
    echo "Cube of $num: $result"
}

is_even() {
    local num=$1
    if [ $((num % 2)) -eq 0 ]; then
        echo "$num is even"
    else
        echo "$num is odd"
    fi
}

# Usage
numbers=(2 5 8 3 7)

echo "Processing squares:"
process_numbers square "${numbers[@]}"

echo -e "\nProcessing cubes:"
process_numbers cube "${numbers[@]}"

echo -e "\nChecking even/odd:"
process_numbers is_even "${numbers[@]}"
```

## 7. Error Handling in Functions

### Comprehensive Error Handling

```shell
#!/bin/bash
# error_handling_functions.sh

set -euo pipefail

# Error codes
readonly SUCCESS=0
readonly ERR_INVALID_INPUT=1
readonly ERR_FILE_OPERATION=2
readonly ERR_NETWORK=3
readonly ERR_DEPENDENCY=4

# Logging function
log() {
    local level=$1
    local message=$2
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] [$level] $message" >&2
}

# Error handler
handle_error() {
    local exit_code=$1
    local command=$2
    local line=$3
    
    log "ERROR" "Command '$command' failed with exit code $exit_code at line $line"
    return $exit_code
}

# Trap errors
trap 'handle_error $? "$BASH_COMMAND" $LINENO' ERR

# Safe file operations
safe_file_operation() {
    local operation=$1
    local file=$2
    local extra=${3:-}
    
    case $operation in
        "read")
            if [ ! -f "$file" ]; then
                log "ERROR" "File not found: $file"
                return $ERR_FILE_OPERATION
            fi
            if [ ! -r "$file" ]; then
                log "ERROR" "Cannot read file: $file"
                return $ERR_FILE_OPERATION
            fi
            cat "$file"
            ;;
        "write")
            local dir=$(dirname "$file")
            if [ ! -w "$dir" ]; then
                log "ERROR" "Cannot write to directory: $dir"
                return $ERR_FILE_OPERATION
            fi
            echo "$extra" > "$file"
            ;;
        "backup")
            if [ ! -f "$file" ]; then
                log "ERROR" "Cannot backup nonexistent file: $file"
                return $ERR_FILE_OPERATION
            fi
            local backup_file="${file}.backup.$(date +%s)"
            cp "$file" "$backup_file" || {
                log "ERROR" "Backup failed: $file -> $backup_file"
                return $ERR_FILE_OPERATION
            }
            echo "$backup_file"
            ;;
        *)
            log "ERROR" "Unknown operation: $operation"
            return $ERR_INVALID_INPUT
            ;;
    esac
    
    return $SUCCESS
}

# Network operations with retry
network_request() {
    local url=$1
    local max_retries=${2:-3}
    local timeout=${3:-10}
    
    for ((attempt=1; attempt<=max_retries; attempt++)); do
        log "INFO" "Attempt $attempt to fetch $url"
        
        if curl -s --max-time "$timeout" "$url" > /dev/null 2>&1; then
            log "INFO" "Network request successful"
            return $SUCCESS
        else
            log "WARNING" "Attempt $attempt failed"
            if [ $attempt -lt $max_retries ]; then
                local wait_time=$((attempt * 2))
                log "INFO" "Waiting ${wait_time}s before retry..."
                sleep $wait_time
            fi
        fi
    done
    
    log "ERROR" "All $max_retries attempts failed for $url"
    return $ERR_NETWORK
}

# Dependency checker
check_dependencies() {
    local missing=()
    
    for cmd in "$@"; do
        if ! command -v "$cmd" > /dev/null 2>&1; then
            missing+=("$cmd")
        fi
    done
    
    if [ ${#missing[@]} -gt 0 ]; then
        log "ERROR" "Missing dependencies: ${missing[*]}"
        return $ERR_DEPENDENCY
    fi
    
    log "INFO" "All dependencies available: $*"
    return $SUCCESS
}

# Main function with comprehensive error handling
main() {
    local input_file=${1:-}
    local output_file=${2:-}
    
    # Validate inputs
    if [ -z "$input_file" ] || [ -z "$output_file" ]; then
        log "ERROR" "Usage: $0 <input_file> <output_file>"
        return $ERR_INVALID_INPUT
    fi
    
    # Check dependencies
    check_dependencies "curl" "jq" "awk" || return $?
    
    # Perform file operations
    log "INFO" "Starting file processing..."
    
    safe_file_operation "read" "$input_file" > /tmp/processing.txt || return $?
    safe_file_operation "write" "$output_file" "Processed data" || return $?
    
    local backup_file
    backup_file=$(safe_file_operation "backup" "$output_file") || return $?
    log "INFO" "Backup created: $backup_file"
    
    # Test network connectivity
    network_request "https://httpbin.org/get" || {
        log "WARNING" "Network issues detected, continuing offline..."
    }
    
    log "INFO" "All operations completed successfully"
    return $SUCCESS
}

# Run main function
main "$@"
exit $?
```

### Retry Mechanism with Exponential Backoff

```shell
#!/bin/bash
# retry_mechanism.sh

# Retry function with exponential backoff
retry() {
    local command="$1"
    local max_attempts=${2:-3}
    local base_delay=${3:-1}
    
    local attempt=1
    while [ $attempt -le $max_attempts ]; do
        echo "Attempt $attempt of $max_attempts: $command"
        
        # Execute the command
        if eval "$command"; then
            echo "✅ Command succeeded on attempt $attempt"
            return 0
        else
            local exit_code=$?
            echo "❌ Command failed with exit code $exit_code"
            
            if [ $attempt -eq $max_attempts ]; then
                echo "💥 All $max_attempts attempts failed"
                return $exit_code
            fi
            
            # Exponential backoff
            local delay=$((base_delay * (2 ** (attempt - 1))))
            echo "⏳ Waiting ${delay}s before retry..."
            sleep $delay
            
            ((attempt++))
        fi
    done
}

# Example usage functions
simulate_flaky_network() {
    # 30% chance of failure
    if [ $((RANDOM % 100)) -lt 30 ]; then
        echo "Simulating network failure..."
        return 1
    fi
    echo "Network operation successful"
    return 0
}

simulate_database_connection() {
    # 50% chance of failure
    if [ $((RANDOM % 100)) -lt 50 ]; then
        echo "Simulating database connection failure..."
        return 1
    fi
    echo "Database connection successful"
    return 0
}

# Test the retry mechanism
echo "Testing retry mechanism:"

echo -e "\n1. Testing flaky network:"
retry "simulate_flaky_network" 5 1

echo -e "\n2. Testing database connection:"
retry "simulate_database_connection" 3 2

echo -e "\n3. Testing command with arguments:"
retry "ls /nonexistent_directory" 2 1

echo -e "\nRetry tests completed"
```

## 8. Best Practices

### Function Documentation Template

```shell
#!/bin/bash
# function_documentation.sh

##
# @function create_backup
# @description Creates a timestamped backup of a file
# @param $1 Source file path
# @param $2 Backup directory (optional, defaults to /tmp/backups)
# @return 0 on success, non-zero on error
# @exitcodes
#   0 - Backup created successfully
#   1 - Source file not found or not readable
#   2 - Backup directory cannot be created
#   3 - Copy operation failed
##
create_backup() {
    local source_file=$1
    local backup_dir=${2:-/tmp/backups}
    
    # Input validation
    [ -f "$source_file" ] || return 1
    [ -r "$source_file" ] || return 1
    
    # Create backup directory
    mkdir -p "$backup_dir" || return 2
    
    # Create backup
    local backup_file="$backup_dir/$(basename "$source_file").$(date +%Y%m%d_%H%M%S).bak"
    cp "$source_file" "$backup_file" || return 3
    
    echo "$backup_file"
    return 0
}

##
# @function validate_email
# @description Validates an email address format
# @param $1 Email address to validate
# @return 0 if valid, 1 if invalid
# @outputs Error message to stderr if invalid
##
validate_email() {
    local email=$1
    local regex="^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$"
    
    if [[ $email =~ $regex ]]; then
        return 0
    else
        echo "Invalid email format: $email" >&2
        return 1
    fi
}
```

### Complete Best Practices Example

```shell
#!/bin/bash
# best_practices_example.sh

set -euo pipefail

# Configuration
readonly SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
readonly LOG_FILE="${SCRIPT_DIR}/app.log"

# Error codes
readonly SUCCESS=0
readonly ERR_INVALID_ARG=1
readonly ERR_FILE_NOT_FOUND=2
readonly ERR_NETWORK=3

# Logging
log() {
    local level=$1
    shift
    local message="$*"
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] [$level] $message" | tee -a "$LOG_FILE"
}

# Cleanup on exit
cleanup() {
    local exit_code=$?
    log "INFO" "Script exiting with code: $exit_code"
    exit $exit_code
}
trap cleanup EXIT

##
# @function main
# @description Main application logic
# @param $@ Command line arguments
# @return Exit code of the application
##
main() {
    local input_file=""
    local output_dir=""
    
    # Parse arguments
    while [[ $# -gt 0 ]]; do
        case $1 in
            -i|--input)
                input_file="$2"
                shift 2
                ;;
            -o|--output)
                output_dir="$2"
                shift 2
                ;;
            *)
                log "ERROR" "Unknown option: $1"
                return $ERR_INVALID_ARG
                ;;
        esac
    done
    
    # Validate arguments
    [[ -n "$input_file" ]] || {
        log "ERROR" "Input file is required"
        return $ERR_INVALID_ARG
    }
    
    [[ -n "$output_dir" ]] || {
        log "ERROR" "Output directory is required"
        return $ERR_INVALID_ARG
    }
    
    # Process data
    process_data "$input_file" "$output_dir" || {
        log "ERROR" "Data processing failed"
        return $?
    }
    
    log "INFO" "Application completed successfully"
    return $SUCCESS
}

##
# @function process_data
# @description Processes input data and generates output
# @param $1 Input file path
# @param $2 Output directory path
# @return 0 on success, non-zero on error
##
process_data() {
    local input_file=$1
    local output_dir=$2
    
    log "INFO" "Starting data processing"
    
    # Validate input file
    [[ -f "$input_file" ]] || {
        log "ERROR" "Input file not found: $input_file"
        return $ERR_FILE_NOT_FOUND
    }
    
    # Create output directory
    mkdir -p "$output_dir" || {
        log "ERROR" "Cannot create output directory: $output_dir"
        return $ERR_FILE_NOT_FOUND
    }
    
    # Process file
    local temp_file=$(mktemp)
    if process_file "$input_file" "$temp_file"; then
        mv "$temp_file" "$output_dir/processed_data.txt"
        log "INFO" "Data processing completed"
        return $SUCCESS
    else
        rm -f "$temp_file"
        log "ERROR" "File processing failed"
        return $?
    fi
}

# Mock processing function
process_file() {
    local input=$1
    local output=$2
    # Simulate processing
    sleep 1
    cp "$input" "$output"
    return $SUCCESS
}

# Run main function
main "$@"
```