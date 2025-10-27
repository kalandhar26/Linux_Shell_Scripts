# Exit Statuses and Return Codes: Comprehensive Guide

## 1. Understanding Exit Statuses

### Basic Concepts
- **Every command/process** returns an exit status when it completes
- **Range:** 0 to 255
- **0 = Success**
- **Non-zero = Error condition** (specific meaning depends on the command)
- Used extensively for error checking and flow control
### Common Exit Status Meanings

```shell
0   # Success
1   # General error
2   # Misuse of shell builtins
126 # Command found but not executable
127 # Command not found
128 # Invalid argument to exit
130 # Script terminated by Ctrl+C (SIGINT)
137 # Process killed (SIGKILL)
143 # Process terminated (SIGTERM)
255 # Exit status out of range
```

## 2. Checking Exit Status

### The **$?** Special Variable

```shell
#!/bin/bash
# basic_exit_status.sh

# Example 1: Successful command
ls /tmp
echo "Exit status of 'ls /tmp': $?"

# Example 2: Failed command
ls /nonexistent_directory 2>/dev/null
echo "Exit status of failed 'ls': $?"

# Example 3: Command not found
nonexistent_command 2>/dev/null
echo "Exit status of nonexistent command: $?"
```
output:
```text
# Output will vary, but typically:
Exit status of 'ls /tmp': 0
Exit status of failed 'ls': 2
Exit status of nonexistent command: 127
```
### Storing Exit Status for Later Use

```shell
#!/bin/bash
# store_exit_status.sh

# Store exit status in variable for later use
ls /tmp
LS_EXIT=$?

mkdir /test 2>/dev/null
MKDIR_EXIT=$?

echo "ls exit status: $LS_EXIT"
echo "mkdir exit status: $MKDIR_EXIT"
```

## 3. Making Decisions Based on Exit Status
### Basic If Statements
```shell
#!/bin/bash
# ping_check.sh

HOST="google.com"

ping -c 1 "$HOST" > /dev/null 2>&1

if [ "$?" -eq "0" ]; then
    echo "$HOST is reachable."
else
    echo "$HOST is unreachable."
fi
```

### Direct Command Evaluation in If Statements

```shell
#!/bin/bash
# direct_evaluation.sh

HOST="google.com"

if ping -c 1 "$HOST" > /dev/null 2>&1; then
    echo "$HOST is reachable."
else
    echo "$HOST is unreachable."
fi
```

### Multiple Command Checks

```shell
#!/bin/bash
# multiple_checks.sh

FILE="/etc/passwd"
DIRECTORY="/tmp"

# Check file existence
if [ -f "$FILE" ]; then
    echo "$FILE exists and is a regular file"
else
    echo "$FILE does not exist or is not a regular file"
fi

# Check directory
if [ -d "$DIRECTORY" ]; then
    echo "$DIRECTORY is a directory"
else
    echo "$DIRECTORY is not a directory"
fi

# Check command availability
if command -v git > /dev/null 2>&1; then
    echo "git is installed"
else
    echo "git is not installed"
fi
```

## 4. Using Exit Status in Your Own Scripts

### Simple Function with Return Codes

```shell
#!/bin/bash
# function_return_codes.sh

# Function that checks if a user exists
user_exists() {
    local username="$1"
    id "$username" > /dev/null 2>&1
    return $?  # Return the exit status of the id command
}

# Function that creates a user (simplified)
create_user() {
    local username="$1"
    echo "Creating user: $username" > /dev/null  # Simulate creation
    # In real script: useradd "$username"
    return 0  # Always succeed for this example
}

# Usage examples
if user_exists "root"; then
    echo "User root exists"
else
    echo "User root does not exist"
fi

if user_exists "nonexistentuser"; then
    echo "User nonexistentuser exists"
else
    echo "User nonexistentuser does not exist"
fi
```
### Advanced Script with Multiple Exit Points

```shell
#!/bin/bash
# advanced_exit_script.sh

validate_input() {
    local input="$1"
    
    if [ -z "$input" ]; then
        echo "Error: Input cannot be empty" >&2
        return 1
    fi
    
    if [[ ! "$input" =~ ^[a-zA-Z0-9_]+$ ]]; then
        echo "Error: Input must be alphanumeric" >&2
        return 2
    fi
    
    return 0
}

check_dependencies() {
    local missing_deps=0
    
    for cmd in curl wget grep; do
        if ! command -v "$cmd" > /dev/null 2>&1; then
            echo "Error: $cmd is required but not installed" >&2
            missing_deps=$((missing_deps + 1))
        fi
    done
    
    return $missing_deps
}

main() {
    local username="$1"
    
    # Validate input
    validate_input "$username"
    local validate_exit=$?
    if [ $validate_exit -ne 0 ]; then
        return $validate_exit
    fi
    
    # Check dependencies
    check_dependencies
    local deps_exit=$?
    if [ $deps_exit -ne 0 ]; then
        echo "Missing $deps_exit dependencies" >&2
        return 3
    fi
    
    # Main logic
    echo "Processing user: $username"
    # Simulate some work
    sleep 1
    
    return 0
}

# Run main function and capture exit status
main "$1"
SCRIPT_EXIT=$?

echo "Script exited with status: $SCRIPT_EXIT"
exit $SCRIPT_EXIT
```
## 5. Logical Operators with Exit Status

### AND Operator (&&)

```shell
#!/bin/bash
# and_operator.sh

# Command1 && Command2
# Command2 only executes if Command1 succeeds (exit 0)

mkdir /tmp/test_dir && echo "Directory created successfully"
touch /tmp/test_dir/file.txt && echo "File created successfully"

# Chaining multiple commands
create_backup() {
    local file="$1"
    [ -f "$file" ] && cp "$file" "${file}.bak" && echo "Backup created: ${file}.bak"
}

create_backup "/etc/hosts"
```
### OR Operator (||)

```shell
#!/bin/bash
# or_operator.sh

# Command1 || Command2
# Command2 only executes if Command1 fails (non-zero exit)

ping -c 1 google.com || echo "Network connectivity issue"

# Fallback pattern
command -v nano || command -v vi || command -v vim || echo "No text editor found"

# Error handling with OR
start_service() {
    local service="$1"
    systemctl start "$service" || {
        echo "Failed to start $service, trying alternative method..." >&2
        # Alternative startup method
        return 1
    }
}
```

### Combining AND and OR

```shell
#!/bin/bash
# combined_operators.sh

# Complex logic with && and ||
check_system() {
    [ -f /etc/os-release ] && source /etc/os-release && echo "OS: $PRETTY_NAME" || echo "Unknown OS"
    
    # Check disk space and warn if low
    df / | awk 'NR==2 {if ($5 > 80) exit 1}' && echo "Disk space OK" || echo "Warning: Low disk space"
    
    # Check if user can sudo
    sudo -n true 2>/dev/null && echo "Sudo access available" || echo "No sudo access"
}

check_system
```

### Command Sequencing with Semicolon

```shell
#!/bin/bash
# command_sequencing.sh

# Semicolon ensures all commands execute regardless of exit status
cp test.txt /tmp/bak/ ; cp test.txt /tmp

# Equivalent to:
cp test.txt /tmp/bak/
cp test.txt /tmp

# Practical example with error handling
backup_files() {
    echo "Starting backup..."
    cp file1.txt /backup/ ; cp file2.txt /backup/ ; cp file3.txt /backup/
    echo "Backup completed (some operations may have failed)"
}

# Better approach with status checking
backup_files_better() {
    echo "Starting backup..."
    local success_count=0
    local fail_count=0
    
    cp file1.txt /backup/ && ((success_count++)) || ((fail_count++))
    cp file2.txt /backup/ && ((success_count++)) || ((fail_count++))
    cp file3.txt /backup/ && ((success_count++)) || ((fail_count++))
    
    echo "Backup completed: $success_count succeeded, $fail_count failed"
}
```

## 6. Exit Command

### Explicit Exit Status Control

```shell
#!/bin/bash
# explicit_exit.sh

check_host() {
    local host="$1"
    
    if [ -z "$host" ]; then
        echo "Error: No host specified" >&2
        exit 1
    fi
    
    if ! ping -c 1 "$host" > /dev/null 2>&1; then
        echo "Error: $host is not reachable" >&2
        exit 2
    fi
    
    echo "$host is reachable"
    exit 0
}

# Usage
check_host "$1"
```

### Function Return vs Script Exit

```shell
#!/bin/bash
# return_vs_exit.sh

# Function using return (for function exit status)
validate_input() {
    local input="$1"
    if [[ "$input" =~ ^[0-9]+$ ]]; then
        return 0  # Success
    else
        return 1  # Failure
    fi
}

# Function that might exit the entire script
critical_operation() {
    local file="$1"
    
    if [ ! -f "$file" ]; then
        echo "Critical error: File $file not found" >&2
        exit 1  # Exits entire script
    fi
    
    echo "Processing $file"
}

# Demonstration
echo "Testing input validation:"
validate_input "123"
echo "Validation exit status: $?"

validate_input "abc"
echo "Validation exit status: $?"

# This would exit the script if uncommented:
# critical_operation "/nonexistent/file"
```

### Exit Status Ranges and Conventions

```shell
#!/bin/bash
# exit_status_conventions.sh

# Common exit status conventions
SUCCESS=0
GENERAL_ERROR=1
MISSING_DEPENDENCY=3
INVALID_INPUT=4
FILE_NOT_FOUND=5
PERMISSION_DENIED=6
NETWORK_ERROR=7

check_config() {
    local config_file="$1"
    
    if [ ! -f "$config_file" ]; then
        echo "Config file not found: $config_file" >&2
        return $FILE_NOT_FOUND
    fi
    
    if [ ! -r "$config_file" ]; then
        echo "Cannot read config file: $config_file" >&2
        return $PERMISSION_DENIED
    fi
    
    return $SUCCESS
}

main() {
    local config="${1:-/etc/app/config.conf}"
    
    check_config "$config"
    local config_status=$?
    
    case $config_status in
        $SUCCESS)
            echo "Config check passed"
            ;;
        $FILE_NOT_FOUND)
            echo "Please create config file: $config"
            exit $FILE_NOT_FOUND
            ;;
        $PERMISSION_DENIED)
            echo "Please check permissions on: $config"
            exit $PERMISSION_DENIED
            ;;
        *)
            echo "Unknown error: $config_status"
            exit $GENERAL_ERROR
            ;;
    esac
    
    # Main application logic here
    echo "Application running..."
    exit $SUCCESS
}

main "$@"
```

## 7. Advanced Examples

### Comprehensive System Check Script
```shell
#!/bin/bash
# system_check.sh

# Exit status definitions
SUCCESS=0
WARNING=1
ERROR=2
CRITICAL=3

log_message() {
    local level="$1"
    local message="$2"
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] [$level] $message"
}

check_disk_usage() {
    local threshold=80
    local usage=$(df / | awk 'NR==2 {print $5}' | sed 's/%//')
    
    if [ "$usage" -gt 90 ]; then
        log_message "CRITICAL" "Disk usage: ${usage}%"
        return $CRITICAL
    elif [ "$usage" -gt "$threshold" ]; then
        log_message "WARNING" "Disk usage: ${usage}%"
        return $WARNING
    else
        log_message "INFO" "Disk usage: ${usage}% - OK"
        return $SUCCESS
    fi
}

check_memory() {
    local threshold=90
    local usage=$(free | awk 'NR==2{printf "%.0f", $3*100/$2}')
    
    if [ "$usage" -gt 95 ]; then
        log_message "CRITICAL" "Memory usage: ${usage}%"
        return $CRITICAL
    elif [ "$usage" -gt "$threshold" ]; then
        log_message "WARNING" "Memory usage: ${usage}%"
        return $WARNING
    else
        log_message "INFO" "Memory usage: ${usage}% - OK"
        return $SUCCESS
    fi
}

check_network() {
    if ping -c 1 -W 3 8.8.8.8 > /dev/null 2>&1; then
        log_message "INFO" "Network connectivity: OK"
        return $SUCCESS
    else
        log_message "ERROR" "Network connectivity: FAILED"
        return $ERROR
    fi
}

main() {
    local overall_status=$SUCCESS
    local checks=0
    local warnings=0
    local errors=0
    
    log_message "INFO" "Starting system checks..."
    
    # Perform checks
    check_disk_usage; case $? in
        $WARNING) ((warnings++)) ;;
        $ERROR|$CRITICAL) ((errors++)) ;;
    esac
    ((checks++))
    
    check_memory; case $? in
        $WARNING) ((warnings++)) ;;
        $ERROR|$CRITICAL) ((errors++)) ;;
    esac
    ((checks++))
    
    check_network; case $? in
        $WARNING) ((warnings++)) ;;
        $ERROR|$CRITICAL) ((errors++)) ;;
    esac
    ((checks++))
    
    # Determine overall status
    if [ "$errors" -gt 0 ]; then
        overall_status=$CRITICAL
    elif [ "$warnings" -gt 0 ]; then
        overall_status=$WARNING
    else
        overall_status=$SUCCESS
    fi
    
    log_message "INFO" "Checks completed: $checks total, $warnings warnings, $errors errors"
    
    exit $overall_status
}

main "$@"
```

### Command Wrapper with Enhanced Error Handling

```shell
#!/bin/bash
# command_wrapper.sh

# Enhanced command execution with logging and error handling
execute_command() {
    local command_name="$1"
    shift
    local command_to_run="$*"
    local log_file="/var/log/command_wrapper.log"
    
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] Executing: $command_to_run" >> "$log_file"
    
    # Execute the command
    $command_to_run
    local exit_status=$?
    
    if [ $exit_status -eq 0 ]; then
        echo "[$(date '+%Y-%m-%d %H:%M:%S')] SUCCESS: $command_name" >> "$log_file"
    else
        echo "[$(date '+%Y-%m-%d %H:%M:%S')] FAILED: $command_name (exit status: $exit_status)" >> "$log_file"
    fi
    
    return $exit_status
}

# Usage examples
main() {
    echo "Starting command execution wrapper..."
    
    execute_command "System Update" apt-get update
    execute_command "Package Upgrade" apt-get upgrade -y
    execute_command "Cleanup" apt-get autoremove -y
    
    # Check if any command failed
    if [ $? -ne 0 ]; then
        echo "One or more commands failed. Check log for details."
        exit 1
    else
        echo "All commands completed successfully."
        exit 0
    fi
}

main
```

## 8. Best Practices

### Always Check Exit Statuses

```shell
#!/bin/bash
# best_practices.sh

# Bad: Ignoring exit status
cp important_file.txt /backup/

# Good: Checking exit status
if ! cp important_file.txt /backup/; then
    echo "Backup failed!" >&2
    exit 1
fi

# Better: With detailed error message
cp important_file.txt /backup/ || {
    echo "Error: Failed to backup important_file.txt" >&2
    exit 1
}
```

### Use Meaningful Exit Codes

```shell
#!/bin/bash
# meaningful_exit_codes.sh

# Define meaningful exit codes
readonly E_SUCCESS=0
readonly E_INVALID_ARG=1
readonly E_FILE_NOT_FOUND=2
readonly E_NETWORK_ERROR=3
readonly E_PERMISSION_DENIED=4
readonly E_DEPENDENCY_MISSING=5

validate_environment() {
    # Check for required commands
    for cmd in curl jq; do
        if ! command -v "$cmd" > /dev/null 2>&1; then
            echo "Error: $cmd is required but not installed" >&2
            return $E_DEPENDENCY_MISSING
        fi
    done
    
    # Check network connectivity
    if ! ping -c 1 8.8.8.8 > /dev/null 2>&1; then
        return $E_NETWORK_ERROR
    fi
    
    return $E_SUCCESS
}
```

###  Handle Signals and Cleanup

```shell
#!/bin/bash
# signal_handling.sh

# Trap signals to perform cleanup
cleanup() {
    echo "Cleaning up..."
    # Remove temporary files, close connections, etc.
    rm -f /tmp/temp_file.$$
    exit 1
}

trap cleanup SIGINT SIGTERM

main() {
    echo "Running main process (PID: $$)"
    # Simulate work
    sleep 60
    exit 0
}

main
```

### 4. Document Exit Statuses

```shell
#!/bin/bash
# well_documented.sh

##
# Script: well_documented.sh
# Purpose: Example of well-documented exit statuses
#
# Exit Statuses:
#   0 - Success
#   1 - Invalid arguments
#   2 - Required file not found
#   3 - Network connectivity issue
#   4 - Permission denied
#   5 - External command failed
##

main() {
    # Your script logic here
    return 0
}

main "$@"
```


