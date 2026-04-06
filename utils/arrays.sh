#!/usr/bin/env bash 
servers=("web_1" "web_2" "db-1" "monitoring")
echo "The First server is: ${servers}"
echo "The Second server is: ${servers[1]}"
echo "The Third server is: ${servers[2]}"
echo "Total Servers: ${#servers[@]}"
servers+=("New_Server_04")
echo "Total Servers is: ${#servers[@]}"
echo "The New Server Was Added is: ${servers[4]}"
