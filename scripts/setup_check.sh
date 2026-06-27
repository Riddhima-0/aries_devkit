#!/usr/bin/env bash

# 1. Header line
echo '------ SETUP CHECK ------'
echo ' '


# 2. Print: hostname, current user, OS version, date
echo "Hostname   : $(hostname)"
echo "User       : $USER"
echo "OS Version : $(uname -a)"
echo "Date       : $(date)"
echo " "

# 3. Tool check
echo '--- Tool Check ---'
for TOOL in git python3 pip3 ros2; do
	if command -v $TOOL &>/dev/null; then
		echo "    [OK]    $TOOL "
	else
		echo "    [MISSING]    $TOOL "
	fi
done
echo " "

# 4. Disk space check
echo '--- Disk Space ---'
FREE_SPACE_KB=$(df / | awk 'NR==2 {print $4}')
FREE_SPACE_GB=$((FREE_SPACE_KB / 1024 / 1024 ))
if [ $FREE_SPACE_GB -lt 5 ]; then
	echo' [LOW_DISK] less than 5GB free - clean up your workspace!'
else
	echo ' [OK] Disk space is sufficient.'
fi
echo ' '

# 5. Footer line
echo '------ CHECK COMPLETE ------'
