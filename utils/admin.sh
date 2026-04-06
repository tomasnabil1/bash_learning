#!/usr/bin/env bash 
USER_ID=$(id -u)
if [[ "$USER_ID" -ne 0 ]]; then
# ne check if the user id Not Zero Thats mean Not Root 
echo"Error: This Script must be run as root."
exit 1 
fi 
echo "Welcome, Adminstrator!"
