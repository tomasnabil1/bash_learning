declare -A server_ips

# Add element with IPS 
server_ips[web-1]="192.168.1.15"
server_ips[web-2]="192.168.1.16"
server_ips[web-3]="192.168.1.13"

# You can Add A array in a single Line 
declare -A users=([Admin]="Thomas" [guest]="User_1" [guest]="User-2")

echo "Web-1 IP is: ${server_ips[web-1]}"
echo "The Admin of The Users is: ${users[Admin]}"


