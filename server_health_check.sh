#!/usr/bin/env bash
#
# server_health_check.sh
#
# A DevOps capstone project script to check the health
# of multiple remote servers via ssh.
#
# Usage: ./server_health_check.sh -f <server_list_file> -u <remote_user>
#
# --- Part 1: "strict Mode" ---
# set -e: exit immediately if any command fails
# set -u: exit if an undefined variable is used
# set -o: pipefail: if any command in a pipline fails, treat the whole pipline as failed
set -euo pipefail
# --- Global Constants ---
# we use uppercase names by convention for constants
LOG_FILE=$(mktemp  /tmp/server_health.XXXXXXXXX)
readonly LOG_FILE
# 'readonly' means this value cannot be changed
# --- Function Definations ---
# log an information message to both screen and log file
log_info(){
echo "[INFO] $1" | tee -a "$LOG_FILE"
}
#
# Log an error message to stdrr and to the log file
log_error(){
echo "[ERROR] $1" | tee -a "$LOG_FILE" >&2
}
#
# Print the Script Usage
print_usage(){
 echo "Usage: $0 -f <server_list_file> -u <remote_user>"
 echo " -f: Path to file containing a list of servers (one per line)."
 echo " -u: the remote SSH user to connect as."
 echo " -h: Display this help message."
}
#
cleanup(){
 echo "Cleaning up temporary log file: $LOG_FILE"
 rm -f "$LOG_FILE"
}

# Trap is the "hook". we tell it:
# "whenever this script exitst for any reason (EXIT)
# or receives INT/TERM signals, call the cleanup function."
trap cleanup EXIT INT TERM
echo "Scripted Started. log file Created at: $LOG_FILE"



# This function performs the actual health check on a remote server

check_server(){
local server="$1"
local user="$2"

   log_info "--- Checking Server: $server ----"
# Use an SSH here-document to send a batch of commands in one connection
  ssh -n -o ConnectTimeout=5 "${user}@${server}" << 'EOF'
    # 1. Uptime Check
 echo "--- System Uptime ---"
uptime
    #2. Disk Check (Root partition)
 echo "--- Disk Usage (Root /) ---"
    #3. Memory Check 
 echo "--- Memory Usage ---"
 free -m | awk 'NR==2 {
 printf "Used: %sMB / Total: %sMB ($.2f%%)\n", $3, $2, ($3/$2)*100
}'
EOF

log_info "--- Finshed Check: $server  ---"
}

# Main Function: Core logic of the script
main(){
 local server_file=""
 local remote_user=""
  # --- Argument Parsing (Using getopts) ---
 while getopts ":f:u:h" opt; do
  case "$opt" in
  f)
    server_file="$OPTARG"
  ;;
  u)
  remote_user="$OPTARG"
  ;;
  h)
  print_usage
  exit 0
  ;;
  \?) #invalid flag
  log_error "Invalid option: -$OPTARG"
  print_usage
  ;;
 :) #Missing value for a flag
    log_error "Option -$OPTARG requires an argument."
    print_usage
    exit 1
    ;;
  esac
done

#
# --- Input Vaidation ---
 if [[ -z "$server_file" || -z "$remote_user" ]]; then
  log_error "Missing required Arguments."
  print_usage
 exit 1
 fi

 if [[ ! -f "$server_file" ]]; then
  log_error "Server file not found: $server_file"
  exit 1
 fi
# Define an empty array to hold the servers
 declare -a servers=()
# Read the server File line by line
 while IFS= read -r line ; do
# Skip empty lines and comment lines
if [[ -z "$line" || "$line" == \#* ]]; then
 continue
 fi
# Add the server to the array
servers+=("$line")
done < "$server_file"
#Check the Server if be Empty 
if [[ "${#servers[@]}" -eq 0 ]]; then
 log_error "No Server found in $server_file. Exiting..."
 exit 1
fi
  log_info "Found ${#servers[@]} servers to check. Starting..."
#
#
#
 log_info "Congratualtion vaild. Starting health Checks..."

# Add health check logic here
log_info "Found ${#servers[@]} servers to check. Starting..."
# --- Script Entry Point ---
# Call main with all script arguments
 # (after reading the servers into the array)

 # Loop through the array
 for server_host in "${servers[@]}"; do
  check_server "$server_host" "$remote_user"
 done
 log_info "All checks Completed."
}
# --- Execution ---
main "$@"
