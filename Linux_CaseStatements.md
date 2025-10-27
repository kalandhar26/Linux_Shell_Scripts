# Case Statements: Comprehensive Guide

## 1. Case Statement Basics
### Why Use Case Statements?
- Cleaner alternative to long if-elif-else chains
- Better readability for multiple conditions
- Efficient pattern matching
- Case-sensitive by default
- Ideal for menu systems and command processors

### When to Use Case Statements?
```shell
# Good for case statements:
# - Command line arguments
# - User menu choices
# - File extensions
# - Status codes
# - Multiple string comparisons

# Better to use if statements:
# - Numerical comparisons
# - Complex boolean logic
# - Range checking
```

## 2. Basic Syntax and Structure

### Basic Case Statement Format
```shell
#!/bin/bash
# basic_syntax.sh

case "$variable" in
    pattern1)
        # commands for pattern1
        ;;
    pattern2)
        # commands for pattern2
        ;;
    pattern3)
        # commands for pattern3
        ;;
    *)
        # default case (optional)
        ;;
esac
```
- Simple Example: Service Management

```shell
#!/bin/bash
# service_manager.sh

case "$1" in
    start)
        echo "Starting service..."
        /usr/sbin/sshd
        ;;
    stop)
        echo "Stopping service..."
        kill $(cat /var/run/sshd.pid 2>/dev/null) 2>/dev/null
        ;;
    restart)
        echo "Restarting service..."
        $0 stop
        sleep 2
        $0 start
        ;;
    status)
        if pgrep sshd > /dev/null; then
            echo "Service is running"
        else
            echo "Service is stopped"
        fi
        ;;
    *)
        echo "Usage: $0 {start|stop|restart|status}"
        exit 1
        ;;
esac
```
o/p:
```text
./service_manager.sh start
./service_manager.sh stop
./service_manager.sh invalid_command
```

## 3. Pattern Matching

### Basic Pattern Types
1. Exact String Matching

```shell
#!/bin/bash
# exact_matching.sh

fruit="$1"

case "$fruit" in
    apple)
        echo "It's an apple - crispy and sweet"
        ;;
    banana)
        echo "It's a banana - soft and curved"
        ;;
    orange)
        echo "It's an orange - juicy and round"
        ;;
    *)
        echo "Unknown fruit: $fruit"
        ;;
esac
```

2. Multiple Patterns with |

```shell
#!/bin/bash
# multiple_patterns.sh

case "$1" in
    start|START|Begin)
        echo "Starting the process..."
        ;;
    stop|STOP|End)
        echo "Stopping the process..."
        ;;
    restart|RESTART|Reboot)
        echo "Restarting the process..."
        ;;
    status|STATUS|Info)
        echo "Showing process status..."
        ;;
    *)
        echo "Usage: $0 {start|stop|restart|status}"
        ;;
esac
```

3. Character Classes and Ranges

```shell
#!/bin/bash
# character_classes.sh

read -p "Enter a single character: " CHAR

case "$CHAR" in
    [a-z])
        echo "Lowercase letter"
        ;;
    [A-Z])
        echo "Uppercase letter"
        ;;
    [0-9])
        echo "Digit"
        ;;
    [\!\@\#\$\%\^\&\*\(\)])
        echo "Special character"
        ;;
    *)
        echo "Other character or multiple characters"
        ;;
esac
```

### Yes/No Pattern Examples

1. Exact Patterns
```shell
#!/bin/bash
# yes_no_exact.sh

read -p "Enter y or n: " ANSWER

case "$ANSWER" in
    [yY]|[yY][eE][sS])
        echo "You answered YES"
        ;;
    [nN]|[nN][oO])
        echo "You answered NO"
        ;;
    *)
        echo "Invalid answer. Please enter y/n or yes/no"
        ;;
esac
```
2. Pattern Matching with *

```shell
#!/bin/bash
# yes_no_pattern.sh

read -p "Enter your answer: " ANSWER

case "$ANSWER" in
    [yY]*)
        echo "You answered affirmatively"
        ;;
    [nN]*)
        echo "You answered negatively"
        ;;
    *)
        echo "Please answer with yes or no"
        ;;
esac
```
- examples

```text
# These will match [yY]*:
# "y", "Y", "yes", "YES", "yep", "yeah", "yup"

# These will match [nN]*:
# "n", "N", "no", "NO", "nope", "nah"
```

## 4. Advanced Pattern Techniques

### File Extension Handling

```shell
#!/bin/bash
# file_processor.sh

process_file() {
    local file="$1"
    local extension="${file##*.}"  # Extract extension
    
    case "$extension" in
        txt|md)
            echo "Processing text file: $file"
            # cat "$file" | less
            ;;
        jpg|jpeg|png|gif)
            echo "Processing image file: $file"
            # identify "$file"
            ;;
        pdf)
            echo "Processing PDF file: $file"
            # pdftotext "$file"
            ;;
        zip|tar|gz)
            echo "Processing archive: $file"
            # tar -xf "$file"
            ;;
        sh)
            echo "Processing shell script: $file"
            # bash -n "$file"  # Syntax check
            ;;
        *)
            echo "Unknown file type: .$extension"
            ;;
    esac
}

# Test the function
for file in "document.txt" "image.jpg" "archive.zip" "script.sh" "unknown.xyz"; do
    process_file "$file"
    echo "---"
done
```

### Network Service Ports

```shell
#!/bin/bash
# service_ports.sh

get_service_port() {
    local service="$1"
    
    case "$service" in
        http|www)
            echo "Port 80"
            ;;
        https)
            echo "Port 443"
            ;;
        ssh)
            echo "Port 22"
            ;;
        ftp)
            echo "Port 21"
            ;;
        smtp)
            echo "Port 25"
            ;;
        dns)
            echo "Port 53"
            ;;
        mysql)
            echo "Port 3306"
            ;;
        postgresql|psql)
            echo "Port 5432"
            ;;
        redis)
            echo "Port 6379"
            ;;
        mongodb|mongo)
            echo "Port 27017"
            ;;
        *)
            echo "Unknown service: $service"
            ;;
    esac
}

# Test the function
services=("http" "ssh" "mysql" "redis" "unknown")

for service in "${services[@]}"; do
    port=$(get_service_port "$service")
    echo "$service: $port"
done
```

### System Information Classifier

```shell
#!/bin/bash
# system_classifier.sh

classify_system() {
    local os_type="$1"
    local arch="$2"
    
    case "$os_type-$arch" in
        linux-x86_64)
            echo "Linux 64-bit system"
            echo "Recommended package: linux-x64.tar.gz"
            ;;
        linux-i386|linux-i686)
            echo "Linux 32-bit system"
            echo "Recommended package: linux-x86.tar.gz"
            ;;
        darwin-x86_64)
            echo "macOS Intel system"
            echo "Recommended package: macos-x64.pkg"
            ;;
        darwin-arm64)
            echo "macOS Apple Silicon system"
            echo "Recommended package: macos-arm64.pkg"
            ;;
        windows-*)
            echo "Windows system"
            case "$arch" in
                x86_64)
                    echo "Recommended package: windows-x64.msi"
                    ;;
                i386|i686)
                    echo "Recommended package: windows-x86.msi"
                    ;;
                *)
                    echo "Unknown Windows architecture"
                    ;;
            esac
            ;;
        *)
            echo "Unsupported system: $os_type-$arch"
            ;;
    esac
}

# Test different systems
classify_system "linux" "x86_64"
echo "---"
classify_system "darwin" "arm64"
echo "---"
classify_system "windows" "i386"
echo "---"
classify_system "bsd" "x86_64"
```

## 5. Real-world Examples

### Complete Application Manager

```shell
#!/bin/bash
# app_manager.sh

SCRIPT_NAME=$(basename "$0")
APP_NAME="MyApplication"
CONFIG_FILE="/etc/$APP_NAME.conf"
LOG_FILE="/var/log/$APP_NAME.log"

show_usage() {
    cat << EOF
Usage: $SCRIPT_NAME {start|stop|restart|status|config|logs|version}

Commands:
    start     - Start the application
    stop      - Stop the application
    restart   - Restart the application
    status    - Show application status
    config    - Edit configuration file
    logs      - View application logs
    version   - Show version information
    install   - Install the application
    uninstall - Remove the application

Examples:
    $SCRIPT_NAME start
    $SCRIPT_NAME status
    $SCRIPT_NAME config
EOF
}

check_root() {
    if [[ $EUID -eq 0 ]]; then
        return 0
    else
        echo "Error: This command requires root privileges" >&2
        return 1
    fi
}

case "$1" in
    start|run)
        echo "Starting $APP_NAME..."
        # Actual startup commands would go here
        # systemctl start $APP_NAME
        # or
        # nohup /usr/bin/$APP_NAME > $LOG_FILE 2>&1 &
        echo "$APP_NAME started successfully"
        ;;
        
    stop|halt)
        echo "Stopping $APP_NAME..."
        # systemctl stop $APP_NAME
        # or
        # pkill -f $APP_NAME
        echo "$APP_NAME stopped successfully"
        ;;
        
    restart|reload)
        echo "Restarting $APP_NAME..."
        $0 stop
        sleep 2
        $0 start
        ;;
        
    status|info)
        echo "Checking $APP_NAME status..."
        # systemctl is-active $APP_NAME
        # or
        if pgrep -f "$APP_NAME" > /dev/null; then
            echo "✓ $APP_NAME is running"
        else
            echo "✗ $APP_NAME is not running"
        fi
        ;;
        
    config|configure)
        echo "Editing configuration..."
        if [[ -f "$CONFIG_FILE" ]]; then
            ${EDITOR:-vi} "$CONFIG_FILE"
        else
            echo "Configuration file not found: $CONFIG_FILE"
            echo "Creating default configuration..."
            # create_default_config
        fi
        ;;
        
    logs|log)
        echo "Showing application logs:"
        if [[ -f "$LOG_FILE" ]]; then
            tail -f "$LOG_FILE"
        else
            echo "Log file not found: $LOG_FILE"
        fi
        ;;
        
    version|--version|-v)
        echo "$APP_NAME version 1.0.0"
        echo "Built on $(uname -s) $(uname -m)"
        ;;
        
    install|setup)
        if check_root; then
            echo "Installing $APP_NAME..."
            # Installation commands here
            # cp files to appropriate locations
            # create systemd service
            # set up users and permissions
            echo "Installation completed successfully"
        fi
        ;;
        
    uninstall|remove)
        if check_root; then
            echo "Uninstalling $APP_NAME..."
            read -p "Are you sure? This will remove all application files. (y/n): " -n 1 -r
            echo
            if [[ $REPLY =~ ^[Yy]$ ]]; then
                # Uninstallation commands here
                # rm -rf application files
                # remove systemd service
                echo "Uninstallation completed"
            else
                echo "Uninstallation cancelled"
            fi
        fi
        ;;
        
    help|--help|-h)
        show_usage
        ;;
        
    *)
        echo "Error: Unknown command '$1'" >&2
        echo
        show_usage
        exit 1
        ;;
esac
```

### User Role-Based Access Control

```shell
#!/bin/bash
# role_based_access.sh

check_permission() {
    local user_role="$1"
    local action="$2"
    local resource="$3"
    
    case "$user_role-$action-$resource" in
        # Admin can do everything
        admin-*-*)
            echo "✓ Permission granted: Admin has full access"
            return 0
            ;;
            
        # User permissions
        user-read-*)
            echo "✓ Permission granted: Users can read all resources"
            return 0
            ;;
            
        user-write-profile)
            echo "✓ Permission granted: Users can write their own profile"
            return 0
            ;;
            
        user-write-settings)
            echo "✓ Permission granted: Users can modify settings"
            return 0
            ;;
            
        # Guest permissions
        guest-read-public)
            echo "✓ Permission granted: Guests can read public resources"
            return 0
            ;;
            
        guest-read-*)
            echo "✗ Permission denied: Guests can only read public resources"
            return 1
            ;;
            
        guest-*-*)
            echo "✗ Permission denied: Guests have limited access"
            return 1
            ;;
            
        # Default deny
        *)
            echo "✗ Permission denied: No matching rule found"
            return 1
            ;;
    esac
}

# Test different permission scenarios
echo "Testing user permissions:"
check_permission "user" "read" "documents"
check_permission "user" "write" "profile"
check_permission "user" "write" "system"

echo -e "\nTesting guest permissions:"
check_permission "guest" "read" "public"
check_permission "guest" "read" "private"
check_permission "guest" "write" "profile"

echo -e "\nTesting admin permissions:"
check_permission "admin" "delete" "everything"
check_permission "admin" "write" "system"
```

### Interactive Menu System

```shell
#!/bin/bash
# interactive_menu.sh

show_menu() {
    clear
    cat << EOF
=== Application Menu ===

1. System Information
2. Disk Usage
3. Memory Usage
4. Network Status
5. User Management
6. Service Control
7. Backup Operations
8. Exit

Please enter your choice [1-8]:
EOF
}

handle_choice() {
    case "$1" in
        1|info|information)
            echo "=== System Information ==="
            uname -a
            echo
            lsb_release -a 2>/dev/null || cat /etc/os-release
            ;;
            
        2|disk|usage)
            echo "=== Disk Usage ==="
            df -h
            ;;
            
        3|memory|ram)
            echo "=== Memory Usage ==="
            free -h
            ;;
            
        4|network|net)
            echo "=== Network Status ==="
            ip addr show
            echo
            ping -c 2 8.8.8.8 | grep -E "(packets|time)"
            ;;
            
        5|user|users)
            echo "=== User Management ==="
            echo "Logged in users:"
            who
            echo
            echo "User accounts:"
            cut -d: -f1 /etc/passwd | head -10
            ;;
            
        6|service|services)
            echo "=== Service Control ==="
            echo "Running services:"
            systemctl list-units --type=service --state=running | head -10
            ;;
            
        7|backup)
            echo "=== Backup Operations ==="
            echo "Backup functionality would be implemented here"
            # tar -czf backup-$(date +%Y%m%d).tar.gz /important/data
            ;;
            
        8|exit|quit|q)
            echo "Goodbye!"
            exit 0
            ;;
            
        *)
            echo "Invalid choice: $1"
            echo "Please enter a number between 1-8"
            ;;
    esac
}

main() {
    while true; do
        show_menu
        read -r choice
        echo
        handle_choice "$choice"
        echo
        read -p "Press Enter to continue..."
    done
}

# Start the menu system
main
```

## 6. Case vs If Statements

### Using If Statements

```shell
#!/bin/bash
# if_vs_case_if.sh

process_command_if() {
    local cmd="$1"
    
    if [[ "$cmd" == "start" ]] || [[ "$cmd" == "START" ]]; then
        echo "Starting..."
    elif [[ "$cmd" == "stop" ]] || [[ "$cmd" == "STOP" ]]; then
        echo "Stopping..."
    elif [[ "$cmd" == "restart" ]] || [[ "$cmd" == "RESTART" ]]; then
        echo "Restarting..."
    elif [[ "$cmd" == "status" ]] || [[ "$cmd" == "STATUS" ]]; then
        echo "Showing status..."
    else
        echo "Unknown command"
    fi
}
```

### Using Case Statements (Cleaner)

```shell
#!/bin/bash
# if_vs_case_case.sh

process_command_case() {
    local cmd="$1"
    
    case "$cmd" in
        start|START)
            echo "Starting..."
            ;;
        stop|STOP)
            echo "Stopping..."
            ;;
        restart|RESTART)
            echo "Restarting..."
            ;;
        status|STATUS)
            echo "Showing status..."
            ;;
        *)
            echo "Unknown command"
            ;;
    esac
}
```

### Performance Comparison

```shell
#!/bin/bash
# performance_comparison.sh

test_if_statements() {
    local value="$1"
    
    if [[ "$value" == "apple" ]]; then
        echo "Fruit: apple"
    elif [[ "$value" == "banana" ]]; then
        echo "Fruit: banana"
    elif [[ "$value" == "cherry" ]]; then
        echo "Fruit: cherry"
    elif [[ "$value" == "date" ]]; then
        echo "Fruit: date"
    elif [[ "$value" == "elderberry" ]]; then
        echo "Fruit: elderberry"
    else
        echo "Unknown fruit"
    fi
}

test_case_statements() {
    local value="$1"
    
    case "$value" in
        apple)      echo "Fruit: apple" ;;
        banana)     echo "Fruit: banana" ;;
        cherry)     echo "Fruit: cherry" ;;
        date)       echo "Fruit: date" ;;
        elderberry) echo "Fruit: elderberry" ;;
        *)          echo "Unknown fruit" ;;
    esac
}

# Benchmark both approaches
echo "Benchmarking if vs case statements:"
echo

time for i in {1..1000}; do
    test_if_statements "cherry" > /dev/null
done

echo "If statements:"
time for i in {1..1000}; do
    test_if_statements "cherry" > /dev/null
done

echo "Case statements:"
time for i in {1..1000}; do
    test_case_statements "cherry" > /dev/null
done
```

## 7. Best Practices

### Error Handling in Case Statements
```shell
#!/bin/bash
# error_handling_case.sh

handle_error() {
    local error_code="$1"
    
    case "$error_code" in
        0)
            echo "Success: Operation completed"
            ;;
        1)
            echo "Error: General error" >&2
            ;;
        2)
            echo "Error: Invalid arguments" >&2
            ;;
        3)
            echo "Error: File not found" >&2
            ;;
        4)
            echo "Error: Permission denied" >&2
            ;;
        5)
            echo "Error: Network unavailable" >&2
            ;;
        126)
            echo "Error: Command not executable" >&2
            ;;
        127)
            echo "Error: Command not found" >&2
            ;;
        130)
            echo "Info: Script interrupted by user"
            ;;
        *)
            echo "Error: Unknown error code $error_code" >&2
            ;;
    esac
    
    return "$error_code"
}

# Test error handling
handle_error 0
handle_error 2
handle_error 127
handle_error 999
```

### Configuration File Parser

```shell
#!/bin/bash
# config_parser.sh

parse_config_line() {
    local line="$1"
    
    # Remove comments and trim whitespace
    line=$(echo "$line" | sed 's/#.*//' | sed 's/^[[:space:]]*//;s/[[:space:]]*$//')
    
    # Skip empty lines
    [[ -z "$line" ]] && return
    
    case "$line" in
        \[*\])
            # Section header
            section="${line:1:-1}"
            echo "Section: $section"
            ;;
        *=*)
            # Key=value pair
            key="${line%%=*}"
            value="${line#*=}"
            # Trim whitespace from key and value
            key=$(echo "$key" | sed 's/^[[:space:]]*//;s/[[:space:]]*$//')
            value=$(echo "$value" | sed 's/^[[:space:]]*//;s/[[:space:]]*$//')
            
            case "$key" in
                *password*|*secret*|*key*)
                    echo "Config: $key=***HIDDEN***"
                    ;;
                *url*)
                    echo "Config: $key=$value"
                    case "$value" in
                        http://*)
                            echo "  Warning: Using HTTP instead of HTTPS"
                            ;;
                        https://*)
                            echo "  Secure URL detected"
                            ;;
                        *)
                            echo "  Invalid URL format"
                            ;;
                    esac
                    ;;
                *port*)
                    echo "Config: $key=$value"
                    case "$value" in
                        [0-9]*)
                            if [[ "$value" -lt 1024 ]]; then
                                echo "  System port (requires privileges)"
                            elif [[ "$value" -gt 65535 ]]; then
                                echo "  Error: Invalid port number"
                            else
                                echo "  User port"
                            fi
                            ;;
                        *)
                            echo "  Error: Port must be a number"
                            ;;
                    esac
                    ;;
                *)
                    echo "Config: $key=$value"
                    ;;
            esac
            ;;
        *)
            echo "Unknown config format: $line"
            ;;
    esac
}

# Sample config file
CONFIG_DATA="
# Sample configuration file
[database]
host = localhost
port = 5432
username = admin
password = secret123
database = myapp

[web]
url = http://example.com
port = 8080

[logging]
level = debug
file = /var/log/app.log
"

# Parse the config
echo "Parsing configuration:"
echo "======================"
while IFS= read -r line; do
    parse_config_line "$line"
done <<< "$CONFIG_DATA"
```
### Advanced Pattern Techniques

```shell
#!/bin/bash
# advanced_patterns.sh

validate_input() {
    local input="$1"
    local type="$2"
    
    case "$type" in
        email)
            case "$input" in
                *@*.*)
                    echo "✓ Valid email format"
                    ;;
                *)
                    echo "✗ Invalid email format"
                    ;;
            esac
            ;;
        
        phone)
            case "$input" in
                +[0-9]*|\(*\)*|**-*)
                    echo "✓ Valid phone format"
                    ;;
                [0-9][0-9][0-9]-[0-9][0-9][0-9]-[0-9][0-9][0-9][0-9])
                    echo "✓ Valid US phone format"
                    ;;
                *)
                    echo "✗ Invalid phone format"
                    ;;
            esac
            ;;
        
        ip)
            case "$input" in
                [0-9]*.[0-9]*.[0-9]*.[0-9]*)
                    echo "✓ Valid IP address format"
                    ;;
                *:*)
                    echo "✓ Valid IPv6 address format"
                    ;;
                *)
                    echo "✗ Invalid IP address format"
                    ;;
            esac
            ;;
        
        filename)
            case "$input" in
                *[\/\\\:\*\?\"\<\>\|]*)
                    echo "✗ Invalid filename: contains illegal characters"
                    ;;
                *" "*)
                    echo "⚠ Warning: Filename contains spaces"
                    ;;
                .*)
                    echo "⚠ Note: Hidden file"
                    ;;
                *)
                    echo "✓ Valid filename"
                    ;;
            esac
            ;;
        
        *)
            echo "Unknown validation type: $type"
            ;;
    esac
}

# Test validation
echo "Email validation:"
validate_input "user@example.com" "email"
validate_input "invalid-email" "email"

echo -e "\nPhone validation:"
validate_input "+1-555-123-4567" "phone"
validate_input "555-123-4567" "phone"
validate_input "invalid" "phone"

echo -e "\nFilename validation:"
validate_input "normal_file.txt" "filename"
validate_input "file with spaces.doc" "filename"
validate_input "invalid/file\name" "filename"
```

## When to Choose Case Over If
- Multiple string equality checks
- Command-line argument parsing
- Menu systems
- File type handling
- Status code processing
- Any scenario with 3+ related string conditions