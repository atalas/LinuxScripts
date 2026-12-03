#!/bin/sh
tdir='/home/username/Temp' 

sudo mount tmpfs $tdir -t tmpfs -o size=4G

sudo chown -R username:usergroup $tdir
sudo chmod -R go-rwx $tdir

