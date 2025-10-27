# Logging in Shell Scripts: Comprehensive Guide

## 1. Why Logging is Important
- The 5 W's of Logging
- Who: Which user/process executed the action
- What: What action was performed
- When: Timestamp of when it occurred
- Where: Which system/component was involved
- Why: Context or reason for the action

### Why Scripts Need Logging

```shell
#!/bin/bash
# no_logging_example.sh

# ❌ Problem: No logging - what happened?
echo "Starting backup..."
cp -r /data /backup/
echo "Backup completed"

# Issues:
# - Output scrolls off screen
# - No timestamp
# - No persistence
# - Hard to debug when run via cron
```

### Benefits of Proper Logging

```shell
#!/bin/bash
# with_logging_example.sh

# ✅ Solution: With logging
echo "$(date): Starting backup process..."
cp -r /data /backup/ && echo "$(date): Backup successful" || echo "$(date): Backup failed"
echo "$(date): Backup process completed"

# Benefits:
# - Persistent record
# - Timestamps for correlation
# - Debugging information
# - Audit trail
```

## 2. Syslog Standard

### Syslog Facilities

```shell
#!/bin/bash
# syslog_facilities.sh

echo "=== Syslog Facilities ==="

# Kernel messages
FACILITY_KERN="kern"

# User-level messages
FACILITY_USER="user"

# Mail system
FACILITY_MAIL="mail"

# System daemons
FACILITY_DAEMON="daemon"

# Security/authorization messages
FACILITY_AUTH="auth"

# Line printer subsystem
FACILITY_LPR="lpr"

# Network news subsystem
FACILITY_NEWS="news"

# UUCP subsystem
FACILITY_UUCP="uucp"

# Clock daemon
FACILITY_CRON="cron"

# Security/authorization messages
FACILITY_AUTHPRIV="authpriv"

# FTP daemon
FACILITY_FTP="ftp"

# Local use 0-7
FACILITY_LOCAL0="local0"
FACILITY_LOCAL1="local1"
FACILITY_LOCAL2="local2"
FACILITY_LOCAL3="local3"
FACILITY_LOCAL4="local4"
FACILITY_LOCAL5="local5"
FACILITY_LOCAL6="local6"
FACILITY_LOCAL7="local7"

echo "Available facilities: kern, user, mail, daemon, auth, local0-local7"
```

### Syslog Severity Levels

```shell
#!/bin/bash
# syslog_severities.sh

echo "=== Syslog Severity Levels ==="

# Emergency: system is unusable
SEVERITY_EMERG="emerg"

# Alert: action must be taken immediately
SEVERITY_ALERT="alert"

# Critical: critical conditions
SEVERITY_CRIT="crit"

# Error: error conditions
SEVERITY_ERR="err"

# Warning: warning conditions
SEVERITY_WARNING="warning"

# Notice: normal but significant condition
SEVERITY_NOTICE="notice"

# Informational: informational messages
SEVERITY_INFO="info"

# Debug: debug-level messages
SEVERITY_DEBUG="debug"

echo "Severity levels (high to low): emerg, alert, crit, err, warning, notice, info, debug"
```

### Common Log File Locations

```shell
#!/bin/bash
# log_locations.sh

echo "=== Common System Log Locations ==="

# System logs
echo "1. General system messages:"
echo "   - /var/log/messages"
echo "   - /var/log/syslog"

# Authentication logs
echo -e "\n2. Authentication logs:"
echo "   - /var/log/auth.log"
echo "   - /var/log/secure"

# Application-specific logs
echo -e "\n3. Application logs:"
echo "   - /var/log/apache2/ (Apache)"
echo "   - /var/log/nginx/ (Nginx)"
echo "   - /var/log/mysql/ (MySQL)"
echo "   - /var/log/mail.log (Mail)"

# Kernel logs
echo -e "\n4. Kernel logs:"
echo "   - /var/log/kern.log"

# Boot logs
echo -e "\n5. Boot logs:"
echo "   - /var/log/boot.log"

# Check which logs exist on this system
echo -e "\n6. Available log files on this system:"
for logfile in /var/log/messages /var/log/syslog /var/log/auth.log /var/log/secure; do
    if [ -f "$logfile" ]; then
        echo "   ✓ $logfile"
    fi
done
```

## 3. Using the logger Command

### Basic logger Usage

```shell
#!/bin/bash
# basic_logger.sh

echo "=== Basic logger Examples ==="

# Default: user.notice
logger "This is a default log message"

# Specify facility and severity
logger -p local0.info "This is an info message from local0"

# Tag the message with script name
logger -t myscript -p local0.info "Script started successfully"

# Include PID (process ID)
logger -i -t myscript "Message with PID"

# Display message on screen AND log it
logger -s -t myscript "This message appears on screen and in logs"

# Multiple options combined
logger -i -s -t deployment_script -p local0.warning "Deployment warning message"
```

### Practical logger Examples

```shell
#!/bin/bash
# practical_logger.sh

SCRIPT_NAME=$(basename "$0")
SCRIPT_PID=$$

echo "=== Practical logger Usage ==="

# Function to log different message types
log_message() {
    local level=$1
    local message=$2
    
    case $level in
        "INFO")
            logger -t "$SCRIPT_NAME" -p local0.info "$message"
            ;;
        "WARNING")
            logger -t "$SCRIPT_NAME" -p local0.warning "$message"
            ;;
        "ERROR")
            logger -t "$SCRIPT_NAME" -p local0.err "$message"
            ;;
        "DEBUG")
            logger -t "$SCRIPT_NAME" -p local0.debug "$message"
            ;;
        *)
            logger -t "$SCRIPT_NAME" "$message"
            ;;
    esac
}

# Test logging function
log_message "INFO" "Script execution started (PID: $SCRIPT_PID)"
log_message "INFO" "Processing user data"
log_message "WARNING" "Configuration file not found, using defaults"
log_message "ERROR" "Failed to connect to database"
log_message "DEBUG" "Variable values: USER=$USER, HOME=$HOME"
log_message "INFO" "Script execution completed"

echo "Check logs with: tail -f /var/log/syslog | grep $SCRIPT_NAME"
```

### System Administration Script with logger

```shell
#!/bin/bash
# system_admin_logger.sh

SCRIPT_NAME="system_maintenance"
HOSTNAME=$(hostname)
TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')

# Log function for system administration
sysadmin_log() {
    local severity=$1
    local action=$2
    local status=$3
    local details=$4
    
    logger -t "$SCRIPT_NAME" -p "local0.$severity" \
        "action='$action' status='$status' host='$HOSTNAME' details='$details'"
}

echo "=== System Maintenance Script ==="

# Disk cleanup
sysadmin_log "info" "disk_cleanup" "started" "Removing temporary files"
find /tmp -type f -mtime +7 -delete 2>/dev/null
if [ $? -eq 0 ]; then
    sysadmin_log "info" "disk_cleanup" "completed" "Old temp files removed"
else
    sysadmin_log "warning" "disk_cleanup" "failed" "Some files could not be removed"
fi

# Backup important files
sysadmin_log "info" "backup" "started" "Backing up /etc directory"
tar -czf /backup/etc-backup-$(date +%Y%m%d).tar.gz /etc 2>/dev/null
if [ $? -eq 0 ]; then
    sysadmin_log "info" "backup" "completed" "/etc backed up successfully"
else
    sysadmin_log "error" "backup" "failed" "Could not create backup archive"
fi

# Service status check
sysadmin_log "info" "service_check" "started" "Checking critical services"
for service in ssh nginx mysql; do
    if systemctl is-active --quiet "$service"; then
        sysadmin_log "info" "service_status" "running" "Service $service is active"
    else
        sysadmin_log "error" "service_status" "stopped" "Service $service is not running"
    fi
done

sysadmin_log "info" "maintenance" "completed" "All maintenance tasks finished"

echo "Maintenance completed. Check system logs for details."
```

## 4. Custom Logging Functions

### Basic Custom Logging Function

```shell
#!/bin/bash
# basic_custom_logging.sh

SCRIPT_NAME="custom_logger"
VERBOSE=true

# Basic logging function
logit() {
    local LOG_LEVEL=$1
    shift
    local MSG=$@
    local TIMESTAMP=$(date +"%Y-%m-%d %T")
    
    if [ "$LOG_LEVEL" = 'ERROR' ] || [ "$VERBOSE" = 'true' ]; then
        echo "${TIMESTAMP} ${HOSTNAME} ${SCRIPT_NAME} [${$}]: ${LOG_LEVEL} ${MSG}"
    fi
}

echo "=== Testing Basic Custom Logging ==="

logit "INFO" "Script initialization started"
logit "DEBUG" "Current user: $(whoami)"
logit "WARNING" "Using default configuration"
logit "ERROR" "Failed to load module"
logit "INFO" "Script execution completed"
```

### Enhanced Logging Function

```shell
#!/bin/bash
# enhanced_logging.sh

SCRIPT_NAME="enhanced_logger"
SCRIPT_PID=$$
HOSTNAME=$(hostname)
LOG_LEVEL="INFO"  # Default log level: INFO, ERROR, DEBUG, WARNING
LOG_FILE="/var/log/custom_app.log"

# Define log levels numerically for comparison
declare -A LOG_LEVELS=(
    ["DEBUG"]=0
    ["INFO"]=1
    ["WARNING"]=2
    ["ERROR"]=3
)

# Enhanced logging function
enhanced_log() {
    local LEVEL=$1
    shift
    local MESSAGE="$@"
    local TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')
    local LOG_ENTRY="${TIMESTAMP} [${LEVEL}] ${HOSTNAME} ${SCRIPT_NAME}[${SCRIPT_PID}]: ${MESSAGE}"
    
    # Check if we should log this level
    if [ ${LOG_LEVELS[$LEVEL]} -ge ${LOG_LEVELS[$LOG_LEVEL]} ]; then
        # Print to stdout
        echo "$LOG_ENTRY"
        
        # Write to log file
        if [ -w "$(dirname "$LOG_FILE")" ]; then
            echo "$LOG_ENTRY" >> "$LOG_FILE"
        fi
        
        # Also send to syslog
        logger -t "$SCRIPT_NAME" -p "local0.${LEVEL,,}" "$MESSAGE"
    fi
}

# Test the enhanced logging
echo "=== Testing Enhanced Logging ==="

# Test different log levels
enhanced_log "DEBUG" "This is a debug message - usually hidden"
enhanced_log "INFO" "Application started successfully"
enhanced_log "WARNING" "Disk space is running low"
enhanced_log "ERROR" "Database connection failed"

# Change log level to see debug messages
echo -e "\n=== Setting log level to DEBUG ==="
LOG_LEVEL="DEBUG"
enhanced_log "DEBUG" "Now debug messages are visible"
enhanced_log "INFO" "Process completed"

echo -e "\nLog file: $LOG_FILE"
```

### Production-Ready Logging Function

```shell
#!/bin/bash
# production_logging.sh

# Configuration
readonly SCRIPT_NAME="production_app"
readonly SCRIPT_PID=$$
readonly HOSTNAME=$(hostname -f)
readonly LOG_DIR="/var/log/${SCRIPT_NAME}"
readonly LOG_FILE="${LOG_DIR}/application.log"
readonly MAX_LOG_SIZE=10485760  # 10MB in bytes
readonly BACKUP_COUNT=5

# Log levels
readonly -A LOG_LEVELS=(
    ["DEBUG"]=0
    ["INFO"]=1
    ["NOTICE"]=2
    ["WARNING"]=3
    ["ERROR"]=4
    ["CRITICAL"]=5
)

# Current log level (can be changed at runtime)
CURRENT_LOG_LEVEL="INFO"

# Initialize logging system
init_logging() {
    # Create log directory if it doesn't exist
    if [ ! -d "$LOG_DIR" ]; then
        mkdir -p "$LOG_DIR" || {
            echo "ERROR: Cannot create log directory $LOG_DIR" >&2
            return 1
        }
        chmod 755 "$LOG_DIR"
    fi
    
    # Create log file if it doesn't exist
    if [ ! -f "$LOG_FILE" ]; then
        touch "$LOG_FILE" || {
            echo "ERROR: Cannot create log file $LOG_FILE" >&2
            return 1
        }
        chmod 644 "$LOG_FILE"
    fi
    
    log_message "INFO" "Logging system initialized" "logging_init"
}

# Rotate log file if needed
rotate_logs() {
    if [ -f "$LOG_FILE" ] && [ $(stat -f%z "$LOG_FILE" 2>/dev/null || stat -c%s "$LOG_FILE") -gt $MAX_LOG_SIZE ]; then
        for i in $(seq $((BACKUP_COUNT-1)) -1 1); do
            [ -f "${LOG_FILE}.$i" ] && mv "${LOG_FILE}.$i" "${LOG_FILE}.$((i+1))"
        done
        mv "$LOG_FILE" "${LOG_FILE}.1"
        touch "$LOG_FILE"
        chmod 644 "$LOG_FILE"
        log_message "INFO" "Log file rotated" "log_rotation"
    fi
}

# Main logging function
log_message() {
    local LEVEL="$1"
    local MESSAGE="$2"
    local COMPONENT="${3:-main}"
    local TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S.%3N')
    local LOG_ENTRY
    
    # Validate log level
    if [ -z "${LOG_LEVELS[$LEVEL]}" ]; then
        echo "ERROR: Invalid log level '$LEVEL'" >&2
        return 1
    fi
    
    # Check if we should log this message based on current log level
    if [ ${LOG_LEVELS[$LEVEL]} -ge ${LOG_LEVELS[$CURRENT_LOG_LEVEL]} ]; then
        LOG_ENTRY="${TIMESTAMP} [${LEVEL}] ${HOSTNAME} ${SCRIPT_NAME}[${SCRIPT_PID}] ${COMPONENT}: ${MESSAGE}"
        
        # Rotate logs if necessary
        rotate_logs
        
        # Write to log file
        echo "$LOG_ENTRY" >> "$LOG_FILE"
        
        # Also log to syslog for important messages
        if [ ${LOG_LEVELS[$LEVEL]} -ge ${LOG_LEVELS["NOTICE"]} ]; then
            logger -t "${SCRIPT_NAME}.${COMPONENT}" -p "local0.${LEVEL,,}" "$MESSAGE"
        fi
        
        # Print to stderr for ERROR and CRITICAL messages
        if [ ${LOG_LEVELS[$LEVEL]} -ge ${LOG_LEVELS["ERROR"]} ]; then
            echo "$LOG_ENTRY" >&2
        fi
    fi
}

# Set log level
set_log_level() {
    local NEW_LEVEL="$1"
    if [ -n "${LOG_LEVELS[$NEW_LEVEL]}" ]; then
        CURRENT_LOG_LEVEL="$NEW_LEVEL"
        log_message "INFO" "Log level changed to $NEW_LEVEL" "logging"
        return 0
    else
        echo "ERROR: Invalid log level '$NEW_LEVEL'" >&2
        return 1
    fi
}

# Test the production logging system
main() {
    init_logging || exit 1
    
    echo "=== Testing Production Logging System ==="
    
    # Test different log levels
    log_message "DEBUG" "Detailed debugging information" "database"
    log_message "INFO" "User login successful" "authentication"
    log_message "NOTICE" "System maintenance scheduled" "scheduler"
    log_message "WARNING" "High memory usage detected" "monitoring"
    log_message "ERROR" "Failed to process request" "api"
    log_message "CRITICAL" "Database connection lost" "database"
    
    # Change log level
    set_log_level "DEBUG"
    log_message "DEBUG" "This debug message is now visible" "testing"
    
    # Simulate different components
    log_message "INFO" "Payment processed successfully" "payment"
    log_message "INFO" "Email sent to user" "notification"
    log_message "INFO" "Cache updated" "cache"
    
    echo -e "\nLog entries written to: $LOG_FILE"
    echo "Last few lines:"
    tail -5 "$LOG_FILE"
}

# Run the main function
main "$@"
```

## 5. Advanced Logging Techniques

### Structured JSON Logging

```shell
#!/bin/bash
# json_logging.sh

SCRIPT_NAME="json_logger"
HOSTNAME=$(hostname -f)

# JSON logging function
json_log() {
    local level="$1"
    local message="$2"
    local component="$3"
    local additional_fields="$4"
    
    local timestamp=$(date -u +"%Y-%m-%dT%H:%M:%S.%3NZ")
    local base_log="{\"timestamp\":\"$timestamp\",\"level\":\"$level\",\"host\":\"$HOSTNAME\",\"script\":\"$SCRIPT_NAME\",\"pid\":$$,\"component\":\"$component\",\"message\":\"$message\""
    
    if [ -n "$additional_fields" ]; then
        echo "${base_log},${additional_fields}}"
    else
        echo "${base_log}}"
    fi
}

# Test JSON logging
echo "=== Testing JSON Logging ==="

# Basic log
json_log "INFO" "Application started" "init"

# Log with additional fields
json_log "ERROR" "Database connection failed" "database" "\"database\":\"postgresql\",\"operation\":\"connect\",\"user\":\"app_user\""

# Log with multiple additional fields
json_log "WARNING" "High resource usage" "monitoring" "\"cpu_percent\":85,\"memory_mb\":2048,\"disk_percent\":92"

# Usage in a function
process_user() {
    local user_id="$1"
    local action="$2"
    
    json_log "INFO" "Processing user action" "user_service" "\"user_id\":\"$user_id\",\"action\":\"$action\",\"result\":\"success\""
}

process_user "12345" "login"
process_user "67890" "purchase"
```

### Conditional Logging with Verbose Mode

```shell
#!/bin/bash
# conditional_logging.sh

SCRIPT_NAME="conditional_logger"
VERBOSE=${VERBOSE:-false}
DEBUG=${DEBUG:-false}

# Conditional logging function
conditional_log() {
    local level="$1"
    local message="$2"
    
    case $level in
        "ERROR")
            echo "[ERROR] $message" >&2
            logger -t "$SCRIPT_NAME" -p local0.err "$message"
            ;;
        "WARNING")
            echo "[WARNING] $message" >&2
            logger -t "$SCRIPT_NAME" -p local0.warning "$message"
            ;;
        "INFO")
            if [ "$VERBOSE" = "true" ] || [ "$DEBUG" = "true" ]; then
                echo "[INFO] $message"
            fi
            logger -t "$SCRIPT_NAME" -p local0.info "$message"
            ;;
        "DEBUG")
            if [ "$DEBUG" = "true" ]; then
                echo "[DEBUG] $message"
            fi
            logger -t "$SCRIPT_NAME" -p local0.debug "$message"
            ;;
    esac
}

# Test conditional logging
echo "=== Testing Conditional Logging (Normal Mode) ==="
conditional_log "INFO" "This info message won't show in normal mode"
conditional_log "ERROR" "This error message always shows"
conditional_log "DEBUG" "This debug message won't show"

echo -e "\n=== Testing Conditional Logging (Verbose Mode) ==="
VERBOSE=true
conditional_log "INFO" "This info message shows in verbose mode"
conditional_log "DEBUG" "This debug message still won't show"

echo -e "\n=== Testing Conditional Logging (Debug Mode) ==="
DEBUG=true
conditional_log "DEBUG" "This debug message shows in debug mode"
conditional_log "INFO" "This info message also shows"
```

### Logging with Different Outputs

```shell
#!/bin/bash
# multi_output_logging.sh

SCRIPT_NAME="multi_output_logger"
LOG_FILE="/tmp/multi_output.log"
ENABLE_FILE_LOG=true
ENABLE_SYSLOG=true
ENABLE_CONSOLE=true

# Multi-output logging function
multi_log() {
    local level="$1"
    local message="$2"
    local timestamp=$(date '+%Y-%m-%d %H:%M:%S')
    local log_entry="[$timestamp] [$level] $message"
    
    # Console output
    if [ "$ENABLE_CONSOLE" = "true" ]; then
        case $level in
            "ERROR"|"WARNING")
                echo "$log_entry" >&2
                ;;
            *)
                echo "$log_entry"
                ;;
        esac
    fi
    
    # File output
    if [ "$ENABLE_FILE_LOG" = "true" ] && [ -n "$LOG_FILE" ]; then
        echo "$log_entry" >> "$LOG_FILE"
    fi
    
    # Syslog output
    if [ "$ENABLE_SYSLOG" = "true" ]; then
        logger -t "$SCRIPT_NAME" -p "local0.${level,,}" "$message"
    fi
}

# Test multi-output logging
echo "=== Testing Multi-Output Logging ==="

# Test different log levels
multi_log "INFO" "Application starting with multi-output logging"
multi_log "WARNING" "This is a warning message"
multi_log "ERROR" "This is an error message"
multi_log "DEBUG" "This is a debug message"

# Disable file logging and test
echo -e "\n=== File Logging Disabled ==="
ENABLE_FILE_LOG=false
multi_log "INFO" "This message won't go to file"

# Re-enable file logging
ENABLE_FILE_LOG=true
echo -e "\nLog file content:"
cat "$LOG_FILE"
```

## 6. Log Management Best Practices

### Complete Logging Implementation

```shell
#!/bin/bash
# best_practices_logging.sh

# Configuration
readonly SCRIPT_NAME="best_practice_app"
readonly SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
readonly LOG_DIR="/var/log/${SCRIPT_NAME}"
readonly LOG_FILE="${LOG_DIR}/application.log"
readonly AUDIT_LOG="${LOG_DIR}/audit.log"
readonly MAX_LOG_AGE=30  # days

# Color codes for console output
readonly RED='\033[0;31m'
readonly GREEN='\033[0;32m'
readonly YELLOW='\033[1;33m'
readonly BLUE='\033[0;34m'
readonly NC='\033[0m' # No Color

# Initialize logging system
init_logging_system() {
    # Create log directory
    mkdir -p "$LOG_DIR" || {
        echo "FATAL: Cannot create log directory: $LOG_DIR" >&2
        exit 1
    }
    
    # Set appropriate permissions
    chmod 755 "$LOG_DIR"
    
    # Create log files if they don't exist
    touch "$LOG_FILE" "$AUDIT_LOG"
    chmod 644 "$LOG_FILE" "$AUDIT_LOG"
    
    log_message "INFO" "Logging system initialized" "logging"
}

# Main logging function
log_message() {
    local level="$1"
    local message="$2"
    local component="${3:-main}"
    local timestamp=$(date '+%Y-%m-%d %H:%M:%S')
    local log_entry="[$timestamp] [$level] [$component] $message"
    
    # Write to main log file
    echo "$log_entry" >> "$LOG_FILE"
    
    # Colorized console output
    case $level in
        "ERROR")
            echo -e "${RED}$log_entry${NC}" >&2
            ;;
        "WARNING")
            echo -e "${YELLOW}$log_entry${NC}" >&2
            ;;
        "INFO")
            echo -e "${BLUE}$log_entry${NC}"
            ;;
        "SUCCESS")
            echo -e "${GREEN}$log_entry${NC}"
            ;;
        *)
            echo "$log_entry"
            ;;
    esac
    
    # Also log to syslog for important events
    if [[ $level =~ ^(ERROR|WARNING)$ ]]; then
        logger -t "${SCRIPT_NAME}.${component}" -p "local0.${level,,}" "$message"
    fi
}

# Audit logging for security-sensitive operations
audit_log() {
    local action="$1"
    local user="${2:-$USER}"
    local resource="$3"
    local status="$4"
    local timestamp=$(date '+%Y-%m-%d %H:%M:%S')
    local audit_entry="[$timestamp] [AUDIT] user=$user action=$action resource=$resource status=$status"
    
    echo "$audit_entry" >> "$AUDIT_LOG"
    logger -t "$SCRIPT_NAME" -p local0.info "AUDIT: user=$user action=$action resource=$resource status=$status"
}

# Log rotation and cleanup
manage_logs() {
    log_message "INFO" "Starting log management" "maintenance"
    
    # Remove logs older than MAX_LOG_AGE days
    find "$LOG_DIR" -name "*.log" -mtime "+$MAX_LOG_AGE" -delete
    if [ $? -eq 0 ]; then
        log_message "INFO" "Cleaned up logs older than $MAX_LOG_AGE days" "maintenance"
    else
        log_message "WARNING" "Failed to clean up old logs" "maintenance"
    fi
    
    # Compress logs older than 7 days
    find "$LOG_DIR" -name "*.log" -mtime +7 -exec gzip {} \;
    log_message "INFO" "Compressed logs older than 7 days" "maintenance"
}

# Error handling with logging
handle_error() {
    local exit_code=$?
    local command="$1"
    local line_number="$2"
    
    log_message "ERROR" "Command failed: $command (exit code: $exit_code, line: $line_number)" "error_handler"
    return $exit_code
}

# Set trap for errors
trap 'handle_error "$BASH_COMMAND" "$LINENO"' ERR

# Example usage in a real script
main() {
    init_logging_system
    
    log_message "INFO" "Starting application" "main"
    audit_log "login" "$USER" "system" "success"
    
    # Simulate some operations
    log_message "INFO" "Processing data..." "data_processor"
    sleep 1
    
    # Simulate successful operation
    log_message "SUCCESS" "Data processing completed" "data_processor"
    
    # Simulate warning
    log_message "WARNING" "Disk space below threshold" "monitor"
    
    # Simulate error (this will trigger the error handler)
    ls /nonexistent_directory 2>/dev/null
    
    audit_log "logout" "$USER" "system" "success"
    log_message "INFO" "Application completed" "main"
    
    # Manage logs at the end
    manage_logs
}

# Run the script
main "$@"
```

### Log Analysis Helper Functions

```shell
#!/bin/bash
# log_analysis_helpers.sh

# Function to count log entries by level
analyze_log_levels() {
    local log_file="${1:-/var/log/syslog}"
    
    echo "=== Log Level Analysis: $log_file ==="
    
    if [ ! -f "$log_file" ]; then
        echo "Error: Log file not found: $log_file" >&2
        return 1
    fi
    
    # Count occurrences of each log level
    echo "Log Level Counts:"
    grep -o -E '(ERROR|WARNING|INFO|DEBUG|CRITICAL)' "$log_file" | \
    sort | uniq -c | sort -nr
    
    # Show most frequent messages
    echo -e "\nTop 10 Most Frequent Messages:"
    cut -d']' -f4- "$log_file" 2>/dev/null | \
    sort | uniq -c | sort -nr | head -10
}

# Function to search logs by time range
search_logs_by_time() {
    local log_file="${1:-/var/log/syslog}"
    local start_time="$2"
    local end_time="$3"
    
    echo "=== Log Search: $start_time to $end_time ==="
    
    if [ ! -f "$log_file" ]; then
        echo "Error: Log file not found: $log_file" >&2
        return 1
    fi
    
    # Convert times to a format that can be sorted
    local start_epoch=$(date -d "$start_time" +%s 2>/dev/null)
    local end_epoch=$(date -d "$end_time" +%s 2>/dev/null)
    
    if [ -z "$start_epoch" ] || [ -z "$end_epoch" ]; then
        echo "Error: Invalid time format. Use 'YYYY-MM-DD HH:MM:SS'" >&2
        return 1
    fi
    
    # Search logs in the time range
    while IFS= read -r line; do
        # Extract timestamp from log line
        log_timestamp=$(echo "$line" | grep -o '[0-9]\{4\}-[0-9]\{2\}-[0-9]\{2\} [0-9]\{2\}:[0-9]\{2\}:[0-9]\{2\}')
        if [ -n "$log_timestamp" ]; then
            log_epoch=$(date -d "$log_timestamp" +%s 2>/dev/null)
            if [ -n "$log_epoch" ] && [ "$log_epoch" -ge "$start_epoch" ] && [ "$log_epoch" -le "$end_epoch" ]; then
                echo "$line"
            fi
        fi
    done < "$log_file"
}

# Function to monitor logs in real-time
monitor_logs() {
    local log_file="${1:-/var/log/syslog}"
    local filter="${2:-}"
    
    echo "=== Real-time Log Monitor: $log_file ==="
    echo "Press Ctrl+C to stop monitoring"
    echo "Filter: ${filter:-none}"
    
    if [ ! -f "$log_file" ]; then
        echo "Error: Log file not found: $log_file" >&2
        return 1
    fi
    
    # Tail the log file with optional filter
    if [ -n "$filter" ]; then
        tail -f "$log_file" | grep --line-buffered "$filter"
    else
        tail -f "$log_file"
    fi
}

# Test the analysis functions
echo "Testing Log Analysis Helpers"

# Analyze log levels
analyze_log_levels "/var/log/syslog"

# Search recent logs (last 10 minutes)
# search_logs_by_time "/var/log/syslog" "10 minutes ago" "now"

# Monitor logs (commented out to avoid blocking)
# monitor_logs "/var/log/syslog" "ERROR"
```


