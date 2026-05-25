#!/bin/bash
usage=`df -h | awk 'NR==2 {print $5}' | cut -d "%" -f1`
echo " disk usage is $usage"
if [ $usage -gt 30 ]
then
	echo "Alert: the disk usage is cross 90%"
fi
