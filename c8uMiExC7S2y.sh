#!/bin/bash

# Function to backup a directory to a timestamped folder
backup_directory() {
    local source_dir="$1"
    local dest_base="$2"
    
    # Check if source directory is provided
    if [ -z "$source_dir" ]; then
        echo "Usage: $0 <source_directory> [destination_base_directory]"
        echo "Example: $0 /path/to/source /path/to/backup/location"
        exit 1
    fi
    
    # Set default destination if not provided
    if [ -z "$dest_base" ]; then
        dest_base="./backups"
    fi
    
    # Validate source directory exists
    if [ ! -d "$source_dir" ]; then
        echo "Error: Source directory '$source_dir' does not exist."
        exit 1
    fi
    
    # Create destination directory if it doesn't exist
    mkdir -p "$dest_base"
    
    # Generate timestamp for backup folder name
    timestamp=$(date +"%Y%m%d_%H%M%S")
    backup_name="backup_$(basename "$source_dir")_$timestamp"
    backup_path="$dest_base/$backup_name"
    
    # Create the backup directory
    mkdir -p "$backup_path"
    
    echo "Starting backup of '$source_dir' to '$backup_path'..."
    
    # Perform the backup using rsync for efficiency
    if command -v rsync >/dev/null 2>&1; then
        rsync -av --progress "$source_dir/" "$backup_path/" 
    else
        # Fallback to cp if rsync is not available
        cp -r "$source_dir"/* "$backup_path/" 2>/dev/null
        cp -r "$source_dir"/.[^.]* "$backup_path/" 2>/dev/null  # Include hidden files
    fi
    
    echo "Backup completed successfully at: $backup_path"
}

# Call the function with command line arguments
backup_directory "$1" "$2"