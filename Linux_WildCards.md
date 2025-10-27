# Wildcards in Shell: Comprehensive Guide

## 1. Introduction to Wildcards

**What are Wildcards?**
- Wildcards are special characters used for pattern matching
- Globbing is the process of expanding wildcard patterns into lists of files/directories
- Built into the shell - not part of individual commands
- Work with most file operations commands: ls, cp, mv, rm, find, etc.

### How Globbing Works

```shell
# Before globbing
ls *.txt

# After globbing (if files exist: file1.txt, file2.txt, notes.txt)
ls file1.txt file2.txt notes.txt
```

## 2. Basic Wildcards

### Asterisk * - Match Zero or More Characters

```shell
#!/bin/bash
# Create test files for examples
setup_test_files() {
    mkdir -p /tmp/wildcard_test
    cd /tmp/wildcard_test
    
    # Create various test files
    touch file1.txt file2.txt file3.doc file4.pdf
    touch archive.tar.gz backup.zip data.csv
    touch apple banana cherry date elderberry
    touch a1 a2 a3 b1 b2 c1 c2
    touch .hiddenfile config.conf README
    touch photo1.jpg photo2.png photo3.gif drawing.svg
    touch 2023-01-01.log 2023-01-02.log 2023-02-01.log
}

# Basic * examples
demonstrate_asterisk() {
    cd /tmp/wildcard_test
    
    echo "=== Asterisk (*) Examples ==="
    
    echo "1. All files:"
    ls *
    
    echo -e "\n2. All text files:"
    ls *.txt
    
    echo -e "\n3. Files starting with 'f':"
    ls f*
    
    echo -e "\n4. Files ending with '.txt':"
    ls *.txt
    
    echo -e "\n5. Files with 'file' in name:"
    ls *file*
    
    echo -e "\n6. All files with three-character extension:"
    ls *.???
}

setup_test_files
demonstrate_asterisk
```
o/p:
```text
=== Asterisk (*) Examples ===
1. All files:
a1  a2  a3  apple  archive.tar.gz  b1  b2  backup.zip  banana  c1  c2  cherry  config.conf  data.csv  date  elderberry  file1.txt  file2.txt  file3.doc  file4.pdf  photo1.jpg  photo2.png  photo3.gif  README

2. All text files:
file1.txt  file2.txt

3. Files starting with 'f':
file1.txt  file2.txt  file3.doc  file4.pdf

4. Files ending with '.txt':
file1.txt  file2.txt

5. Files with 'file' in name:
file1.txt  file2.txt  file3.doc  file4.pdf

6. All files with three-character extension:
file3.doc  file4.pdf  photo1.jpg  photo2.png  photo3.gif
```

### Question Mark ? - Match Exactly One Character

```shell
demonstrate_question_mark() {
    cd /tmp/wildcard_test
    
    echo "=== Question Mark (?) Examples ==="
    
    echo "1. Files with exactly 2 characters in name:"
    ls ??
    
    echo -e "\n2. Files starting with any character followed by '1':"
    ls ?1
    
    echo -e "\n3. Files with 3-character names starting with 'a':"
    ls a??
    
    echo -e "\n4. Files with single character + number:"
    ls ??
    
    echo -e "\n5. Files with pattern 'file?.txt':"
    ls file?.txt
}

demonstrate_question_mark
```
o/p:
```text
=== Question Mark (?) Examples ===
1. Files with exactly 2 characters in name:
a1  a2  a3  b1  b2  c1  c2

2. Files starting with any character followed by '1':
a1  b1  c1

3. Files with 3-character names starting with 'a':
a1  a2  a3

4. Files with single character + number:
a1  a2  a3  b1  b2  c1  c2

5. Files with pattern 'file?.txt':
file1.txt  file2.txt
```

## 3. Character Classes

### Basic Character Classes []

```shell
demonstrate_character_classes() {
    cd /tmp/wildcard_test
    
    echo "=== Character Classes [] Examples ==="
    
    echo "1. Files starting with a, b, or c:"
    ls [abc]*
    
    echo -e "\n2. Files starting with a vowel:"
    ls [aeiou]*
    
    echo -e "\n3. Files ending with 1, 2, or 3:"
    ls *[123]
    
    echo -e "\n4. Files with 'a' or 'e' as second character:"
    ls ?[ae]*
    
    echo -e "\n5. Specific pattern 'ca[nt]*':"
    # Create test files for this pattern
    touch can cant candy catch car cart
    ls ca[nt]*
}

demonstrate_character_classes
```
o/p:
```text
=== Character Classes [] Examples ===
1. Files starting with a, b, or c:
a1  a2  a3  apple  archive.tar.gz  b1  b2  backup.zip  banana  c1  c2  cherry  config.conf

2. Files starting with a vowel:
apple  elderberry

3. Files ending with 1, 2, or 3:
a1  a2  a3  b1  b2  c1  c2

4. Files with 'a' or 'e' as second character:
apple  banana  cherry  date  elderberry

5. Specific pattern 'ca[nt]*':
can  cant  candy  catch
```

### Negation in Character Classes [!]

```shell
demonstrate_negation_classes() {
    cd /tmp/wildcard_test
    
    echo "=== Negation Character Classes [!] Examples ==="
    
    echo "1. Files NOT starting with a, b, or c:"
    ls [!abc]*
    
    echo -e "\n2. Files NOT starting with a vowel:"
    ls [!aeiou]*
    
    echo -e "\n3. Files NOT ending with digit:"
    ls *[!0-9]
    
    echo -e "\n4. Files where second character is NOT a vowel:"
    ls ?[!aeiou]*
    
    echo -e "\n5. Files that don't start with 'file':"
    ls [!f]*
}

demonstrate_negation_classes
```
o/p:
```text
=== Negation Character Classes [!] Examples ===
1. Files NOT starting with a, b, or c:
date  elderberry  file1.txt  file2.txt  file3.doc  file4.pdf  photo1.jpg  photo2.png  photo3.gif  README

2. Files NOT starting with a vowel:
file1.txt  file2.txt  file3.doc  file4.pdf  photo1.jpg  photo2.png  photo3.gif  README

3. Files NOT ending with digit:
apple  archive.tar.gz  banana  backup.zip  cherry  config.conf  data.csv  date  elderberry  file1.txt  file2.txt  file3.doc  file4.pdf  photo1.jpg  photo2.png  photo3.gif  README

4. Files where second character is NOT a vowel:
a1  a2  a3  b1  b2  c1  c2

5. Files that don't start with 'file':
a1  a2  a3  apple  archive.tar.gz  b1  b2  backup.zip  banana  c1  c2  cherry  config.conf  data.csv  date  elderberry  photo1.jpg  photo2.png  photo3.gif  README
```

## 4. Ranges and Named Character Classes

### Ranges [a-z], [0-9]

```shell
demonstrate_ranges() {
    cd /tmp/wildcard_test
    
    echo "=== Range Examples ==="
    
    echo "1. Files starting with a-g:"
    ls [a-g]*
    
    echo -e "\n2. Files starting with numbers 1-3:"
    # Create number files
    touch 1first 2second 3third 4fourth 5fifth
    ls [1-3]*
    
    echo -e "\n3. Files with names containing digits:"
    ls *[0-9]*
    
    echo -e "\n4. Files with uppercase letters (if any):"
    # Create some uppercase files
    touch Apple Banana Cherry
    ls [A-Z]*
    
    echo -e "\n5. Mixed range example:"
    ls [a-c1-3]*
}

demonstrate_ranges
```
o/p:
```text
=== Range Examples ===
1. Files starting with a-g:
a1  a2  a3  apple  archive.tar.gz  b1  b2  backup.zip  banana  c1  c2  cherry  config.conf  data.csv  date  elderberry

2. Files starting with numbers 1-3:
1first  2second  3third

3. Files with names containing digits:
1first  2023-01-01.log  2023-01-02.log  2023-02-01.log  2second  3third  4fourth  5fifth  a1  a2  a3  b1  b2  c1  c2  file1.txt  file2.txt  photo1.jpg  photo2.png  photo3.gif

4. Files with uppercase letters (if any):
Apple  Banana  Cherry

5. Mixed range example:
1first  2second  3third  a1  a2  a3  apple  b1  b2  banana  c1  c2  cherry
```

### Named Character Classes

```shell
demonstrate_named_classes() {
    cd /tmp/wildcard_test
    
    echo "=== Named Character Classes Examples ==="
    
    echo "1. Alphabetic files ([:alpha:]):"
    ls [[:alpha:]]*
    
    echo -e "\n2. Alphanumeric files ([:alnum:]):"
    ls [[:alnum:]]*
    
    echo -e "\n3. Files starting with digits ([:digit:]):"
    ls [[:digit:]]*
    
    echo -e "\n4. Lowercase files ([:lower:]):"
    ls [[:lower:]]*
    
    echo -e "\n5. Files containing spaces ([:space:]):"
    # Create files with spaces
    touch "file with spaces.txt" "another file.doc"
    ls *[[:space:]]*
    
    echo -e "\n6. Uppercase files ([:upper:]):"
    ls [[:upper:]]*
    
    echo -e "\n7. Punctuation files ([:punct:]):"
    touch "file-with-dashes" "file_with_underscores"
    ls *[[:punct:]]*
}

demonstrate_named_classes
```
o/p:
```text
=== Named Character Classes Examples ===
1. Alphabetic files ([:alpha:]):
Apple  Banana  Cherry  apple  banana  cherry  date  elderberry

2. Alphanumeric files ([:alnum:]):
1first  2second  3third  4fourth  5fifth  Apple  Banana  Cherry  a1  a2  a3  apple  b1  b2  banana  c1  c2  cherry  date  elderberry

3. Files starting with digits ([:digit:]):
1first  2second  3third  4fourth  5fifth

4. Lowercase files ([:lower:]):
a1  a2  a3  apple  b1  b2  banana  c1  c2  cherry  date  elderberry

5. Files containing spaces ([:space:]):
another file.doc  file with spaces.txt

6. Uppercase files ([:upper:]):
Apple  Banana  Cherry

7. Punctuation files ([:punct:]):
file-with-dashes  file_with_underscores
```

## 5. Advanced Pattern Matching

### Escaping Special Characters

```shell
demonstrate_escaping() {
    cd /tmp/wildcard_test
    
    echo "=== Escaping Special Characters ==="
    
    # Create files with special characters in names
    touch "file?.txt" "file*.txt" "file[1].txt" "file-with-dash" "file_with_underscore"
    
    echo "1. Files ending with literal question mark:"
    ls *\?
    
    echo -e "\n2. Files with literal asterisk:"
    ls *\*
    
    echo -e "\n3. Files with literal brackets:"
    ls *\[*
    
    echo -e "\n4. Matching files with dashes (no escaping needed):"
    ls *-*
    
    echo -e "\n5. Matching files with underscores (no escaping needed):"
    ls *_*
}

demonstrate_escaping
```
o/p:
```text
=== Escaping Special Characters ===
1. Files ending with literal question mark:
file?.txt

2. Files with literal asterisk:
file*.txt

3. Files with literal brackets:
file[1].txt

4. Matching files with dashes (no escaping needed):
file-with-dash  file-with-dashes

5. Matching files with underscores (no escaping needed):
file_with_underscore  file_with_underscores
```

### Complex Pattern Combinations

```shell
demonstrate_complex_patterns() {
    cd /tmp/wildcard_test
    
    echo "=== Complex Pattern Combinations ==="
    
    # Create more structured test files
    touch project1-backup-2023.tar.gz project2-backup-2023.tar.gz
    touch project1-logs-2023-01.log project1-logs-2023-02.log
    touch project2-logs-2023-01.log project2-logs-2023-02.log
    touch user1-photo.jpg user2-photo.png user3-photo.gif
    touch admin1-profile.conf admin2-profile.conf user-profile.conf
    
    echo "1. Project backup files:"
    ls project*-backup-*.tar.gz
    
    echo -e "\n2. Log files for January 2023:"
    ls *-logs-2023-01.log
    
    echo -e "\n3. User photos (not admin):"
    ls user*-photo.*
    
    echo -e "\n4. Admin configuration files:"
    ls admin*-profile.conf
    
    echo -e "\n5. Files with version pattern:"
    # Create versioned files
    touch app-v1.0.0.tar.gz app-v1.1.0.tar.gz app-v2.0.0.tar.gz
    ls app-v[0-9].[0-9].[0-9].tar.gz
    
    echo -e "\n6. Mixed character classes:"
    ls [au]*-[bp]*.*
}

demonstrate_complex_patterns
```
o/p:
```text
=== Complex Pattern Combinations ===
1. Project backup files:
project1-backup-2023.tar.gz  project2-backup-2023.tar.gz

2. Log files for January 2023:
project1-logs-2023-01.log  project2-logs-2023-01.log

3. User photos (not admin):
user1-photo.jpg  user2-photo.png  user3-photo.gif

4. Admin configuration files:
admin1-profile.conf  admin2-profile.conf

5. Files with version pattern:
app-v1.0.0.tar.gz  app-v1.1.0.tar.gz  app-v2.0.0.tar.gz

6. Mixed character classes:
admin1-profile.conf  admin2-profile.conf  app-v1.0.0.tar.gz  app-v1.1.0.tar.gz  app-v2.0.0.tar.gz  user1-photo.jpg  user2-photo.png  user3-photo.gif
```

## 6. Using Wildcards in Scripts

### Basic Script Examples

```shell
#!/bin/bash
# wildcard_scripts.sh

setup_script_test() {
    mkdir -p /tmp/script_test
    cd /tmp/script_test
    
    # Create test directory structure
    mkdir -p /var/www-just-html /var/www-just-images
    touch /var/www/index.html /var/www/about.html /var/www/contact.html
    touch /var/www/style.css /var/www/script.js
    touch /var/www/logo.png /var/www/banner.jpg
}

# Example 1: Simple file operations
example_simple_operations() {
    echo "=== Example 1: Simple File Operations ==="
    
    cd /var/www
    
    echo "Copying all HTML files:"
    cp *.html /var/www-just-html/
    echo "HTML files in destination:"
    ls /var/www-just-html/
    
    echo -e "\nMoving all image files:"
    mv *.jpg *.png /var/www-just-images/ 2>/dev/null
    echo "Image files in destination:"
    ls /var/www-just-images/
}

# Example 2: With proper directory handling
example_with_cd() {
    echo -e "\n=== Example 2: Proper Directory Handling ==="
    
    # Method 1: Change directory first
    cd /var/www
    for FILE in *.html; do
        echo "Processing: $FILE"
        cp "$FILE" /var/www-just-html/
    done
    
    # Method 2: Use full paths in wildcard
    for FILE in /var/www/*.css; do
        echo "Processing: $FILE"
        cp "$FILE" /var/www-just-html/
    done
}

# Example 3: Archive operations
example_archive_operations() {
    echo -e "\n=== Example 3: Archive Operations ==="
    
    cd /tmp/script_test
    
    # Create test archive files
    touch backup-2023-01-01.tar.gz backup-2023-01-02.tar.gz
    touch backup-2023-02-01.tar.gz old-backup-2022-12-01.tar.gz
    
    echo "Current backup files:"
    ls backup-2023-*.tar.gz
    
    echo -e "\nMoving old backups to archive:"
    mkdir -p old-backups
    mv backup-2023-0[1-9]-*.tar.gz old-backups/ 2>/dev/null
    echo "Files in old-backups:"
    ls old-backups/
}

setup_script_test
example_simple_operations
example_with_cd
example_archive_operations
```

### Advanced Script Patterns

```shell
#!/bin/bash
# advanced_wildcard_scripts.sh

setup_advanced_test() {
    mkdir -p /tmp/advanced_test
    cd /tmp/advanced_test
    
    # Create complex test structure
    mkdir -p projects/{project1,project2,project3}
    touch projects/project1/{src,bin,doc}
    touch projects/project2/{src,bin,doc}
    touch projects/project3/{src,bin,doc}
    
    # Create various file types
    touch projects/project1/src/{main.c,utils.c,header.h}
    touch projects/project1/bin/{app,test}
    touch projects/project1/doc/{README.md,manual.txt}
    
    touch projects/project2/src/{app.py,config.py,test.py}
    touch projects/project2/bin/{runner,helper}
    touch projects/project2/doc/{guide.txt,api.md}
    
    # Create backup files
    touch backup-project1-2023-01-01.tar.gz
    touch backup-project2-2023-01-01.tar.gz
    touch backup-project1-2023-02-01.tar.gz
}

# Example 1: Recursive operations with find
example_recursive_operations() {
    echo "=== Example 1: Recursive File Operations ==="
    
    cd /tmp/advanced_test
    
    echo "All source files:"
    find projects -name "*.c" -o -name "*.py" -o -name "*.h"
    
    echo -e "\nAll documentation files:"
    find projects -name "*.md" -o -name "*.txt"
    
    echo -e "\nBackup files from January 2023:"
    find . -name "backup-*-2023-01-*.tar.gz"
}

# Example 2: Selective processing
example_selective_processing() {
    echo -e "\n=== Example 2: Selective Processing ==="
    
    cd /tmp/advanced_test
    
    # Process only specific project files
    for PROJECT_DIR in projects/project[12]; do
        echo "Processing: $PROJECT_DIR"
        
        # Copy all source files
        mkdir -p backup/$(basename $PROJECT_DIR)/src
        cp $PROJECT_DIR/src/* backup/$(basename $PROJECT_DIR)/src/ 2>/dev/null
        
        echo "Backed up source files from $(basename $PROJECT_DIR)"
    done
    
    echo -e "\nBackup structure:"
    tree backup/ || ls -la backup/
}

# Example 3: File type categorization
example_file_categorization() {
    echo -e "\n=== Example 3: File Type Categorization ==="
    
    cd /tmp/advanced_test
    
    mkdir -p categorized/{sources,docs,binaries,archives}
    
    # Categorize files
    echo "Categorizing source files..."
    find projects -name "*.[ch]" -exec cp {} categorized/sources/ \;
    find projects -name "*.py" -exec cp {} categorized/sources/ \;
    
    echo "Categorizing documentation..."
    find projects -name "*.md" -exec cp {} categorized/docs/ \;
    find projects -name "*.txt" -exec cp {} categorized/docs/ \;
    
    echo "Categorizing binaries..."
    find projects -name "*" -type f -executable -exec cp {} categorized/binaries/ \;
    
    echo "Categorizing archives..."
    cp backup-*.tar.gz categorized/archives/
    
    echo -e "\nCategorized files:"
    for category in categorized/*; do
        echo "$(basename $category): $(ls $category | wc -l) files"
    done
}

# Example 4: Safe file deletion
example_safe_deletion() {
    echo -e "\n=== Example 4: Safe File Deletion ==="
    
    cd /tmp/advanced_test
    
    # Create temporary files
    touch temp1.tmp temp2.tmp temp-backup.tmp
    touch cache.file session.data
    
    echo "Files before cleanup:"
    ls *.tmp *.cache *.data 2>/dev/null || echo "No temporary files found"
    
    # Safe deletion with confirmation
    echo -e "\nCleaning temporary files..."
    for FILE in *.tmp *.cache *.data; do
        if [ -f "$FILE" ]; then
            echo "Removing: $FILE"
            rm "$FILE"
        fi
    done
    
    echo "Files after cleanup:"
    ls *.tmp *.cache *.data 2>/dev/null || echo "No temporary files remaining"
}

setup_advanced_test
example_recursive_operations
example_selective_processing
example_file_categorization
example_safe_deletion
```

## 7. Real-world Use Cases

```shell
#!/bin/bash
# practical_examples.sh

setup_practical_test() {
    mkdir -p /tmp/practical_test
    cd /tmp/practical_test
    
    # Create realistic file structure
    mkdir -p website/{css,js,images,downloads}
    touch website/index.html website/about.html website/contact.html
    touch website/css/style.css website/css/theme.css
    touch website/js/app.js website/js/utils.js
    touch website/images/logo.png website/images/banner.jpg
    touch website/images/photo1.jpg website/images/photo2.jpg
    
    # Create log files
    touch access.log error.log
    touch app-2023-01-01.log app-2023-01-02.log
    touch system-2023-01-01.log system-2023-01-02.log
    
    # Create configuration files
    touch app.conf database.conf network.conf
    touch backup-app-2023-01-01.tar.gz backup-db-2023-01-01.sql.gz
}

# Example 1: Website deployment
example_website_deployment() {
    echo "=== Example 1: Website Deployment ==="
    
    cd /tmp/practical_test/website
    
    echo "Deploying static assets:"
    
    # Copy all HTML files
    echo "HTML files:"
    cp *.html /tmp/deploy/ 2>/dev/null && ls /tmp/deploy/*.html
    
    # Copy all CSS files
    echo -e "\nCSS files:"
    cp css/*.css /tmp/deploy/css/ 2>/dev/null && ls /tmp/deploy/css/
    
    # Copy all JavaScript files
    echo -e "\nJavaScript files:"
    cp js/*.js /tmp/deploy/js/ 2>/dev/null && ls /tmp/deploy/js/
    
    # Copy specific image types
    echo -e "\nImage files:"
    cp images/*.jpg images/*.png /tmp/deploy/images/ 2>/dev/null
    ls /tmp/deploy/images/
}

# Example 2: Log rotation
example_log_rotation() {
    echo -e "\n=== Example 2: Log Rotation ==="
    
    cd /tmp/practical_test
    
    mkdir -p logs/archived
    
    echo "Current log files:"
    ls *.log
    
    echo -e "\nArchiving app logs:"
    for LOGFILE in app-*.log; do
        if [ -f "$LOGFILE" ]; then
            echo "Archiving: $LOGFILE"
            gzip "$LOGFILE"
            mv "$LOGFILE.gz" logs/archived/
        fi
    done
    
    echo -e "\nRemaining log files:"
    ls *.log
}

# Example 3: Backup management
example_backup_management() {
    echo -e "\n=== Example 3: Backup Management ==="
    
    cd /tmp/practical_test
    
    mkdir -p backups/{daily,weekly,monthly}
    
    echo "Organizing backup files:"
    
    # Daily backups (from current month)
    mv backup-*-2023-01-*.tar.gz backups/daily/ 2>/dev/null
    echo "Daily backups: $(ls backups/daily/ | wc -l) files"
    
    # Configuration backups
    mv *.conf backups/ 2>/dev/null
    echo "Configuration files: $(ls backups/*.conf 2>/dev/null | wc -l) files"
}

# Example 4: File cleanup by pattern
example_file_cleanup() {
    echo -e "\n=== Example 4: File Cleanup ==="
    
    cd /tmp/practical_test
    
    # Create temporary files
    touch temp_file1 temp_file2 .temp_hidden
    touch cache_data.tmp session_store.tmp
    
    echo "Files before cleanup:"
    ls -la | grep -E "(temp|cache|session)"
    
    echo -e "\nCleaning temporary files:"
    rm -f temp* cache* session* .temp*
    
    echo "Files after cleanup:"
    ls -la | grep -E "(temp|cache|session)" || echo "No temporary files found"
}

# Example 5: Batch file processing
example_batch_processing() {
    echo -e "\n=== Example 5: Batch File Processing ==="
    
    cd /tmp/practical_test
    
    # Create sample data files
    touch data1.csv data2.csv data3.csv
    touch report1.txt report2.txt
    
    echo "Processing data files:"
    for CSV_FILE in *.csv; do
        if [ -f "$CSV_FILE" ]; then
            echo "Processing: $CSV_FILE"
            # Simulate processing
            mv "$CSV_FILE" "processed_$CSV_FILE"
        fi
    done
    
    echo -e "\nGenerating reports:"
    for REPORT in report*.txt; do
        if [ -f "$REPORT" ]; then
            echo "Generating from: $REPORT"
            # Simulate report generation
            touch "summary_$REPORT"
        fi
    done
    
    echo -e "\nFinal files:"
    ls -1 processed_* summary_* 2>/dev/null || echo "No processed files"
}

mkdir -p /tmp/deploy/{css,js,images}
setup_practical_test
example_website_deployment
example_log_rotation
example_backup_management
example_file_cleanup
example_batch_processing
```

## 8. Common Pitfalls and Best Practices

### Common Mistakes and Solutions

```shell
#!/bin/bash
# pitfalls_and_solutions.sh

demonstrate_pitfalls() {
    echo "=== Common Wildcard Pitfalls and Solutions ==="
    
    mkdir -p /tmp/pitfalls_test
    cd /tmp/pitfalls_test
    
    # Create test files
    touch "file with spaces.txt" "normal_file.txt"
    touch "file1" "file2" "file10"
    
    # Pitfall 1: Spaces in filenames
    echo "1. Pitfall: Spaces in filenames"
    echo "   Wrong:"
    for file in *.txt; do
        echo "Processing: $file"
    done
    
    echo -e "   Correct:"
    for file in *.txt; do
        echo "Processing: '$file'"
    done
    
    # Pitfall 2: No files match pattern
    echo -e "\n2. Pitfall: No matching files"
    echo "   Wrong (might cause errors):"
    echo "   rm *.nonexistent  # Could remove wrong files if pattern expands to '*'"
    
    echo "   Correct:"
    echo "   shopt -s nullglob  # Prevents * from matching when no files exist"
    shopt -s nullglob
    for file in *.nonexistent; do
        echo "This won't execute if no files match"
    done
    shopt -u nullglob
    
    # Pitfall 3: Hidden files
    echo -e "\n3. Pitfall: Hidden files not included"
    touch ".hidden_file"
    echo "   * doesn't match .hidden_file"
    echo "   Solution: Use .* for hidden files (but be careful!)"
    
    # Pitfall 4: Number sorting
    echo -e "\n4. Pitfall: Number sorting in wildcards"
    echo "   file* expands to: file1, file10, file2 (lexical order)"
    echo "   Solution: Use proper sorting if numerical order matters"
    ls file* | sort -V
}

best_practices() {
    echo -e "\n=== Best Practices ==="
    
    cd /tmp/pitfalls_test
    
    # Practice 1: Always quote variables when possible
    echo "1. Always quote variables:"
    for file in *; do
        cp "$file" "/tmp/backup/$file"  # Good
        # cp $file /tmp/backup/$file    # Bad for files with spaces
    done
    
    # Practice 2: Check if files exist
    echo -e "\n2. Check if files exist before processing:"
    files=(*.txt)
    if [ ${#files[@]} -gt 0 ]; then
        echo "Found ${#files[@]} text files"
    else
        echo "No text files found"
    fi
    
    # Practice 3: Use find for complex recursive operations
    echo -e "\n3. Use find for complex patterns:"
    find . -name "*.txt" -type f -exec echo "Found: {}" \;
    
    # Practice 4: Test patterns with echo first
    echo -e "\n4. Test patterns before executing:"
    echo "Files that would be deleted:"
    echo rm -v *.tmp
    # Actually execute only when sure:
    # rm -v *.tmp
    
    # Practice 5: Use extended globbing for complex patterns
    echo -e "\n5. Use extended globbing:"
    shopt -s extglob
    echo "All files except .txt:"
    echo !(*.txt)
    shopt -u extglob
}

safety_checks() {
    echo -e "\n=== Safety Checks ==="
    
    cd /tmp/pitfalls_test
    
    # Safety check 1: Dry run option
    dry_run() {
        local pattern=$1
        echo "DRY RUN - Would affect:"
        ls $pattern 2>/dev/null || echo "No files matching: $pattern"
    }
    
    # Safety check 2: Confirmation
    confirm_action() {
        local pattern=$1
        local action=$2
        
        echo "Files to $action:"
        ls $pattern 2>/dev/null
        
        read -p "Proceed? (y/n): " -n 1 -r
        echo
        if [[ $REPLY =~ ^[Yy]$ ]]; then
            $action $pattern
        else
            echo "Action cancelled"
        fi
    }
    
    # Safety check 3: Backup before destructive operations
    safe_remove() {
        local pattern=$1
        local backup_dir="/tmp/backup_$(date +%s)"
        
        mkdir -p "$backup_dir"
        for file in $pattern; do
            if [ -f "$file" ]; then
                cp "$file" "$backup_dir/"
                echo "Backed up: $file"
            fi
        done
        
        echo "Backup created in: $backup_dir"
        # Now safe to remove
        rm $pattern
    }
    
    echo "Safety functions defined - use these in production scripts"
}

demonstrate_pitfalls
best_practices
safety_checks

# Cleanup
rm -rf /tmp/pitfalls_test
```

### Extended Globbing (Advanced Feature)

```shell
#!/bin/bash
# extended_globbing.sh

demonstrate_extended_globbing() {
    echo "=== Extended Globbing ==="
    
    # Enable extended globbing
    shopt -s extglob
    
    mkdir -p /tmp/extended_test
    cd /tmp/extended_test
    
    # Create test files
    touch file1.txt file2.txt file3.doc file4.pdf
    touch script.sh program.py data.csv
    touch backup-2023-01-01.tar.gz backup-2023-01-02.tar.gz
    
    echo "Extended globbing patterns:"
    
    echo "1. Multiple patterns: +(pattern1|pattern2)"
    ls *.+(txt|doc)
    
    echo -e "\n2. Zero or one occurrence: ?(pattern)"
    ls backup-2023-01-?(01).tar.gz
    
    echo -e "\n3. Zero or more occurrences: *(pattern)"
    ls *-2023-01-*(01).tar.gz
    
    echo -e "\n4. One or more occurrences: +(pattern)"
    ls *-2023-+(01-02).tar.gz
    
    echo -e "\n5. Exactly one occurrence: @(pattern)"
    ls *-2023-01-@(01|02).tar.gz
    
    echo -e "\n6. Not pattern: !(pattern)"
    ls !(*.txt)
    
    echo -e "\n7. Complex pattern:"
    ls *-2023-@(01|02)-@(01|02).@(tar.gz|zip)
    
    # Disable extended globbing
    shopt -u extglob
}

demonstrate_extended_globbing
```