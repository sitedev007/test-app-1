#!/bin/bash


echo "Checking permissions for /usr/script..."
ls -lda /usr/script


#echo "Script contents:"
cp $MY_SCRIPT_FILE_PATH /tmp/deploy_script.sh

echo "Removing carriage returns from script file..."
dos2unix /tmp/deploy_script.sh

# run the script
bash /tmp/deploy_script.sh
