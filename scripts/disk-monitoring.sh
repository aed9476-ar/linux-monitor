#!/bin/bash

echo "Disk Monitoring Report"
echo "----------------------"

df -h

echo ""
echo "Disk Usage Warning:"
df -h | awk 'NR>1 {
    usage=$5
    gsub("%","",usage)
    if (usage >= 80) {
        print "WARNING: " $1 " is using " usage "%"
    }
}'

echo ""
echo "Disk monitoring completed."#!/bin/bash

echo "Disk Monitoring Report"
echo "----------------------"

df -h

echo "Disk monitoring completed."
