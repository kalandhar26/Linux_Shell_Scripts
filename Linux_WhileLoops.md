# While Loops: Comprehensive Guide

## 1. While Loop Basics

### Basic While Loop Syntax

```shell
while [ CONDITION_IS_TRUE ]
do
    # Commands that may change the condition
    command1
    command2
    commandN
done
```

### Simple Counter Example

```shell
#!/bin/bash
# basic_while.sh

echo "=== Basic Counter Example ==="

COUNT=1
while [ $COUNT -le 5 ]
do
    echo "Count: $COUNT"
    ((COUNT++))
done

echo "Loop completed!"
```
o/p:

```text
=== Basic Counter Example ===
Count: 1
Count: 2
Count: 3
Count: 4
Count: 5
Loop completed!
```

## 2. Controlled Loops

### Explicit Number of Iterations

```shell
#!/bin/bash
# explicit_iterations.sh

echo "=== Project Directory Creation ==="

INDEX=1
while [ $INDEX -lt 6 ]
do
    echo "Creating project-${INDEX}"
    mkdir -p "/tmp/project-${INDEX}"
    ((INDEX++))
done

echo "Created project directories:"
ls -d /tmp/project-*
```
output:
```text
=== Project Directory Creation ===
Creating project-1
Creating project-2
Creating project-3
Creating project-4
Creating project-5
Created project directories:
/tmp/project-1  /tmp/project-2  /tmp/project-3  /tmp/project-4  /tmp/project-5
```

### Mathematical Conditions
```shell
#!/bin/bash
# mathematical_conditions.sh

echo "=== Mathematical Conditions ==="

# Countdown example
TIMER=10
while [ $TIMER -gt 0 ]
do
    echo "Countdown: $TIMER"
    sleep 1
    ((TIMER--))
done
echo "Blast off! 🚀"

echo -e "\n=== Even Numbers ==="
NUM=2
while [ $NUM -le 20 ]
do
    echo "Even number: $NUM"
    ((NUM=NUM+2))
done
```

### String-based Conditions

```shell
#!/bin/bash
# string_conditions.sh

echo "=== String-based Conditions ==="

# Loop until specific string is entered
INPUT=""
while [ "$INPUT" != "quit" ]
do
    read -p "Enter a command (type 'quit' to exit): " INPUT
    echo "You entered: $INPUT"
done
echo "Goodbye!"

echo -e "\n=== Case-insensitive Check ==="
RESPONSE=""
while [[ "${RESPONSE,,}" != "yes" ]]
do
    read -p "Do you agree? (yes/no): " RESPONSE
done
echo "Thank you for agreeing!"
```
## 3. Infinite Loops

### Intentional Infinite Loops

```shell
#!/bin/bash
# infinite_loops.sh

echo "=== Intentional Infinite Loops ==="

echo "1. Using true command:"
echo "   Press Ctrl+C to stop this loop"
COUNT=1
while true
do
    echo "Loop iteration: $COUNT"
    sleep 1
    ((COUNT++))
    # In real scenarios, you'd have a break condition
    if [ $COUNT -gt 5 ]; then
        echo "Breaking after 5 iterations"
        break
    fi
done

echo -e "\n2. Using colon operator:"
ITER=1
while :
do
    echo "Infinite loop iteration: $ITER"
    sleep 1
    ((ITER++))
    if [ $ITER -gt 3 ]; then
        echo "Breaking after 3 iterations"
        break
    fi
done

echo -e "\n3. Server monitoring example:"
# Simulating a server monitor
SERVER_UP=true
MONITOR_COUNT=1
while $SERVER_UP
do
    echo "Monitoring server... Check #$MONITOR_COUNT"
    sleep 2
    ((MONITOR_COUNT++))
    
    # Simulate server going down after 4 checks
    if [ $MONITOR_COUNT -gt 4 ]; then
        SERVER_UP=false
        echo "Server monitoring stopped"
    fi
done
```

### Dangerous Infinite Loops (What to Avoid)

```shell
#!/bin/bash
# dangerous_loops.sh

echo "=== Dangerous Infinite Loops ==="

# ❌ DANGEROUS: Condition never changes
echo "1. Never-changing condition:"
# UNCOMMENT ONLY IF YOU WANT TO TEST (AND BE READY TO KILL THE PROCESS)
# COUNT=1
# while [ $COUNT -lt 10 ]
# do
#     echo "This will run forever: $COUNT"
#     # COUNT is never incremented!
#     sleep 1
# done

# ❌ DANGEROUS: Missing increment
echo "2. Missing increment example (commented for safety):"
# INDEX=1
# while [ $INDEX -le 5 ]
# do
#     echo "Creating file-$INDEX"
#     touch "/tmp/file-$INDEX"
#     # Forgot: ((INDEX++))
# done

# ✅ SAFE: Properly controlled loop
echo "3. Safe loop with proper control:"
SAFE_COUNT=1
while [ $SAFE_COUNT -le 3 ]
do
    echo "Safe iteration: $SAFE_COUNT"
    ((SAFE_COUNT++))
done
```

## 4. Loop Control with User Input

### Basic User Input Validation

```shell
#!/bin/bash
# user_input_validation.sh

echo "=== User Input Validation ==="

# Example 1: Simple confirmation loop
CORRECT=""
while [ "$CORRECT" != "y" ]
do
    read -p "Enter your name: " NAME
    read -p "Is '${NAME}' correct? (y/n): " CORRECT
    CORRECT=$(echo "$CORRECT" | tr '[:upper:]' '[:lower:]')
done
echo "Hello, $NAME!"

# Example 2: Menu system
CHOICE=""
while [[ ! "$CHOICE" =~ ^[1-4]$ ]]
do
    echo -e "\n=== Menu ==="
    echo "1. Show date"
    echo "2. Show user"
    echo "3. Show directory"
    echo "4. Exit"
    read -p "Enter your choice [1-4]: " CHOICE
    
    case $CHOICE in
        1) echo "Current date: $(date)" ;;
        2) echo "Current user: $(whoami)" ;;
        3) echo "Current directory: $(pwd)" ;;
        4) echo "Goodbye!" ;;
        *) echo "Invalid choice. Please enter 1-4." ;;
    esac
done
```

### Advanced Input Handling

```shell
#!/bin/bash
# advanced_input.sh

echo "=== Advanced Input Handling ==="

# Password strength checker
while true
do
    read -s -p "Enter a password (min 8 chars, with number and special char): " PASSWORD
    echo
    
    # Check password strength
    if [ ${#PASSWORD} -lt 8 ]; then
        echo "❌ Password too short (min 8 characters)"
        continue
    fi
    
    if ! [[ "$PASSWORD" =~ [0-9] ]]; then
        echo "❌ Password must contain at least one number"
        continue
    fi
    
    if ! [[ "$PASSWORD" =~ [!@#$%^&*] ]]; then
        echo "❌ Password must contain at least one special character (!@#$%^&*)"
        continue
    fi
    
    read -s -p "Confirm password: " CONFIRM_PASSWORD
    echo
    
    if [ "$PASSWORD" != "$CONFIRM_PASSWORD" ]; then
        echo "❌ Passwords don't match"
        continue
    fi
    
    echo "✅ Password set successfully!"
    break
done

# Number guessing game
echo -e "\n=== Number Guessing Game ==="
SECRET=$((RANDOM % 100 + 1))
ATTEMPTS=0
MAX_ATTEMPTS=7

echo "I'm thinking of a number between 1 and 100. You have $MAX_ATTEMPTS attempts."

while [ $ATTEMPTS -lt $MAX_ATTEMPTS ]
do
    read -p "Enter your guess: " GUESS
    
    # Validate input
    if ! [[ "$GUESS" =~ ^[0-9]+$ ]]; then
        echo "Please enter a valid number."
        continue
    fi
    
    ((ATTEMPTS++))
    
    if [ $GUESS -eq $SECRET ]; then
        echo "🎉 Congratulations! You guessed it in $ATTEMPTS attempts!"
        break
    elif [ $GUESS -lt $SECRET ]; then
        echo "📈 Too low! Attempts left: $((MAX_ATTEMPTS - ATTEMPTS))"
    else
        echo "📉 Too high! Attempts left: $((MAX_ATTEMPTS - ATTEMPTS))"
    fi
    
    if [ $ATTEMPTS -eq $MAX_ATTEMPTS ]; then
        echo "😞 Game over! The number was $SECRET"
    fi
done
```

## 5. Command Exit Status Control

### Monitoring Commands

```shell
#!/bin/bash
# command_monitoring.sh

echo "=== Command Exit Status Control ==="

# Example 1: Ping monitoring
echo "1. Monitoring host availability:"
HOST="google.com"
while ping -c 1 "$HOST" >/dev/null 2>&1
do
    echo "✅ $HOST is still up..."
    sleep 5
done

echo "❌ $HOST is down, continuing..."

# Example 2: Process monitoring
echo -e "\n2. Process monitoring:"
PROCESS_NAME="bash"
while pgrep "$PROCESS_NAME" >/dev/null
do
    echo "✅ $PROCESS_NAME is still running..."
    sleep 2
    # Simulate process termination after 3 checks
    if [ $((RANDOM % 3)) -eq 0 ]; then
        echo "Simulating process termination..."
        break
    fi
done
echo "❌ $PROCESS_NAME is no longer running"

# Example 3: File monitoring
echo -e "\n3. File monitoring:"
FILENAME="/tmp/monitor_file.txt"
touch "$FILENAME"

echo "Monitoring file: $FILENAME (delete it to stop monitoring)"
while [ -f "$FILENAME" ]
do
    echo "✅ File exists, size: $(wc -c < "$FILENAME") bytes"
    sleep 3
done
echo "❌ File has been removed"
```

### Service Health Checks

```shell
#!/bin/bash
# service_health.sh

echo "=== Service Health Checks ==="

check_service() {
    local service=$1
    local port=$2
    local max_attempts=$3
    
    echo "Checking $service on port $port..."
    
    attempt=1
    while [ $attempt -le $max_attempts ]
    do
        # Simulate service check (in real scenario, use nc, curl, etc.)
        if nc -z localhost $port 2>/dev/null; then
            echo "✅ $service is healthy (attempt $attempt/$max_attempts)"
            return 0
        else
            echo "❌ $service check failed (attempt $attempt/$max_attempts)"
            sleep 2
            ((attempt++))
        fi
    done
    
    echo "💥 $service failed health check after $max_attempts attempts"
    return 1
}

# Simulate service checks
echo "1. Database service:"
check_service "database" 5432 3

echo -e "\n2. Web service:"
check_service "web" 8080 3

echo -e "\n3. Cache service:"
check_service "cache" 6379 3
```

## 6. Reading Files Line by Line

### Basic File Reading

```shell
#!/bin/bash
# read_files.sh

echo "=== Reading Files Line by Line ==="

# Create a sample file
cat > /tmp/sample_data.txt << EOF
Alice:25:Engineer
Bob:30:Designer
Charlie:35:Manager
Diana:28:Developer
Eve:32:Analyst
EOF

echo "1. Basic file reading:"
LINE_NUM=1
while read LINE
do
    echo "Line $LINE_NUM: $LINE"
    ((LINE_NUM++))
done < /tmp/sample_data.txt

echo -e "\n2. Processing fields:"
while IFS=: read NAME AGE JOB
do
    echo "Name: $NAME, Age: $AGE, Job: $JOB"
done < /tmp/sample_data.txt

echo -e "\n3. Filtered reading:"
while read LINE
do
    if [[ "$LINE" == *"Developer"* ]]; then
        echo "Developer found: $LINE"
    fi
done < /tmp/sample_data.txt
```

### System File Processing

```shell
#!/bin/bash
# system_files.sh

echo "=== System File Processing ==="

# Example 1: Processing /etc/passwd
echo "1. User information from /etc/passwd:"
while IFS=: read USERNAME PASSWORD UID GID FULLNAME HOME SHELL
do
    if [ $UID -ge 1000 ] && [ $UID -le 60000 ]; then
        echo "User: $USERNAME, UID: $UID, Home: $HOME"
    fi
done < /etc/passwd

# Example 2: Processing command output
echo -e "\n2. Disk usage monitoring:"
df -h | while read FILESYSTEM SIZE USED AVAIL USE% MOUNT
do
    # Skip header line
    if [ "$FILESYSTEM" == "Filesystem" ]; then
        continue
    fi
    
    # Remove % sign from USE%
    USAGE_PCT=${USE%\%}
    
    if [ $USAGE_PCT -gt 80 ]; then
        echo "⚠️  High disk usage: $MOUNT ($USE%)"
    fi
done

# Example 3: Config file processing
echo -e "\n3. Config file parsing:"
cat > /tmp/app.conf << EOF
# Application configuration
server.port=8080
database.url=jdbc:postgresql://localhost:5432/mydb
cache.enabled=true
log.level=INFO
EOF

while read LINE
do
    # Skip empty lines and comments
    [[ -z "$LINE" ]] && continue
    [[ "$LINE" =~ ^# ]] && continue
    
    # Parse key=value pairs
    if [[ "$LINE" =~ ^([^=]+)=(.*)$ ]]; then
        KEY="${BASH_REMATCH[1]}"
        VALUE="${BASH_REMATCH[2]}"
        echo "Config: $KEY -> $VALUE"
    fi
done < /tmp/app.conf
```

### Advanced File Processing with grep

```shell
#!/bin/bash
# grep_processing.sh

echo "=== Processing with grep ==="

# Create test fstab-like file
cat > /tmp/test_fstab << EOF
# /etc/fstab example
UUID=1234-5678 /boot ext4 defaults 0 2
UUID=abcd-efgh / xfs defaults 0 1
UUID=wxyz-1234 /home xfs defaults 0 2
UUID=9876-5432 /var ext4 defaults 0 2
EOF

echo "1. XFS filesystems:"
grep xfs /tmp/test_fstab | while read LINE
do
    echo "XFS filesystem: $LINE"
    # Extract device and mount point
    DEVICE=$(echo "$LINE" | awk '{print $1}')
    MOUNT_POINT=$(echo "$LINE" | awk '{print $2}')
    echo "  Device: $DEVICE, Mount: $MOUNT_POINT"
done

echo -e "\n2. Processing with line numbers:"
LINE_COUNT=1
grep -v "^#" /tmp/test_fstab | while read LINE
do
    echo "Line $LINE_COUNT: $LINE"
    ((LINE_COUNT++))
done

echo -e "\n3. Complex filtering:"
while read LINE
do
    # Skip comments and empty lines
    [[ "$LINE" =~ ^# ]] && continue
    [[ -z "$LINE" ]] && continue
    
    # Check filesystem type
    if echo "$LINE" | grep -q "xfs"; then
        FS_TYPE="XFS"
    elif echo "$LINE" | grep -q "ext4"; then
        FS_TYPE="EXT4"
    else
        FS_TYPE="OTHER"
    fi
    
    MOUNT_POINT=$(echo "$LINE" | awk '{print $2}')
    echo "Mount: $MOUNT_POINT, Type: $FS_TYPE"
done < /tmp/test_fstab
```

## 7. Break and Continue Statements

### Break Statement Examples

```shell
#!/bin/bash
# break_examples.sh

echo "=== Break Statement Examples ==="

# Example 1: Break on condition
echo "1. Break when number > 5:"
COUNT=1
while [ $COUNT -le 10 ]
do
    echo "Count: $COUNT"
    if [ $COUNT -eq 6 ]; then
        echo "Breaking at count 6"
        break
    fi
    ((COUNT++))
done

# Example 2: Break in nested loops
echo -e "\n2. Nested loop break:"
OUTER=1
while [ $OUTER -le 3 ]
do
    echo "Outer loop: $OUTER"
    INNER=1
    while [ $INNER -le 5 ]
    do
        echo "  Inner loop: $INNER"
        if [ $INNER -eq 3 ]; then
            echo "  Breaking inner loop"
            break
        fi
        ((INNER++))
    done
    ((OUTER++))
done

# Example 3: Break with user input
echo -e "\n3. Break on user command:"
while true
do
    read -p "Enter a number (0 to exit): " NUM
    if [ "$NUM" -eq 0 ]; then
        echo "Exiting..."
        break
    fi
    echo "You entered: $NUM"
done
```

### Continue Statement Examples

```shell
#!/bin/bash
# continue_examples.sh

echo "=== Continue Statement Examples ==="

# Example 1: Skip even numbers
echo "1. Skip even numbers:"
NUM=1
while [ $NUM -le 10 ]
do
    if [ $((NUM % 2)) -eq 0 ]; then
        ((NUM++))
        continue
    fi
    echo "Odd number: $NUM"
    ((NUM++))
done

# Example 2: Skip specific files
echo -e "\n2. Processing files (skip .tmp files):"
for FILE in /tmp/*; do
    if [[ "$FILE" == *.tmp ]] || [[ "$FILE" == *"temp"* ]]; then
        continue
    fi
    if [ -f "$FILE" ]; then
        echo "Processing: $(basename "$FILE")"
    fi
done

# Example 3: Input validation with continue
echo -e "\n3. Input validation:"
VALID_COUNT=0
while [ $VALID_COUNT -lt 3 ]
do
    read -p "Enter a positive number: " INPUT
    
    # Validate input
    if ! [[ "$INPUT" =~ ^[0-9]+$ ]]; then
        echo "❌ Invalid input. Please enter a number."
        continue
    fi
    
    if [ "$INPUT" -le 0 ]; then
        echo "❌ Number must be positive."
        continue
    fi
    
    echo "✅ Valid number: $INPUT"
    ((VALID_COUNT++))
done
```

### Combined Break and Continue
```shell
#!/bin/bash
# break_continue_combined.sh

echo "=== Combined Break and Continue ==="

# Number guessing game with hints
SECRET=$((RANDOM % 50 + 1))
ATTEMPTS=0
MAX_ATTEMPTS=5

echo "Guess the number between 1-50. You have $MAX_ATTEMPTS attempts."

while [ $ATTEMPTS -lt $MAX_ATTEMPTS ]
do
    read -p "Attempt $((ATTEMPTS+1))/$MAX_ATTEMPTS: Enter your guess: " GUESS
    
    # Input validation
    if ! [[ "$GUESS" =~ ^[0-9]+$ ]]; then
        echo "❌ Please enter a valid number."
        continue
    fi
    
    if [ "$GUESS" -lt 1 ] || [ "$GUESS" -gt 50 ]; then
        echo "❌ Please enter a number between 1-50."
        continue
    fi
    
    ((ATTEMPTS++))
    
    if [ "$GUESS" -eq "$SECRET" ]; then
        echo "🎉 Congratulations! You won in $ATTEMPTS attempts!"
        break
    elif [ "$GUESS" -lt "$SECRET" ]; then
        echo "📈 Too low!"
    else
        echo "📉 Too high!"
    fi
    
    # Give hint after 2 attempts
    if [ $ATTEMPTS -eq 2 ]; then
        if [ $((SECRET % 2)) -eq 0 ]; then
            echo "💡 Hint: The number is even"
        else
            echo "💡 Hint: The number is odd"
        fi
    fi
    
    if [ $ATTEMPTS -eq $MAX_ATTEMPTS ]; then
        echo "😞 Game over! The number was $SECRET"
    fi
done
```

## 8. Advanced Patterns

### Process Monitoring and Management

```shell
#!/bin/bash
# process_management.sh

echo "=== Process Monitoring and Management ==="

# Example 1: Wait for process completion
echo "1. Waiting for process completion:"
some_long_running_command &
PID=$!

while kill -0 $PID 2>/dev/null
do
    echo "Process $PID is still running..."
    sleep 2
done
echo "Process $PID has completed"

# Example 2: Resource monitoring
echo -e "\n2. Memory usage monitoring:"
THRESHOLD=80
while true
do
    MEMORY_USAGE=$(free | awk 'NR==2{printf "%.0f", $3*100/$2}')
    echo "Memory usage: $MEMORY_USAGE%"
    
    if [ $MEMORY_USAGE -gt $THRESHOLD ]; then
        echo "⚠️  High memory usage detected!"
        # Add cleanup logic here
    fi
    
    sleep 5
    
    # Break condition for demo
    if [ $MEMORY_USAGE -gt 85 ]; then
        echo "🚨 Critical memory usage - stopping monitor"
        break
    fi
done

# Example 3: Network connectivity monitor
echo -e "\n3. Network connectivity monitor:"
HOSTS=("google.com" "github.com" "stackoverflow.com")
while true
do
    echo "--- $(date) ---"
    ALL_UP=true
    
    for HOST in "${HOSTS[@]}"; do
        if ping -c 1 "$HOST" >/dev/null 2>&1; then
            echo "✅ $HOST is reachable"
        else
            echo "❌ $HOST is unreachable"
            ALL_UP=false
        fi
    done
    
    if $ALL_UP; then
        echo "All hosts are reachable - stopping monitor"
        break
    fi
    
    sleep 10
done
```
### Database Operations

```shell
#!/bin/bash
# database_operations.sh

echo "=== Database Operations ==="

# Simulate database operations
simulate_db_operation() {
    local operation=$1
    echo "Executing: $operation"
    sleep 1
    # Simulate random success/failure
    return $((RANDOM % 2))
}

# Example: Retry logic with exponential backoff
execute_with_retry() {
    local command="$1"
    local max_attempts=3
    local attempt=1
    local delay=1
    
    while [ $attempt -le $max_attempts ]; do
        echo "Attempt $attempt: $command"
        
        if simulate_db_operation "$command"; then
            echo "✅ Success on attempt $attempt"
            return 0
        else
            echo "❌ Failed on attempt $attempt"
            if [ $attempt -lt $max_attempts ]; then
                echo "Waiting ${delay}s before retry..."
                sleep $delay
                delay=$((delay * 2))  # Exponential backoff
            fi
            ((attempt++))
        fi
    done
    
    echo "💥 All attempts failed"
    return 1
}

# Test the retry logic
echo "1. Database connection:"
execute_with_retry "Connect to database"

echo -e "\n2. Data backup:"
execute_with_retry "Backup user data"

echo -e "\n3. Schema migration:"
execute_with_retry "Migrate database schema"
```

