#!/usr/bin/env bash 
# 1. create the script print the actual Date 
today=$(date +"%Y-%m-%d")
backup_dir="/tmp/backup-$today"
source_file="/var/log/syslog"

# Checking if the directory is existing 
if [[ ! -d "$backup_dir" ]]; then 
  echo "Directory $backup_dir Not found. Creating..."
  mkdir "$backup_dir"
  echo  "Directory Created"
else
  echo " DIrectory $backup_dir already exists."
fi 

# Checking if source file is existing and if readable or NOT  
if [[ ! -f "$source_file" || ! -r "$source_file" ]]; then
echo "Error: Source file $source_file Not Found and isn't readable."
exit 1 
fi 
 
# Checking if source file are empty 
if [[ ! -s "$source_file" ]]; then 
echo "The Source File $source_file Are empty. Backing up anyway!"
fi 

cp "$source_file" "$backup_dir/syslog.bak"
echo "Backup of $source_file Completed Successfully to $backup_dir. "
