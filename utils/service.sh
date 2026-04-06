#!/usr/bin/env bash 
ACTION="$1"

# Checking if the User Provided An Action 
if [[ -z "$ACTION" ]]; then 
echo "Error: No Action Provided"
echo "Usage: $0 [start | stop | restart]"
exit 1 
fi 

# Casing Action 
case "$ACTION" in
   start)
      echo "Starting the Services..."
    ;;
   stop)
      echo "Stoping the Services..."
    ;; 
   restart)
     echo "restarting the Services..."
   ;;   
   *)
   echo "Error: Unknown Action '$ACTION'."
   echo "Usage: $0 [Start | Stop | Restart]"
   exit 1 
    ;; 
 esac 

echo "Done!"
