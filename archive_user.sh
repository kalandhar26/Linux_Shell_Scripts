#!/bin/bash
# archive_user.sh

echo "Executing script: $0"

if [ $# -eq 0 ]; then
    echo "Error: No users specified"
    echo "Usage: $0 username1 [username2 ...]"
    exit 1
fi

for USER in "$@"; do
    echo "Archiving user: $USER"

    # Lock the account
    sudo passwd -l "$USER"

    # Create archive of home directory
    sudo tar czf /archives/"${USER}".tar.gz /home/"${USER}" 2>/dev/null

    if [ $? -eq 0 ]; then
        echo "Successfully archived $USER"
    else
        echo "Failed to archive $USER"
    fi
done