#!/usr/bin/env bash
BASTION="bastion"
SERVER="10.0.0.102"
ENDPOINT="/healthy"

 ssh "$BASTION" "curl -f http://10.0.0.102/healthy" > /dev/null

 if  [ $? -eq 0 ]; then
  echo "Web Server Is Healthy"
 else
  echo "Web Server Is Not reachable"
fi
