#!/usr/bin/env bash 
read -p " Enter Your Name " user_name
if [[ -z "$user_name" ]] ; then 
echo "Error: Name cannot be Empty. Exiting."
exit 1 
fi
echo "Welcome, $user_name!"
