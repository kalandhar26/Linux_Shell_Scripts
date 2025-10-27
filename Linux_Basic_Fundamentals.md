# 1. Getting Started with Shell Scripts

## Shebang Line

1. The shebang (#!) tells the system which interpreter to use for executing the script.
2. If no shebang is specified, the script uses your current shell
3. Different shells have varying syntax and features
4. Bash is the most commonly used shell for scripting

```shell
#!/bin/bash
echo "This script uses bash as the interpreter"

#!/bin/csh
echo "This script uses csh as the interpreter"

#!/bin/ksh
echo "This script uses ksh as the interpreter"

#!/bin/zsh
echo "This script uses zsh as the interpreter"
```

## Basic Script Structure

```shell
#!/bin/bash
# This is a comment
echo "Hello, World!"
```

## Making Scripts Executable

```shell
chmod +x script.sh
./script.sh
```

----

# 2. Creating and Using Variables

## Variable Basics

```shell
#!/bin/bash
# Variable assignment
VARIABLE_NAME="value"
SERVER_NAME=$(hostname)
CURRENT_DATE=`date`  # Older syntax

# Using variables
echo "Server: $SERVER_NAME"
echo "Date: ${CURRENT_DATE}"  # Curly braces for clarity
```

## Variable Rules

- **Case sensitive:** VAR ≠ var
- **Convention:** UPPERCASE for environment/config variables
- **Assignment:** No spaces around =
- **Valid characters:** Letters, numbers, underscore
- **Reference:** Use $ before variable name

----
## Command Substitution Examples

```shell
#!/bin/bash
# Modern syntax (recommended)
FILES=$(ls)
USERS=$(who | wc -l)
SYSTEM_INFO=$(uname -a)

# Older syntax
FILES=`ls`
USERS=`who | wc -l`

echo "Files in directory: $FILES"
echo "Logged in users: $USERS"
echo "System info: $SYSTEM_INFO"
```
# 3. Testing and Decision-Making

## Test Command Syntax
```shell
[ condition-to-test-for ]
test condition-to-test-for
```

## File Operators

```shell
#!/bin/bash
FILE="/etc/passwd"

if [ -e "$FILE" ]; then
    echo "$FILE exists"
fi

if [ -f "$FILE" ]; then
    echo "$FILE is a regular file"
fi

if [ -d "/etc" ]; then
    echo "/etc is a directory"
fi

if [ -r "$FILE" ]; then
    echo "$FILE is readable"
fi

if [ -w "$FILE" ]; then
    echo "$FILE is writable"
fi

if [ -x "$FILE" ]; then
    echo "$FILE is executable"
fi

if [ -s "$FILE" ]; then
    echo "$FILE is not empty"
fi
```

## String Operators

```shell
#!/bin/bash
STRING1="hello"
STRING2="world"
EMPTY_STRING=""

if [ -z "$EMPTY_STRING" ]; then
    echo "String is empty"
fi

if [ -n "$STRING1" ]; then
    echo "String is not empty"
fi

if [ "$STRING1" = "hello" ]; then
    echo "Strings are equal"
fi

if [ "$STRING1" != "$STRING2" ]; then
    echo "Strings are not equal"
fi
```

## Arithmetic Operators

```shell
#!/bin/bash
NUM1=10
NUM2=20

if [ $NUM1 -eq $NUM2 ]; then
    echo "Numbers are equal"
fi

if [ $NUM1 -ne $NUM2 ]; then
    echo "Numbers are not equal"
fi

if [ $NUM1 -lt $NUM2 ]; then
    echo "$NUM1 is less than $NUM2"
fi

if [ $NUM1 -le $NUM2 ]; then
    echo "$NUM1 is less than or equal to $NUM2"
fi

if [ $NUM1 -gt $NUM2 ]; then
    echo "$NUM1 is greater than $NUM2"
fi

if [ $NUM1 -ge $NUM2 ]; then
    echo "$NUM1 is greater than or equal to $NUM2"
fi
```
----

# 4. Command Line Arguments

## Positional Parameters
```shell
#!/bin/bash
# $0: script name
# $1: first argument
# $2: second argument
# $@: all arguments
# $#: number of arguments

echo "Script name: $0"
echo "First argument: $1"
echo "Second argument: $2"
echo "All arguments: $@"
echo "Number of arguments: $#"
```

## Example: User Archive Script

```shell
#!/bin/bash
# archive_user.sh

echo "Executing script: $0"

if [ $# -eq 0 ]; then
    echo "Error: No users specified"
    echo "Usage: $0 username1 [username2 ...]"
    exit 1
fi

for USER in $@; do
    echo "Archiving user: $USER"
    
    # Lock the account
    sudo passwd -l $USER
    
    # Create archive of home directory
    sudo tar czf /archives/${USER}.tar.gz /home/${USER} 2>/dev/null
    
    if [ $? -eq 0 ]; then
        echo "Successfully archived $USER"
    else
        echo "Failed to archive $USER"
    fi
done
```

## Using Shift Command
```shell
#!/bin/bash
# process_args.sh

echo "Total arguments: $#"

while [ $# -gt 0 ]; do
    echo "Processing: $1"
    shift  # Shift to next argument
done
```

----

# 5. Input and Output

## Reading User Input
```shell
#!/bin/bash
# read_input.sh

# Basic read
echo "Enter your name:"
read NAME
echo "Hello, $NAME!"

# Read with prompt
read -p "Enter your age: " AGE
echo "You are $AGE years old"

# Read silently (for passwords)
read -s -p "Enter password: " PASSWORD
echo
echo "Password received"

# Read with timeout
read -t 10 -p "Enter value (10 sec timeout): " TIMED_INPUT
echo "You entered: $TIMED_INPUT"

# Read multiple values
read -p "Enter name and age: " NAME AGE
echo "Name: $NAME, Age: $AGE"
```
## Input Validation Example
```shell
#!/bin/bash
# validated_input.sh

while true; do
    read -p "Enter a number between 1 and 10: " NUMBER
    
    # Check if input is a number
    if ! [[ "$NUMBER" =~ ^[0-9]+$ ]]; then
        echo "Error: Please enter a valid number"
        continue
    fi
    
    # Check range
    if [ $NUMBER -ge 1 ] && [ $NUMBER -le 10 ]; then
        echo "Valid number: $NUMBER"
        break
    else
        echo "Error: Number must be between 1 and 10"
    fi
done
```
----

# 6. If Statements

## Basic If Statement
```shell
#!/bin/bash
MY_SHELL="bash"

if [ "$MY_SHELL" = "bash" ]; then
    echo "You seem to like the bash shell."
fi
```

## If/Else Statement

```shell
#!/bin/bash
MY_SHELL="csh"

if [ "$MY_SHELL" = "bash" ]; then
    echo "You seem to like the bash shell."
else
    echo "You do not seem to like bash shell."
fi
```

## If/Elif/Else Statement

```shell
#!/bin/bash
MY_SHELL="zsh"

if [ "$MY_SHELL" = "bash" ]; then
    echo "You seem to like the bash shell."
elif [ "$MY_SHELL" = "csh" ]; then
    echo "You seem to like the csh shell."
elif [ "$MY_SHELL" = "zsh" ]; then
    echo "You seem to like the zsh shell."
else
    echo "You do not seem to like bash, csh, or zsh shell."
fi
```
## File Check Example
```shell
#!/bin/bash
# file_checker.sh

FILE=$1

if [ -z "$FILE" ]; then
    echo "Usage: $0 filename"
    exit 1
fi

if [ -e "$FILE" ]; then
    if [ -f "$FILE" ]; then
        echo "$FILE is a regular file"
    elif [ -d "$FILE" ]; then
        echo "$FILE is a directory"
    fi
    
    if [ -r "$FILE" ]; then
        echo "$FILE is readable"
    fi
    
    if [ -w "$FILE" ]; then
        echo "$FILE is writable"
    fi
    
    if [ -x "$FILE" ]; then
        echo "$FILE is executable"
    fi
else
    echo "$FILE does not exist"
fi
```

----

# 7. Exit Statuses

## Understanding Exit Codes
```shell
#!/bin/bash
# exit_status.sh

# Every command returns an exit status
# 0 = success, non-zero = failure

ls /tmp
echo "Exit status of ls: $?"

ls /nonexistent_directory 2>/dev/null
echo "Exit status of failed ls: $?"

# Using exit status in conditions
if ls /tmp >/dev/null 2>&1; then
    echo "ls /tmp succeeded"
else
    echo "ls /tmp failed"
fi

# Setting custom exit status
read -p "Enter a number: " NUM
if [[ ! "$NUM" =~ ^[0-9]+$ ]]; then
    echo "Error: Not a number" >&2
    exit 1
fi

echo "Valid number: $NUM"
exit 0
```
## Exit Status Practice

```shell
#!/bin/bash
# check_service.sh

SERVICE=$1

if [ -z "$SERVICE" ]; then
    echo "Usage: $0 service_name"
    exit 1
fi

# Check if service is running
if systemctl is-active --quiet "$SERVICE"; then
    echo "$SERVICE is running"
    exit 0
else
    echo "$SERVICE is not running" >&2
    exit 2
fi
```

----

# 8. Functions
## Basic Function Syntax
```shell
#!/bin/bash
# functions.sh

# Function definition
greet_user() {
    local NAME=$1
    echo "Hello, $NAME!"
    return 0
}

# Function with return value
add_numbers() {
    local RESULT=$(( $1 + $2 ))
    echo $RESULT  # Output result
}

# Function that checks file
check_file_type() {
    local FILE=$1
    
    if [ ! -e "$FILE" ]; then
        echo "File does not exist"
        return 1
    fi
    
    if [ -f "$FILE" ]; then
        echo "Regular file"
    elif [ -d "$FILE" ]; then
        echo "Directory"
    else
        echo "Other file type"
    fi
}

# Using functions
greet_user "Alice"
SUM=$(add_numbers 5 3)
echo "Sum: $SUM"

check_file_type "/etc/passwd"
```
## Advanced Function Example
```shell
#!/bin/bash
# calculator.sh

calculate() {
    local OPERATION=$1
    local NUM1=$2
    local NUM2=$3
    local RESULT
    
    case $OPERATION in
        "add")
            RESULT=$((NUM1 + NUM2))
            ;;
        "subtract")
            RESULT=$((NUM1 - NUM2))
            ;;
        "multiply")
            RESULT=$((NUM1 * NUM2))
            ;;
        "divide")
            if [ $NUM2 -eq 0 ]; then
                echo "Error: Division by zero" >&2
                return 1
            fi
            RESULT=$((NUM1 / NUM2))
            ;;
        *)
            echo "Error: Unknown operation" >&2
            return 1
            ;;
    esac
    
    echo $RESULT
    return 0
}

# Usage
echo "Addition: $(calculate add 10 5)"
echo "Division: $(calculate divide 10 2)"
```
----

# 9. Wildcards
## Common Wildcard Patterns
```shell
#!/bin/bash
# wildcards.sh

echo "All files: *"
ls *

echo "Text files: *.txt"
ls *.txt

echo "Single character: ?"
ls file?.txt

echo "Character range: [a-c]*"
ls [a-c]*

echo "Negation: [!a]*"
ls [!a]*

echo "Multiple patterns: {.txt,.sh}"
ls *{.txt,.sh}
```

## Practical Wildcard Usage

```shell
#!/bin/bash
# organize_files.sh

# Create sample files
touch file1.txt file2.txt file3.jpg file4.png script.sh

echo "Text files:"
ls *.txt

echo "Image files:"
ls *.jpg *.png

echo "Backup all text files:"
for FILE in *.txt; do
    cp "$FILE" "${FILE%.txt}.bak"
    echo "Backed up: $FILE"
done

echo "Remove temporary files:"
rm -f temp*

echo "List files with specific pattern:"
ls file[1-3].*
```

----

# 10. For Loops
## Basic For Loop
```shell
#!/bin/bash
# basic_loops.sh

# Loop through list
for COLOR in red green blue; do
    echo "COLOR: $COLOR"
done

# Loop through variable
COLORS="red green blue yellow"
for COLOR in $COLORS; do
    echo "COLOR: $COLOR"
done

# Loop through command output
for USER in $(who | cut -d' ' -f1 | sort -u); do
    echo "Logged in user: $USER"
done
```

## File Processing Loop
```shell
#!/bin/bash
# rename_photos.sh

DATE=$(date +%F)

for PICTURE in *.jpg; do
    if [ -f "$PICTURE" ]; then
        NEW_NAME="${DATE}-${PICTURE}"
        echo "Renaming ${PICTURE} to ${NEW_NAME}"
        mv "${PICTURE}" "${NEW_NAME}"
    fi
done

echo "Renaming complete"
```
## Number Range Loop

```shell
#!/bin/bash
# number_loop.sh

# Loop through number range
for i in {1..5}; do
    echo "Number: $i"
done

# Loop with step
for i in {1..10..2}; do
    echo "Odd number: $i"
done

# Traditional C-style loop
for (( i=0; i<5; i++ )); do
    echo "Counter: $i"
done
```

----

# 11. Case Statements
## Basic Case Statement
```shell
#!/bin/bash
# case_example.sh

read -p "Enter yes or no: " ANSWER

case "$ANSWER" in
    [Yy]|[Yy][Ee][Ss])
        echo "You answered yes"
        ;;
    [Nn]|[Nn][Oo])
        echo "You answered no"
        ;;
    *)
        echo "Invalid answer"
        exit 1
        ;;
esac
```
## File Extension Handler
```shell
#!/bin/bash
# file_handler.sh

FILE=$1

if [ -z "$FILE" ]; then
    echo "Usage: $0 filename"
    exit 1
fi

# Get file extension
EXTENSION="${FILE##*.}"

case "$EXTENSION" in
    txt)
        echo "Text file - displaying content:"
        cat "$FILE"
        ;;
    jpg|png|gif)
        echo "Image file - would display with image viewer"
        ;;
    sh)
        echo "Shell script - checking syntax:"
        bash -n "$FILE"
        ;;
    *)
        echo "Unknown file type: $EXTENSION"
        ;;
esac
```
## Service Management Case

```shell
#!/bin/bash
# service_manager.sh

ACTION=$1
SERVICE=$2

case "$ACTION" in
    start)
        echo "Starting $SERVICE..."
        systemctl start "$SERVICE"
        ;;
    stop)
        echo "Stopping $SERVICE..."
        systemctl stop "$SERVICE"
        ;;
    restart)
        echo "Restarting $SERVICE..."
        systemctl restart "$SERVICE"
        ;;
    status)
        systemctl status "$SERVICE"
        ;;
    *)
        echo "Usage: $0 {start|stop|restart|status} service_name"
        exit 1
        ;;
esac
```
----

# 12. Logging

## Basic Logging Function
```shell
#!/bin/bash
# logging.sh

LOG_FILE="/var/log/myscript.log"

# Logging function
log_message() {
    local LEVEL=$1
    local MESSAGE=$2
    local TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')
    
    echo "$TIMESTAMP [$LEVEL] $MESSAGE" | tee -a "$LOG_FILE"
}

# Usage examples
log_message "INFO" "Script started"
log_message "WARNING" "This is a warning"
log_message "ERROR" "This is an error"

# Function with different log levels
debug() { log_message "DEBUG" "$1"; }
info() { log_message "INFO" "$1"; }
warn() { log_message "WARNING" "$1"; }
error() { log_message "ERROR" "$1"; }

# Using log functions
info "Processing started"
debug "Variable value: $SOME_VAR"
warn "Low disk space"
error "Failed to connect to database"
```
## Advanced Logging System
```shell
#!/bin/bash
# advanced_logging.sh

SCRIPT_NAME=$(basename "$0")
LOG_DIR="/var/log/${SCRIPT_NAME%.*}"
LOG_FILE="$LOG_DIR/$(date '+%Y-%m-%d').log"

# Create log directory if it doesn't exist
mkdir -p "$LOG_DIR"

# Logging levels
DEBUG=0
INFO=1
WARNING=2
ERROR=3

# Current log level
LOG_LEVEL=$INFO

# Log function
log() {
    local LEVEL=$1
    local LEVEL_NAME=$2
    local MESSAGE=$3
    
    if [ $LEVEL -ge $LOG_LEVEL ]; then
        local TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')
        echo "$TIMESTAMP [$LEVEL_NAME] $MESSAGE" | tee -a "$LOG_FILE"
    fi
}

# Convenience functions
log_debug() { log $DEBUG "DEBUG" "$1"; }
log_info() { log $INFO "INFO" "$1"; }
log_warn() { log $WARNING "WARNING" "$1"; }
log_error() { log $ERROR "ERROR" "$1"; }

# Example usage
log_info "Script initialization complete"
log_debug "Debug information"
log_warn "This is a warning message"
log_error "This is an error message"
```

----

# 13. Debugging Tips

## Debugging Techniques

```shell
#!/bin/bash
# debugging_demo.sh

# Method 1: Print debug information
set -x  # Turn on debugging
echo "This will show the command before execution"
set +x  # Turn off debugging

# Method 2: Check variable values
NAME="Alice"
echo "Debug: NAME=$NAME" >&2

# Method 3: Function tracing
debug() {
    echo "DEBUG: $*" >&2
}

debug "Starting processing"

# Method 4: Exit on error
set -e  # Exit immediately on any error
# set -u  # Exit on undefined variables
# set -o pipefail  # Exit on pipe failures

# Method 5: Verbose mode
set -v  # Print shell input lines
echo "Verbose mode example"
set +v  # Turn off verbose mode
```
## Practical Debugging Script

```shell
#!/bin/bash
# debug_script.sh

# Enable strict mode
set -euo pipefail

# Debug function
debug() {
    if [ "${DEBUG:-0}" -eq 1 ]; then
        echo "DEBUG: $*" >&2
    fi
}

# Main script with debugging
main() {
    debug "Script started"
    
    local INPUT_FILE=${1:-}
    
    if [ -z "$INPUT_FILE" ]; then
        echo "Error: No input file specified" >&2
        return 1
    fi
    
    debug "Input file: $INPUT_FILE"
    
    if [ ! -f "$INPUT_FILE" ]; then
        echo "Error: File $INPUT_FILE not found" >&2
        return 1
    fi
    
    debug "File exists, processing..."
    
    # Process file
    local LINE_COUNT=$(wc -l < "$INPUT_FILE")
    debug "Line count: $LINE_COUNT"
    
    echo "File processed successfully: $INPUT_FILE"
    echo "Total lines: $LINE_COUNT"
}

# Run main function with all arguments
main "$@"
```

----

# 14. Bash Shell Options

## Useful Bash Options
```shell
#!/bin/bash
# shell_options.sh

echo "Current shell options: $-"

# Common useful options
set -e  # Exit on error
set -u  # Treat unset variables as errors
set -o pipefail  # Pipeline fails if any command fails
set -x  # Print commands before execution

# Example showing options in action
process_file() {
    local file=$1
    
    # These would fail with set -u if variable is unset
    echo "Processing: $file"
    
    # This would exit with set -e if command fails
    ls "$file"
    
    # This would catch pipeline failures with pipefail
    cat "$file" | grep "pattern" | wc -l
}

# Restore original options
set +e
set +u
set +o pipefail
set +x

# Script continues...
echo "Script completed"
```
## Option Management Example

```shell
#!/bin/bash
# option_management.sh

# Save current options
OLD_OPTS=$-

# Function to restore options
restore_options() {
    set -$OLD_OPTS
}

# Trap to restore options on exit
trap restore_options EXIT

# Set strict mode for critical section
set -euo pipefail

echo "In strict mode section"
# Your critical code here

# Restore options manually if needed
restore_options

echo "Back to original options"
```
----