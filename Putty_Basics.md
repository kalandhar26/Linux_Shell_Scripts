# PUTTY Basics

- Putty is a terminal emulator
- It allows you to connect to a remote Linux server (via SSH) from a windows machine.
- Once connected, you can run shell commands and scripts just like a normal linux terminal.

# How to run .sh script in PUTTY

## Step 1 : Connect to Linux Server

1. Open putty
2. Enter your IP address or hostname under HOST NAME or IP address
3. Choose Port (usually 22) abd connection type: SSH
4. Click Open
5. Enter your username and password when prompted.

## Step 2: Go to Script Directory

- Use the cd (change directory) command

```shell
cd /path/to/your/script
```

- Example

```shell
cd /home/ubuntu/scripts
```

## Step 3: Check the Script Permissions

- List files with permissions

```shell
ls -l
```

- If your script shows something like: It means its not executable

```shell
-re-r--r-- 1 user user 1200 Oct 28 10:15 testscript.sh
```

## Step 4: Make the script Executable

- use below command to make it executable

```shell
chmod +x testscript.sh
```

- Now check again with

```shell
ls -l
```

- It should show

```shell
-rwxr-xr-x 1 user user 1200 Oct 28 10:15 testscript.sh
```

## Step 5: Execute the Script

- Now yoy can run using any of these below methods

```shell
./testscript.sh
```

- or explicitly using bash

```shell
bash testscript.sh
```

- or using sh

```shell
sh testscript.sh
```

## Common Daily Linux Commands

# 🧭 Linux Command Reference

| Command                                | Description                             | Example                             |
|----------------------------------------|-----------------------------------------|-------------------------------------|
| **Navigation & Directories**           |                                         |                                     |
| pwd                                    | Print current directory                 | `pwd`                               |
| ls                                     | List files and folders                  | `ls -l`                             |
| cd                                     | Change directory                        | `cd /var/log`                       |
| mkdir                                  | Create new directory                    | `mkdir new_folder`                  |
| rmdir                                  | Remove empty directory                  | `rmdir old_folder`                  |
| tree                                   | Show directory structure (if installed) | `tree /home/user`                   |
| **File Management**                    |                                         |                                     |
| cp                                     | Copy files                              | `cp file1.txt /tmp/`                |
| mv                                     | Move or rename files                    | `mv file1.txt old_file.txt`         |
| rm                                     | Remove files                            | `rm file1.txt`                      |
| touch                                  | Create an empty file                    | `touch newfile.txt`                 |
| cat                                    | View file contents                      | `cat file1.txt`                     |
| more                                   | View file content (paged)               | `more file1.txt`                    |
| less                                   | View file content with navigation       | `less logfile.log`                  |
| head                                   | View first 10 lines of file             | `head -n 10 logfile.log`            |
| tail                                   | View last 10 lines of file              | `tail -n 10 logfile.log`            |
| tail -f                                | Follow live log updates                 | `tail -f /var/log/syslog`           |
| nano                                   | Edit file in terminal                   | `nano file1.txt`                    |
| vi / vim                               | Edit file using vi editor               | `vi file1.txt`                      |
| **Search & Filters**                   |                                         |                                     |
| grep                                   | Search text in files                    | `grep "error" logfile.log`          |
| grep -i                                | Case-insensitive search                 | `grep -i "error" logfile.log`       |
| grep -r                                | Search recursively                      | `grep -r "error" /var/log`          |
| find                                   | Find files and directories              | `find / -name file.txt`             |
| locate                                 | Quickly find files (index-based)        | `locate file.txt`                   |
| which                                  | Show path of an executable              | `which python3`                     |
| **System Information**                 |                                         |                                     |
| uname -a                               | Show system info                        | `uname -a`                          |
| hostname                               | Show system hostname                    | `hostname`                          |
| uptime                                 | Show system uptime                      | `uptime`                            |
| date                                   | Display current date and time           | `date`                              |
| cal                                    | Display calendar                        | `cal`                               |
| whoami                                 | Display current username                | `whoami`                            |
| history                                | Show command history                    | `history`                           |
| clear                                  | Clear terminal screen                   | `clear`                             |
| **Disk & Filesystem**                  |                                         |                                     |
| df -h                                  | Show disk usage (human readable)        | `df -h`                             |
| du -sh                                 | Show directory size summary             | `du -sh /var/log`                   |
| mount                                  | Show mounted filesystems                | `mount`                             |
| umount                                 | Unmount a filesystem                    | `umount /mnt/usb`                   |
| **Process Management**                 |                                         |                                     |
| top                                    | Show running processes                  | `top`                               |
| htop                                   | Interactive process viewer              | `htop`                              |
| ps -ef                                 | List all processes                      | `ps -ef`                            |
| kill                                   | Terminate a process                     | `kill 1234`                         |
| kill -9                                | Force kill a process                    | `kill -9 1234`                      |
| pkill                                  | Kill by process name                    | `pkill firefox`                     |
| free -h                                | Show memory usage                       | `free -h`                           |
| **User & Permission Management**       |                                         |                                     |
| chmod                                  | Change file permissions                 | `chmod 755 script.sh`               |
| chown                                  | Change file ownership                   | `chown user:user file.txt`          |
| useradd                                | Add new user                            | `sudo useradd newuser`              |
| passwd                                 | Change user password                    | `passwd newuser`                    |
| who                                    | Show who is logged in                   | `who`                               |
| su                                     | Switch user                             | `su - username`                     |
| sudo                                   | Execute command as superuser            | `sudo apt update`                   |
| **Networking Commands**                |                                         |                                     |
| ping                                   | Test network connectivity               | `ping google.com`                   |
| ifconfig                               | Show network interfaces                 | `ifconfig`                          |
| ip addr                                | Show IP addresses                       | `ip addr show`                      |
| netstat -tulnp                         | Show listening ports                    | `netstat -tulnp`                    |
| ss -tuln                               | Show open sockets                       | `ss -tuln`                          |
| curl                                   | Fetch data from URL                     | `curl https://example.com`          |
| wget                                   | Download files                          | `wget https://example.com/file.zip` |
| scp                                    | Copy files to/from remote               | `scp file.txt user@host:/tmp/`      |
| sftp                                   | Secure file transfer                    | `sftp user@host`                    |
| ssh                                    | Login to remote machine                 | `ssh user@hostname`                 |
| traceroute                             | Trace network route                     | `traceroute google.com`             |
| **Package Management (Debian/Ubuntu)** |                                         |                                     |
| apt update                             | Update package list                     | `sudo apt update`                   |
| apt upgrade                            | Upgrade all packages                    | `sudo apt upgrade`                  |
| apt install                            | Install a package                       | `sudo apt install nginx`            |
| apt remove                             | Remove a package                        | `sudo apt remove nginx`             |
| apt list --installed                   | List installed packages                 | `apt list --installed`              |
| **Compression & Archives**             |                                         |                                     |
| tar -cvf                               | Create tar archive                      | `tar -cvf archive.tar folder/`      |
| tar -xvf                               | Extract tar archive                     | `tar -xvf archive.tar`              |
| gzip                                   | Compress file                           | `gzip file.txt`                     |
| gunzip                                 | Decompress file                         | `gunzip file.txt.gz`                |
| zip                                    | Create zip file                         | `zip archive.zip file1 file2`       |
| unzip                                  | Extract zip file                        | `unzip archive.zip`                 |
| **System Control**                     |                                         |                                     |
| shutdown -h now                        | Shutdown immediately                    | `sudo shutdown -h now`              |
| reboot                                 | Reboot the system                       | `sudo reboot`                       |
| systemctl status                       | Check service status                    | `systemctl status nginx`            |
| systemctl start                        | Start a service                         | `sudo systemctl start nginx`        |
| systemctl stop                         | Stop a service                          | `sudo systemctl stop nginx`         |
| systemctl restart                      | Restart a service                       | `sudo systemctl restart nginx`      |
| **Miscellaneous**                      |                                         |                                     |
| echo                                   | Display a message                       | `echo "Hello World"`                |
| export                                 | Set environment variable                | `export PATH=$PATH:/new/path`       |
| env                                    | Show environment variables              | `env`                               |
| crontab -e                             | Edit scheduled tasks                    | `crontab -e`                        |
| man                                    | Show command manual                     | `man ls`                            |
| alias                                  | Create command shortcut                 | `alias ll='ls -la'`                 |
| unalias                                | Remove alias                            | `unalias ll`                        |
| exit                                   | Logout from session                     | `exit`                              |


