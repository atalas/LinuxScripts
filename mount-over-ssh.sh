#!/bin/bash

# to unmount
# fusermount -u /mountpoint

#sshfs $user@$server: $HOME/Temp/$server -p $port
# -o IdentityFile=/path/to/privatekey

MOUNTPOINT=$HOME/Temp/$1

mkdir -p $MOUNTPOINT

if [ "$1" = "termux" ]
then
	sshfs username@000.000.000.000:/home/username $MOUNTPOINT -p 8022 \
		-o IdentityFile=$HOME/.ssh/cellphone.priv

elif [ "$1" = "work" ]
then
	sshfs user@work-server:/home/user $MOUNTPOINT -p 2044 \
		-o IdentityFile=$HOME/.ssh/work.priv

elif [ "$1" = "school" ]
then
	sshfs user@school.edu:/home/user $MOUNTPOINT

else
	echo ""
	echo " Unknown server or none given. Usage is:"
	echo "   mount-over-ssh [ssh server]"
	echo ""
	echo " termux, work, school"
	echo ""
	echo " Commands are case sensitive!"

	exit 0
fi
