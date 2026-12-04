#!/bin/bash

if [ -z "$1" ]; then
    echo "Usage: ./sweeper.sh <subnet-prefix>"
    echo "Example: ./sweeper.sh 192.168.1"
    exit 1
fi

SUBNET=$1

for i in {1..254}; do
    (
        if ping -c 1 -W 1 $SUBNET.$i &> /dev/null; then
            echo "$SUBNET.$i is UP"
        fi
    ) &
done
wait
