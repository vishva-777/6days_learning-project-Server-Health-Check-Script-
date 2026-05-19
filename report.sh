#!/bin/bash

logfile="Health_report.txt"

echo "=== Health check $(date) ===" >> $logfile

for folder in backup logs config
do

	if [ -d "$folder" ]
	then
		echo "$folder folder Ok" >> $logfile
	else
		eho "$filder missing creating" >> $logfile
		mkdir $folder
	fi
done

echo "Disk usage: $(df -h | grep '/$')" >> $logfile
echo "==============" >> $logfile

echo "Health check completed"
cat $logfile
