#!/bin/bash
#This script backs up a directory of your choice


echo "Usage is $0 <directory to back up?--\c>"
read ANS

echo "Performing backup....."
sleep 3
FILE='echo $ANS | sed s#/#-#g'
DATE='date +%F'
tar -zcvf ~/backup-$FILE-$DATE.tar.gz $ANS
echo "Backup performed to ~/backup-$FILE-$DATE.tar.gz"

