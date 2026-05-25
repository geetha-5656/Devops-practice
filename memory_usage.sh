#!/bin/bash
total=`free -m | awk 'NR==2 {print $2}'`
used=`free -m | awk 'NR==2 {print $3}'`
usage=`expr $used /* 100 / $total`
echo "memory usage  is $usage"
if [ $usage -gt 80 ]
then
	echo "Alert: Memory usage is high"
fi
