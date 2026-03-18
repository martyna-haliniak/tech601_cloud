#!/bin/bash 

# purpose: install nginx on a fresh VM
# tested on: ubuntu 24.04 LTS

# update
sudo apt update

# upgrade
sudo apt upgrade -y

# install nginx
 sudo apt install nginx -y

    # check if installed with `systemctl status nginx`

# restart nginx - needed to apply changes
sudo systemctl restart nginx 


# enable nginx (allow it to start again when the VM starts up)
# already enabled after installation but can still run it
sudo systemctl enable nginx
