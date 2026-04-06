#!/usr/bin/env bash 
declare -A server_ips=(
 [web-1]="192.168.1.15"  [web-2]="192.168.1.14"  [web-3]="192.168.1.13" )

# loop in the servers
 for server in "${!server_ips[@]}"; do 

 echo "Server: $server --- IP: ${server_ips[$server]}"
done 

