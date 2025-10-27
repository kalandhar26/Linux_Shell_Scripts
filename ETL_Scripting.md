# Comprehensive Guide for ETL Scripting
## 1. ETL Fundamentals

- **What is ETL?**
 ETL stands for:
- **Extract:** Get data from source systems
- **Transform:** Clean, validate, and reformat data
- **Load:** Insert transformed data into target system

## 1.2 Common ETL Use Cases

```bash
#!/bin/bash
# etl_use_cases.sh

echo "=== Common ETL Use Cases ==="

cat << EOF
1. Data Warehousing
   - Extract from operational databases
   - Transform for reporting and analytics
   - Load into data warehouse

2. Data Migration
   - Extract from legacy systems
   - Transform to new format
   - Load into new systems

3. Data Integration
   - Extract from multiple sources
   - Transform to common format
   - Load into unified storage

4. Reporting and Analytics
   - Extract raw data
   - Transform for business intelligence
   - Load into reporting tools

5. Data Archival
   - Extract from production systems
   - Transform for long-term storage
   - Load into archival systems
EOF
```

## 2. Shell Scripting for ETL

### 2.1 Why Shell Scripting for ETL?

```shell
#!/bin/bash
# why_shell_etl.sh

echo "=== Advantages of Shell Scripting for ETL ==="

cat << EOF
✅ Advantages:
- Lightweight and fast for file-based operations
- Excellent for text processing (awk, sed, grep)
- Built-in file handling capabilities
- Easy to schedule with cron
- Good for simple data transformations
- Can call other tools and languages

⚠️ Limitations:
- Not ideal for complex data structures
- Limited error handling for data quality
- No built-in parallel processing
- Memory constraints for large files
- Limited data validation capabilities

📊 Best For:
- Simple file-based ETL pipelines
- Log file processing
- CSV/TSV data transformations
- System integration tasks
- Prototyping ETL processes
EOF
```

### 2.2 Basic ETL Script Structure

```shell
#!/bin/bash
# basic_etl_structure.sh

# Configuration
SOURCE_DIR="/data/source"
TRANSFORM_DIR="/data/transform"
TARGET_DIR="/data/target"
LOG_FILE="/var/log/etl_pipeline.log"

# Logging function
log_message() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') - $1" >> "$LOG_FILE"
    echo "$1"
}

# Error handling
handle_error() {
    local step=$1
    local error=$2
    log_message "ERROR in $step: $error"
    exit 1
}

# Main ETL function
main_etl() {
    log_message "Starting ETL pipeline"
    
    # Extract phase
    extract_data || handle_error "extract" "Failed to extract data"
    
    # Transform phase
    transform_data || handle_error "transform" "Failed to transform data"
    
    # Load phase
    load_data || handle_error "load" "Failed to load data"
    
    log_message "ETL pipeline completed successfully"
}

# Placeholder functions
extract_data() {
    log_message "Extracting data from source systems..."
    # Implementation goes here
    return 0
}

transform_data() {
    log_message "Transforming data..."
    # Implementation goes here
    return 0
}

load_data() {
    log_message "Loading data to target..."
    # Implementation goes here
    return 0
}

# Run the ETL pipeline
main_etl
```

## 3. Extract Phase Examples

### 3.1 File-Based Extraction

```shell
#!/bin/bash
# extract_examples.sh

echo "=== Extraction Phase Examples ==="

# Configuration
SOURCE_FILES="/data/source/*.csv"
BACKUP_DIR="/data/backup"
EXTRACT_DIR="/data/extract"

extract_from_files() {
    log_message "Starting file extraction"
    
    # Check if source files exist
    if ! ls $SOURCE_FILES >/dev/null 2>&1; then
        handle_error "extract" "No source files found matching pattern: $SOURCE_FILES"
    fi
    
    # Create extract directory
    mkdir -p "$EXTRACT_DIR" || handle_error "extract" "Cannot create extract directory"
    
    # Copy files to extract directory
    for file in $SOURCE_FILES; do
        if [ -f "$file" ]; then
            local filename=$(basename "$file")
            log_message "Extracting: $filename"
            
            # Copy file to extract directory
            cp "$file" "$EXTRACT_DIR/$filename" || handle_error "extract" "Failed to copy $file"
            
            # Backup original file
            cp "$file" "$BACKUP_DIR/$filename.$(date +%Y%m%d_%H%M%S)" || handle_error "extract" "Failed to backup $file"
            
            # Verify extraction
            if [ -f "$EXTRACT_DIR/$filename" ]; then
                local source_size=$(stat -f%z "$file" 2>/dev/null || stat -c%s "$file")
                local extract_size=$(stat -f%z "$EXTRACT_DIR/$filename" 2>/dev/null || stat -c%s "$EXTRACT_DIR/$filename")
                
                if [ "$source_size" -eq "$extract_size" ]; then
                    log_message "✓ Successfully extracted: $filename ($source_size bytes)"
                else
                    handle_error "extract" "Size mismatch for $filename"
                fi
            else
                handle_error "extract" "Extracted file not found: $EXTRACT_DIR/$filename"
            fi
        fi
    done
    
    log_message "File extraction completed"
    return 0
}

# Database Extraction (conceptual)
extract_from_database() {
    log_message "Extracting data from database"
    
    # Example using PostgreSQL
    # psql -h host -U user -d database -c "COPY (SELECT * FROM table) TO STDOUT WITH CSV HEADER" > "$EXTRACT_DIR/data.csv"
    
    # Example using MySQL
    # mysql -h host -u user -p password -e "SELECT * FROM table" database > "$EXTRACT_DIR/data.csv"
    
    log_message "Database extraction completed"
    return 0
}

# API Extraction
extract_from_api() {
    local api_url="$1"
    local output_file="$2"
    
    log_message "Extracting data from API: $api_url"
    
    if command -v curl >/dev/null 2>&1; then
        curl -s -H "Accept: application/json" "$api_url" > "$output_file"
        if [ $? -eq 0 ] && [ -s "$output_file" ]; then
            log_message "✓ API extraction successful: $output_file"
            return 0
        else
            handle_error "extract" "API extraction failed or returned empty response"
        fi
    else
        handle_error "extract" "curl command not available"
    fi
}

# Log File Extraction
extract_log_files() {
    local log_pattern="$1"
    local days_back="${2:-1}"
    
    log_message "Extracting log files from last $days_back days"
    
    find /var/log -name "$log_pattern" -mtime "-$days_back" -type f | while read logfile; do
        local basename=$(basename "$logfile")
        cp "$logfile" "$EXTRACT_DIR/$basename.$(date +%Y%m%d)"
        log_message "Extracted log file: $basename"
    done
    
    return 0
}

# Test the extraction functions
main() {
    mkdir -p "$BACKUP_DIR" "$EXTRACT_DIR"
    
    # Create sample source files for testing
    echo "id,name,email" > "/data/source/users1.csv"
    echo "1,John,john@example.com" >> "/data/source/users1.csv"
    echo "2,Jane,jane@example.com" >> "/data/source/users1.csv"
    
    echo "id,product,price" > "/data/source/products1.csv"
    echo "101,Laptop,999.99" >> "/data/source/products1.csv"
    echo "102,Mouse,29.99" >> "/data/source/products1.csv"
    
    extract_from_files
}

# Initialize logging and error handling
LOG_FILE="/tmp/etl_extract.log"
log_message() { echo "$(date '+%Y-%m-%d %H:%M:%S') - $1" | tee -a "$LOG_FILE"; }
handle_error() { log_message "ERROR: $1 - $2"; exit 1; }

main
```

## 4. Transform Phase Examples

### 4.1 Data Cleaning and Validation
```shell
#!/bin/bash
# transform_examples.sh

echo "=== Transformation Phase Examples ==="

# Configuration
EXTRACT_DIR="/data/extract"
TRANSFORM_DIR="/data/transform"
VALID_DIR="/data/valid"
INVALID_DIR="/data/invalid"

# Data validation rules
declare -A VALIDATION_RULES=(
    ["email"]="^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$"
    ["phone"]="^\+?[0-9]{10,15}$"
    ["date"]="^[0-9]{4}-[0-9]{2}-[0-9]{2}$"
    ["amount"]="^[0-9]+(\.[0-9]{2})?$"
)

transform_data() {
    log_message "Starting data transformation"
    
    mkdir -p "$TRANSFORM_DIR" "$VALID_DIR" "$INVALID_DIR"
    
    for extract_file in "$EXTRACT_DIR"/*.csv; do
        if [ -f "$extract_file" ]; then
            local filename=$(basename "$extract_file")
            local transform_file="$TRANSFORM_DIR/transformed_$filename"
            local valid_file="$VALID_DIR/valid_$filename"
            local invalid_file="$INVALID_DIR/invalid_$filename"
            
            log_message "Transforming: $filename"
            
            # Initialize output files
            > "$transform_file"
            > "$valid_file"
            > "$invalid_file"
            
            # Get header and add validation columns
            head -1 "$extract_file" | sed 's/$/,valid,errors/' > "$transform_file"
            
            # Process each record
            local line_num=0
            local valid_count=0
            local invalid_count=0
            
            while IFS= read -r line; do
                ((line_num++))
                [ $line_num -eq 1 ] && continue  # Skip header
                
                if validate_record "$line"; then
                    echo "$line,true," >> "$valid_file"
                    echo "$line,true," >> "$transform_file"
                    ((valid_count++))
                else
                    echo "$line,false,validation_errors" >> "$invalid_file"
                    echo "$line,false,validation_errors" >> "$transform_file"
                    ((invalid_count++))
                fi
            done < "$extract_file"
            
            log_message "✓ $filename: $valid_count valid, $invalid_count invalid records"
        fi
    done
    
    log_message "Data transformation completed"
    return 0
}

validate_record() {
    local record="$1"
    IFS=',' read -ra fields <<< "$record"
    
    # Simple validation rules
    # Field 0: ID (numeric)
    if ! [[ "${fields[0]}" =~ ^[0-9]+$ ]]; then
        return 1
    fi
    
    # Field 1: Name (non-empty)
    if [ -z "${fields[1]}" ]; then
        return 1
    fi
    
    # Field 2: Email (if present)
    if [ -n "${fields[2]}" ] && ! [[ "${fields[2]}" =~ ${VALIDATION_RULES[email]} ]]; then
        return 1
    fi
    
    return 0
}

# Data enrichment
enrich_data() {
    local input_file="$1"
    local output_file="$2"
    
    log_message "Enriching data: $input_file"
    
    # Add timestamp and processing metadata
    awk -F, -v timestamp="$(date '+%Y-%m-%d %H:%M:%S')" '
    NR==1 {print $0 ",processed_date,enrichment_source"}
    NR>1 {print $0 "," timestamp ",system_enrichment"}
    ' "$input_file" > "$output_file"
    
    log_message "✓ Data enrichment completed: $output_file"
}

# Data deduplication
deduplicate_data() {
    local input_file="$1"
    local output_file="$2"
    local key_field="${3:-1}"  # Default to first field as key
    
    log_message "Deduplicating data using field $key_field: $input_file"
    
    local total_count=$(tail -n +2 "$input_file" | wc -l)
    
    # Use awk to remove duplicates based on key field
    awk -F, -v key="$key_field" '
    NR==1 {print; next}
    !seen[$key]++ {print}
    ' "$input_file" > "$output_file"
    
    local unique_count=$(tail -n +2 "$output_file" | wc -l)
    local duplicate_count=$((total_count - unique_count))
    
    log_message "✓ Deduplication: $total_count total, $unique_count unique, $duplicate_count duplicates removed"
}

# Data formatting and normalization
normalize_data() {
    local input_file="$1"
    local output_file="$2"
    
    log_message "Normalizing data: $input_file"
    
    # Convert to lowercase, trim spaces, standardize formats
    awk -F, '
    function trim(str) {
        gsub(/^[ \t]+|[ \t]+$/, "", str)
        return str
    }
    function standardize_date(str) {
        if (str ~ /^[0-9]{1,2}\/[0-9]{1,2}\/[0-9]{4}$/) {
            split(str, d, "/")
            return sprintf("%04d-%02d-%02d", d[3], d[1], d[2])
        }
        return str
    }
    NR==1 {print; next}
    {
        for(i=1; i<=NF; i++) {
            $i = trim(tolower($i))
            if (i == 3) {  # Assuming field 3 is date
                $i = standardize_date($i)
            }
        }
        print
    }
    ' OFS=',' "$input_file" > "$output_file"
    
    log_message "✓ Data normalization completed: $output_file"
}

# Data aggregation
aggregate_data() {
    local input_file="$1"
    local output_file="$2"
    local aggregate_field="${3:-2}"  # Field to aggregate
    
    log_message "Aggregating data by field $aggregate_field: $input_file"
    
    awk -F, -v agg_field="$aggregate_field" '
    NR==1 {
        print "category,count,total_amount,average_amount"
        next
    }
    {
        category = $agg_field
        count[category]++
        amount = $(agg_field+1)  # Assuming amount is next field
        total[category] += amount
    }
    END {
        for (category in count) {
            if (category != "") {
                avg = total[category] / count[category]
                printf "%s,%d,%.2f,%.2f\n", category, count[category], total[category], avg
            }
        }
    }
    ' "$input_file" > "$output_file"
    
    log_message "✓ Data aggregation completed: $output_file"
}

# Test transformation functions
main() {
    mkdir -p "$EXTRACT_DIR" "$TRANSFORM_DIR" "$VALID_DIR" "$INVALID_DIR"
    
    # Create sample data for testing
    cat > "$EXTRACT_DIR/sample_data.csv" << EOF
id,name,email,amount,date
1,John Doe,john@example.com,100.50,2023-10-15
2,Jane Smith,jane@example.com,75.25,2023-10-15
3,Bob Johnson,invalid-email,50.00,2023-10-15
4,Alice Brown,,200.75,2023-10-15
EOF
    
    transform_data
    
    # Test other transformation functions
    enrich_data "$TRANSFORM_DIR/transformed_sample_data.csv" "$TRANSFORM_DIR/enriched_data.csv"
    deduplicate_data "$EXTRACT_DIR/sample_data.csv" "$TRANSFORM_DIR/deduped_data.csv"
    normalize_data "$EXTRACT_DIR/sample_data.csv" "$TRANSFORM_DIR/normalized_data.csv"
    
    # Create data for aggregation test
    cat > "$EXTRACT_DIR/sales_data.csv" << EOF
id,category,amount
1,electronics,100
2,clothing,50
3,electronics,200
4,clothing,75
5,electronics,150
EOF
    
    aggregate_data "$EXTRACT_DIR/sales_data.csv" "$TRANSFORM_DIR/aggregated_sales.csv" 2
}

# Initialize logging
LOG_FILE="/tmp/etl_transform.log"
log_message() { echo "$(date '+%Y-%m-%d %H:%M:%S') - $1" | tee -a "$LOG_FILE"; }
handle_error() { log_message "ERROR: $1 - $2"; exit 1; }

main
```

## 5. Load Phase Examples

### 5.1 Database Loading

```shell
#!/bin/bash
# load_examples.sh

echo "=== Load Phase Examples ==="

# Configuration
TRANSFORM_DIR="/data/transform"
TARGET_DIR="/data/target"
ARCHIVE_DIR="/data/archive"

load_to_database() {
    local data_file="$1"
    local table_name="$2"
    
    log_message "Loading $data_file to database table $table_name"
    
    # PostgreSQL example
    if command -v psql >/dev/null 2>&1; then
        psql -h "$DB_HOST" -U "$DB_USER" -d "$DB_NAME" << EOF
\COPY $table_name FROM '$data_file' WITH (FORMAT CSV, HEADER true);
EOF
        if [ $? -eq 0 ]; then
            log_message "✓ Successfully loaded $data_file to $table_name"
            return 0
        else
            handle_error "load" "Failed to load $data_file to PostgreSQL"
        fi
    else
        log_message "⚠ PostgreSQL client not available, simulating load"
        # Simulate successful load for demonstration
        return 0
    fi
}

load_to_files() {
    local source_dir="$1"
    local target_dir="$2"
    local file_pattern="${3:-*.csv}"
    
    log_message "Loading files from $source_dir to $target_dir"
    
    mkdir -p "$target_dir"
    
    local file_count=0
    for file in "$source_dir"/$file_pattern; do
        if [ -f "$file" ]; then
            local filename=$(basename "$file")
            local target_file="$target_dir/$filename"
            
            # Copy file to target
            cp "$file" "$target_file" || handle_error "load" "Failed to copy $file to target"
            
            # Verify copy
            if [ -f "$target_file" ]; then
                ((file_count++))
                log_message "✓ Loaded: $filename"
            fi
        fi
    done
    
    log_message "✓ Successfully loaded $file_count files to $target_dir"
    return 0
}

load_with_checksum() {
    local source_file="$1"
    local target_file="$2"
    
    log_message "Loading with checksum verification: $source_file"
    
    # Calculate source checksum
    local source_checksum=$(md5sum "$source_file" | cut -d' ' -f1)
    
    # Copy file
    cp "$source_file" "$target_file" || handle_error "load" "Failed to copy $source_file"
    
    # Calculate target checksum
    local target_checksum=$(md5sum "$target_file" | cut -d' ' -f1)
    
    # Verify checksums match
    if [ "$source_checksum" = "$target_checksum" ]; then
        log_message "✓ Checksum verified: $source_file -> $target_file"
        return 0
    else
        handle_error "load" "Checksum mismatch for $source_file"
    fi
}

archive_loaded_files() {
    local source_dir="$1"
    local archive_dir="$2"
    
    log_message "Archiving loaded files from $source_dir"
    
    mkdir -p "$archive_dir"
    local timestamp=$(date +%Y%m%d_%H%M%S)
    
    for file in "$source_dir"/*; do
        if [ -f "$file" ]; then
            local filename=$(basename "$file")
            local archive_file="$archive_dir/${filename}.${timestamp}"
            
            mv "$file" "$archive_file" && log_message "✓ Archived: $filename"
        fi
    done
    
    log_message "✓ File archiving completed"
}

incremental_load() {
    local source_file="$1"
    local target_file="$2"
    local key_field="${3:-1}"
    
    log_message "Performing incremental load: $source_file"
    
    if [ ! -f "$target_file" ]; then
        # First time load - copy entire file
        cp "$source_file" "$target_file"
        log_message "✓ Initial load completed: $target_file"
        return 0
    fi
    
    # Incremental load - find new records
    local temp_file="/tmp/incremental_$$.csv"
    
    # Extract keys from target file
    awk -F, -v key="$key_field" 'NR>1 {print $key}' "$target_file" | sort > "/tmp/target_keys_$$.txt"
    
    # Find new records in source file
    awk -F, -v key="$key_field" '
    NR==1 {print; next}
    NR>1 {
        if (system("grep -q \"^" $key "$\" /tmp/target_keys_'$$'.txt") != 0) {
            print
        }
    }
    ' "$source_file" > "$temp_file"
    
    local new_records=$(tail -n +2 "$temp_file" | wc -l)
    
    if [ "$new_records" -gt 0 ]; then
        # Append new records to target file
        tail -n +2 "$temp_file" >> "$target_file"
        log_message "✓ Incremental load: added $new_records new records"
    else
        log_message "✓ No new records to load"
    fi
    
    # Cleanup
    rm -f "/tmp/target_keys_$$.txt" "$temp_file"
    
    return 0
}

data_quality_check() {
    local data_file="$1"
    local rules_file="$2"
    
    log_message "Performing data quality check: $data_file"
    
    local error_count=0
    local total_records=$(tail -n +2 "$data_file" | wc -l)
    
    # Basic quality checks
    if [ ! -s "$data_file" ]; then
        handle_error "quality" "Data file is empty: $data_file"
    fi
    
    # Check for required fields (assuming first line is header)
    local header=$(head -1 "$data_file")
    local required_fields=("id" "name" "email")  # Example required fields
    
    for field in "${required_fields[@]}"; do
        if ! echo "$header" | grep -q "$field"; then
            log_message "⚠ Missing required field: $field"
            ((error_count++))
        fi
    done
    
    # Check for empty records
    local empty_records=$(awk -F, 'NR>1 {empty=1; for(i=1;i<=NF;i++) if($i!="") empty=0; if(empty) print}' "$data_file" | wc -l)
    if [ "$empty_records" -gt 0 ]; then
        log_message "⚠ Found $empty_records empty records"
        ((error_count++))
    fi
    
    if [ "$error_count" -eq 0 ]; then
        log_message "✓ Data quality check passed: $total_records records"
        return 0
    else
        handle_error "quality" "Data quality check failed with $error_count issues"
    fi
}

# Test loading functions
main() {
    mkdir -p "$TRANSFORM_DIR" "$TARGET_DIR" "$ARCHIVE_DIR"
    
    # Create sample transformed data
    cat > "$TRANSFORM_DIR/transformed_data.csv" << EOF
id,name,email,amount,date,valid,errors
1,john doe,john@example.com,100.50,2023-10-15,true,
2,jane smith,jane@example.com,75.25,2023-10-15,true,
EOF
    
    # Test different loading methods
    load_to_files "$TRANSFORM_DIR" "$TARGET_DIR"
    load_with_checksum "$TRANSFORM_DIR/transformed_data.csv" "$TARGET_DIR/checked_data.csv"
    
    # Test incremental load
    cat > "$TARGET_DIR/existing_data.csv" << EOF
id,name,email
1,existing user,existing@example.com
EOF
    
    cat > "$TRANSFORM_DIR/new_data.csv" << EOF
id,name,email
1,existing user,existing@example.com
2,new user,new@example.com
EOF
    
    incremental_load "$TRANSFORM_DIR/new_data.csv" "$TARGET_DIR/existing_data.csv"
    
    # Test data quality
    data_quality_check "$TRANSFORM_DIR/transformed_data.csv"
    
    # Archive files
    archive_loaded_files "$TRANSFORM_DIR" "$ARCHIVE_DIR"
}

# Initialize logging and configuration
LOG_FILE="/tmp/etl_load.log"
DB_HOST="localhost"
DB_USER="etl_user"
DB_NAME="etl_database"

log_message() { echo "$(date '+%Y-%m-%d %H:%M:%S') - $1" | tee -a "$LOG_FILE"; }
handle_error() { log_message "ERROR: $1 - $2"; exit 1; }

main
```

## 6. Complete ETL Pipeline Examples

### 6.1 Simple CSV ETL Pipeline

```shell
#!/bin/bash
# complete_etl_pipeline.sh

echo "=== Complete CSV ETL Pipeline ==="

# Configuration
CONFIG_FILE="etl_config.conf"
SOURCE_DIR="./data/source"
EXTRACT_DIR="./data/extract"
TRANSFORM_DIR="./data/transform"
TARGET_DIR="./data/target"
LOG_DIR="./logs"
BACKUP_DIR="./backup"

# Load configuration
load_config() {
    if [ -f "$CONFIG_FILE" ]; then
        source "$CONFIG_FILE"
    else
        # Default configuration
        ETL_BATCH_SIZE=1000
        ETL_MAX_ERRORS=10
        ETL_NOTIFICATION_EMAIL="admin@company.com"
    fi
}

# Initialize directories
init_directories() {
    for dir in "$SOURCE_DIR" "$EXTRACT_DIR" "$TRANSFORM_DIR" "$TARGET_DIR" "$LOG_DIR" "$BACKUP_DIR"; do
        mkdir -p "$dir"
    done
}

# Extract: Get CSV files from source
extract_csv_data() {
    log_message "EXTRACT: Looking for CSV files in $SOURCE_DIR"
    
    local file_count=0
    for csv_file in "$SOURCE_DIR"/*.csv; do
        if [ -f "$csv_file" ]; then
            local filename=$(basename "$csv_file")
            local extract_file="$EXTRACT_DIR/$filename"
            
            # Validate CSV format
            if head -1 "$csv_file" | grep -q ","; then
                cp "$csv_file" "$extract_file"
                mv "$csv_file" "$BACKUP_DIR/$filename.$(date +%Y%m%d_%H%M%S)"
                ((file_count++))
                log_message "EXTRACT: Processed $filename"
            else
                log_message "WARNING: $filename doesn't appear to be a valid CSV file"
            fi
        fi
    done
    
    if [ $file_count -eq 0 ]; then
        log_message "EXTRACT: No CSV files found to process"
        return 1
    fi
    
    log_message "EXTRACT: Completed - $file_count files extracted"
    return 0
}

# Transform: Clean and validate CSV data
transform_csv_data() {
    log_message "TRANSFORM: Processing extracted CSV files"
    
    local processed_files=0
    local total_records=0
    local valid_records=0
    
    for extract_file in "$EXTRACT_DIR"/*.csv; do
        if [ -f "$extract_file" ]; then
            local filename=$(basename "$extract_file")
            local transform_file="$TRANSFORM_DIR/transformed_$filename"
            local stats_file="$TRANSFORM_DIR/stats_$filename"
            
            log_message "TRANSFORM: Processing $filename"
            
            # Get basic statistics
            local total_lines=$(wc -l < "$extract_file")
            local header_line=1
            local data_lines=$((total_lines - header_line))
            
            # Clean and transform data
            awk -F, '
            BEGIN { 
                OFS=","
                errors = 0
                valid = 0
            }
            NR == 1 { 
                # Add audit columns to header
                print $0 ",processing_timestamp,data_quality_score,validation_status"
                next
            }
            {
                # Data cleaning and validation
                quality_score = 100
                validation_status = "VALID"
                
                # Trim whitespace from all fields
                for(i=1; i<=NF; i++) {
                    gsub(/^[ \t]+|[ \t]+$/, "", $i)
                }
                
                # Field-specific validation
                if ($1 == "" || $1 ~ /[^0-9]/) {
                    quality_score -= 25
                    validation_status = "INVALID_ID"
                }
                
                if ($2 == "" || length($2) < 2) {
                    quality_score -= 25
                    validation_status = "INVALID_NAME"
                }
                
                if ($3 != "" && $3 !~ /^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$/) {
                    quality_score -= 25
                    validation_status = "INVALID_EMAIL"
                }
                
                if ($4 == "" || $4 ~ /[^0-9.]/) {
                    quality_score -= 25
                    validation_status = "INVALID_AMOUNT"
                }
                
                # Output record with audit information
                print $0, strftime("%Y-%m-%d %H:%M:%S"), quality_score, validation_status
                
                if (quality_score == 100) {
                    valid++
                } else {
                    errors++
                }
            }
            END {
                print "Valid records: " valid > "/dev/stderr"
                print "Invalid records: " errors > "/dev/stderr"
            }
            ' "$extract_file" > "$transform_file" 2> "$stats_file"
            
            # Update counters
            local file_valid=$(grep "Valid records:" "$stats_file" | awk '{print $3}')
            local file_invalid=$(grep "Invalid records:" "$stats_file" | awk '{print $3}')
            
            ((processed_files++))
            ((total_records += data_lines))
            ((valid_records += file_valid))
            
            log_message "TRANSFORM: $filename - $file_valid valid, $file_invalid invalid records"
            
            # Cleanup stats file
            rm -f "$stats_file"
        fi
    done
    
    log_message "TRANSFORM: Completed - $processed_files files, $valid_records/$total_records valid records"
    return 0
}

# Load: Move transformed data to target
load_transformed_data() {
    log_message "LOAD: Loading transformed data to target"
    
    local loaded_files=0
    local loaded_records=0
    
    for transform_file in "$TRANSFORM_DIR"/*.csv; do
        if [ -f "$transform_file" ]; then
            local filename=$(basename "$transform_file")
            local target_file="$TARGET_DIR/${filename#transformed_}"
            
            # Get record count (excluding header)
            local record_count=$(tail -n +2 "$transform_file" | wc -l)
            
            # Move file to target
            mv "$transform_file" "$target_file"
            
            ((loaded_files++))
            ((loaded_records += record_count))
            
            log_message "LOAD: Loaded $filename with $record_count records"
        fi
    done
    
    log_message "LOAD: Completed - $loaded_files files, $loaded_records records loaded"
    
    # Generate load summary
    generate_load_summary "$loaded_files" "$loaded_records"
}

# Generate ETL summary report
generate_load_summary() {
    local files_loaded=$1
    local records_loaded=$2
    
    local summary_file="$TARGET_DIR/etl_summary_$(date +%Y%m%d_%H%M%S).txt"
    
    cat > "$summary_file" << EOF
ETL PROCESSING SUMMARY
=====================
Date: $(date)
Files Loaded: $files_loaded
Records Loaded: $records_loaded
Processing Time: $SECONDS seconds
Status: COMPLETED

SOURCE FILES:
$(ls -la "$SOURCE_DIR" 2>/dev/null || echo "No source files")

TARGET FILES:
$(ls -la "$TARGET_DIR")

EOF

    log_message "SUMMARY: ETL summary saved to $summary_file"
}

# Main ETL controller
main_etl() {
    local start_time=$(date +%s)
    
    log_message "=== STARTING ETL PIPELINE ==="
    
    # Initialize
    load_config
    init_directories
    
    # Execute ETL phases
    if extract_csv_data; then
        if transform_csv_data; then
            load_transformed_data
        else
            log_message "ERROR: Transformation phase failed"
            return 1
        fi
    else
        log_message "INFO: No data to process"
        return 0
    fi
    
    local end_time=$(date +%s)
    local duration=$((end_time - start_time))
    
    log_message "=== ETL PIPELINE COMPLETED ==="
    log_message "Total processing time: $duration seconds"
    
    return 0
}

# Logging function
log_message() {
    local timestamp=$(date '+%Y-%m-%d %H:%M:%S')
    local log_file="$LOG_DIR/etl_$(date +%Y%m%d).log"
    echo "[$timestamp] $1" | tee -a "$log_file"
}

# Signal handling
cleanup() {
    log_message "INTERRUPT: ETL pipeline interrupted"
    exit 1
}

trap cleanup INT TERM

# Run the ETL pipeline
main_etl "$@"
```

### 6.2 Database to Database ETL

```shell
#!/bin/bash
# db_to_db_etl.sh

echo "=== Database to Database ETL Pipeline ==="

# Database configuration
SOURCE_DB_HOST="source-db.example.com"
SOURCE_DB_USER="etl_source"
SOURCE_DB_PASS="source_password"
SOURCE_DB_NAME="source_database"

TARGET_DB_HOST="target-db.example.com"
TARGET_DB_USER="etl_target"
TARGET_DB_PASS="target_password"
TARGET_DB_NAME="target_database"

# ETL configuration
BATCH_SIZE=1000
MAX_RUNTIME=3600  # 1 hour

db_to_db_etl() {
    local table_name="$1"
    local extract_query="$2"
    
    log_message "Starting DB-to-DB ETL for table: $table_name"
    
    local start_time=$(date +%s)
    local processed_records=0
    
    # Extract data from source database
    log_message "EXTRACT: Extracting data from source table: $table_name"
    
    local extract_file="/tmp/extract_${table_name}_$$.csv"
    
    if extract_from_source "$extract_query" "$extract_file"; then
        local record_count=$(get_record_count "$extract_file")
        log_message "EXTRACT: Retrieved $record_count records from source"
        
        # Transform data
        log_message "TRANSFORM: Processing extracted data"
        
        local transform_file="/tmp/transform_${table_name}_$$.csv"
        
        if transform_data "$extract_file" "$transform_file"; then
            # Load data to target database
            log_message "LOAD: Loading transformed data to target table: $table_name"
            
            if load_to_target "$transform_file" "$table_name"; then
                processed_records=$record_count
                log_message "LOAD: Successfully loaded $processed_records records to target"
            else
                log_message "ERROR: Failed to load data to target database"
            fi
        else
            log_message "ERROR: Data transformation failed"
        fi
        
        # Cleanup temporary files
        rm -f "$extract_file" "$transform_file"
    else
        log_message "ERROR: Data extraction failed"
    fi
    
    local end_time=$(date +%s)
    local duration=$((end_time - start_time))
    
    log_message "DB-to-DB ETL completed: $processed_records records in $duration seconds"
    return $((processed_records > 0 ? 0 : 1))
}

extract_from_source() {
    local query="$1"
    local output_file="$2"
    
    # Using mysql client for extraction (adjust for your database)
    mysql -h "$SOURCE_DB_HOST" -u "$SOURCE_DB_USER" -p"$SOURCE_DB_PASS" \
          -D "$SOURCE_DB_NAME" -B -e "$query" | sed 's/\t/,/g' > "$output_file"
    
    return $?
}

transform_data() {
    local input_file="$1"
    local output_file="$2"
    
    # Basic data transformation
    awk -F, '
    function to_timestamp(str) {
        # Convert various date formats to standard timestamp
        if (str ~ /^[0-9]{4}-[0-9]{2}-[0-9]{2}$/) {
            return str " 00:00:00"
        }
        return str
    }
    
    NR == 1 {
        # Transform header
        gsub(/ /, "_", $0)
        print tolower($0)
        next
    }
    {
        # Transform each field
        for(i=1; i<=NF; i++) {
            # Trim whitespace
            gsub(/^[ \t]+|[ \t]+$/, "", $i)
            
            # Handle NULL values
            if ($i == "NULL" || $i == "") {
                $i = "\\N"
            }
            
            # Standardize timestamps (assuming field 3 is timestamp)
            if (i == 3) {
                $i = to_timestamp($i)
            }
        }
        print
    }
    ' "$input_file" > "$output_file"
    
    return $?
}

load_to_target() {
    local data_file="$1"
    local table_name="$2"
    
    # Using PostgreSQL COPY command for loading (adjust for your database)
    psql -h "$TARGET_DB_HOST" -U "$TARGET_DB_USER" -d "$TARGET_DB_NAME" << EOF
\COPY $table_name FROM '$data_file' WITH (FORMAT CSV, HEADER true, NULL '\\N');
EOF
    
    return $?
}

get_record_count() {
    local file="$1"
    # Subtract 1 for header line
    echo $(( $(wc -l < "$file") - 1 ))
}

# Table-specific ETL configurations
declare -A ETL_TABLES=(
    ["users"]="SELECT id, username, email, created_at FROM users WHERE created_at > DATE_SUB(NOW(), INTERVAL 1 DAY)"
    ["orders"]="SELECT order_id, user_id, amount, status, order_date FROM orders WHERE order_date > DATE_SUB(NOW(), INTERVAL 7 DAY)"
    ["products"]="SELECT product_id, name, category, price, inventory FROM products"
)

main() {
    log_message "Starting Database-to-Database ETL Process"
    
    local success_count=0
    local failure_count=0
    
    for table in "${!ETL_TABLES[@]}"; do
        if db_to_db_etl "$table" "${ETL_TABLES[$table]}"; then
            ((success_count++))
        else
            ((failure_count++))
        fi
    done
    
    log_message "ETL Process Completed: $success_count successful, $failure_count failed"
    
    if [ $failure_count -eq 0 ]; then
        return 0
    else
        return 1
    fi
}

# Logging function
log_message() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') - $1" | tee -a "/var/log/db_etl.log"
}

# Run the ETL process
main "$@"
```

## 7. Advanced ETL Patterns

### 7.1 Incremental ETL with Watermarking

```shell
#!/bin/bash
# incremental_etl.sh

echo "=== Incremental ETL with Watermarking ==="

# Watermark file to track last processed record
WATERMARK_FILE="./watermark.txt"
LAST_PROCESSED_ID=0

load_watermark() {
    if [ -f "$WATERMARK_FILE" ]; then
        LAST_PROCESSED_ID=$(cat "$WATERMARK_FILE")
    else
        LAST_PROCESSED_ID=0
    fi
    log_message "Loaded watermark: $LAST_PROCESSED_ID"
}

save_watermark() {
    local new_watermark="$1"
    echo "$new_watermark" > "$WATERMARK_FILE"
    log_message "Saved watermark: $new_watermark"
}

incremental_extract() {
    local table="$1"
    local id_field="$2"
    
    log_message "Performing incremental extract for $table"
    
    # Query for new records since last watermark
    local query="SELECT * FROM $table WHERE $id_field > $LAST_PROCESSED_ID ORDER BY $id_field"
    
    # Extract new records
    local extract_file="./extract/${table}_incremental_$$.csv"
    
    # Simulate database extraction
    mysql -h "$DB_HOST" -u "$DB_USER" -p"$DB_PASS" -D "$DB_NAME" \
          -B -e "$query" | sed 's/\t/,/g' > "$extract_file"
    
    # Get the maximum ID from extracted data for new watermark
    local max_id=$(awk -F, 'NR>1 {print $1}' "$extract_file" | sort -nr | head -1)
    
    if [ -n "$max_id" ] && [ "$max_id" -gt "$LAST_PROCESSED_ID" ]; then
        save_watermark "$max_id"
        log_message "Incremental extract: processed up to ID $max_id"
        echo "$extract_file"
    else
        log_message "No new records found for $table"
        rm -f "$extract_file"
        echo ""
    fi
}

change_data_capture() {
    local table="$1"
    local audit_table="${table}_audit"
    
    log_message "Performing Change Data Capture for $table"
    
    # Query audit table for changes since last run
    local query="
    SELECT a.* 
    FROM $audit_table a 
    WHERE a.change_timestamp > (
        SELECT COALESCE(MAX(change_timestamp), '1970-01-01') 
        FROM etl_metadata 
        WHERE table_name = '$table'
    )
    AND a.operation IN ('INSERT', 'UPDATE', 'DELETE')
    ORDER BY a.change_timestamp"
    
    # Process changes
    local changes_file="./extract/${table}_changes_$$.csv"
    
    # Extract changes
    mysql -h "$DB_HOST" -u "$DB_USER" -p"$DB_PASS" -D "$DB_NAME" \
          -B -e "$query" | sed 's/\t/,/g' > "$changes_file"
    
    if [ -s "$changes_file" ]; then
        local change_count=$(get_record_count "$changes_file")
        log_message "CDC: Found $change_count changes for $table"
        echo "$changes_file"
    else
        log_message "CDC: No changes detected for $table"
        rm -f "$changes_file"
        echo ""
    fi
}

# Usage example
main() {
    load_watermark
    
    # Incremental extract for users table
    local users_file=$(incremental_extract "users" "user_id")
    if [ -n "$users_file" ]; then
        transform_data "$users_file" "./transform/users_processed.csv"
        load_data "./transform/users_processed.csv" "users"
        rm -f "$users_file"
    fi
    
    # Change Data Capture for orders
    local orders_changes=$(change_data_capture "orders")
    if [ -n "$orders_changes" ]; then
        process_cdc_changes "$orders_changes"
        rm -f "$orders_changes"
    fi
}
```

## 8. Best Practices

### 8.1 ETL Script Template with Best Practices

```shell
#!/bin/bash
# etl_best_practices.sh

echo "=== ETL Script with Best Practices ==="

# Strict mode for better error handling
set -euo pipefail

# Configuration management
CONFIG_FILE="${CONFIG_FILE:-./etl_config.conf}"
LOG_LEVEL="${LOG_LEVEL:-INFO}"
BATCH_SIZE="${BATCH_SIZE:-1000}"

# Load configuration safely
load_config_safe() {
    if [ -f "$CONFIG_FILE" ]; then
        # Validate config file before sourcing
        if grep -q -E '^[a-zA-Z_][a-zA-Z0-9_]*=' "$CONFIG_FILE"; then
            source "$CONFIG_FILE"
        else
            log_message "ERROR" "Invalid configuration file format"
            exit 1
        fi
    fi
}

# Comprehensive logging
setup_logging() {
    local script_name=$(basename "$0" .sh)
    local log_file="./logs/${script_name}_$(date +%Y%m%d).log"
    mkdir -p "./logs"
    
    exec 3>&1 4>&2
    exec > >(tee -a "$log_file") 2>&1
}

# Robust error handling
handle_etl_error() {
    local exit_code=$?
    local command="$1"
    local line_no="$2"
    
    log_message "ERROR" "ETL failed: command='$command' line=$line_no exit_code=$exit_code"
    
    # Send notification
    send_notification "ETL Failure" "ETL job failed at $(date). Check logs for details."
    
    # Cleanup resources
    cleanup_resources
    
    exit $exit_code
}

# Resource cleanup
cleanup_resources() {
    log_message "INFO" "Cleaning up resources"
    # Remove temporary files
    rm -f /tmp/etl_*.csv
    # Close database connections
    # Release locks
}

# Data validation framework
validate_data() {
    local data_file="$1"
    local rules_file="$2"
    
    local error_count=0
    local warning_count=0
    
    # Check file existence and size
    if [ ! -f "$data_file" ]; then
        log_message "ERROR" "Data file not found: $data_file"
        return 1
    fi
    
    if [ ! -s "$data_file" ]; then
        log_message "WARNING" "Data file is empty: $data_file"
        return 2
    fi
    
    # Validate file format
    if ! file "$data_file" | grep -q "text"; then
        log_message "ERROR" "Invalid file format: $data_file"
        return 1
    fi
    
    # Record count validation
    local record_count=$(get_record_count "$data_file")
    if [ "$record_count" -eq 0 ]; then
        log_message "WARNING" "No data records found"
        ((warning_count++))
    fi
    
    # Field count consistency
    local expected_fields=$(awk -F, 'NR==1 {print NF; exit}' "$data_file")
    local inconsistent_records=$(awk -F, -v expected="$expected_fields" '
    NR>1 && NF != expected {print NR}
    ' "$data_file" | wc -l)
    
    if [ "$inconsistent_records" -gt 0 ]; then
        log_message "ERROR" "Found $inconsistent_records records with inconsistent field count"
        ((error_count++))
    fi
    
    if [ "$error_count" -eq 0 ]; then
        log_message "INFO" "Data validation passed: $record_count records"
        return 0
    else
        log_message "ERROR" "Data validation failed with $error_count errors, $warning_count warnings"
        return 1
    fi
}

# Performance monitoring
monitor_performance() {
    local phase="$1"
    local start_time="$2"
    
    local end_time=$(date +%s)
    local duration=$((end_time - start_time))
    
    log_message "PERF" "$phase completed in $duration seconds"
    
    # Log to performance metrics file
    echo "$(date),$phase,$duration" >> "./logs/performance_metrics.csv"
}

# Retry mechanism for unreliable operations
retry_operation() {
    local operation="$1"
    local max_attempts="${2:-3}"
    local delay="${3:-5}"
    
    local attempt=1
    while [ $attempt -le $max_attempts ]; do
        if $operation; then
            return 0
        else
            log_message "WARNING" "Operation failed (attempt $attempt/$max_attempts), retrying in ${delay}s..."
            sleep $delay
            ((attempt++))
        fi
    done
    
    log_message "ERROR" "Operation failed after $max_attempts attempts"
    return 1
}

# Main ETL process with best practices
main_etl() {
    local start_time=$(date +%s)
    
    # Set up error handling
    trap 'handle_etl_error "$BASH_COMMAND" "$LINENO"' ERR
    
    # Initialize
    setup_logging
    load_config_safe
    
    log_message "INFO" "Starting ETL process"
    
    # Execute ETL phases with monitoring
    local phase_start
    
    phase_start=$(date +%s)
    extract_data
    monitor_performance "EXTRACT" "$phase_start"
    
    phase_start=$(date +%s)
    transform_data
    monitor_performance "TRANSFORM" "$phase_start"
    
    phase_start=$(date +%s)
    load_data
    monitor_performance "LOAD" "$phase_start"
    
    local total_duration=$(( $(date +%s) - start_time ))
    log_message "INFO" "ETL process completed successfully in $total_duration seconds"
    
    # Send success notification
    send_notification "ETL Success" "ETL job completed successfully at $(date)"
}

# Placeholder functions
extract_data() { log_message "INFO" "Extracting data..."; sleep 1; }
transform_data() { log_message "INFO" "Transforming data..."; sleep 2; }
load_data() { log_message "INFO" "Loading data..."; sleep 1; }
send_notification() { echo "Notification: $1 - $2"; }
get_record_count() { echo $(( $(wc -l < "$1") - 1 )); }
log_message() { echo "$(date '+%Y-%m-%d %H:%M:%S') [$1] $2"; }

# Run the ETL process
main_etl "$@"
```

## Common ETL Patterns in Shell Scripting
- **File-based ETL:** CSV/JSON file processing with awk/sed
- **Database ETL:** Using command-line database clients
- **API ETL:** curl with JSON processing (jq)
- **Log ETL:** Processing log files with grep/awk
- **Incremental ETL:** Watermarking and change data capture

## When to Use Shell Scripting for ETL
- Simple file-based transformations
- Quick prototypes and proofs of concept
- System integration tasks
- Log file processing
- Batch processing of small to medium datasets