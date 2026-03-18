#!/bin/bash

# update
echo update...
sudo apt-get update -y
echo done!
echo 


# upgrade
echo upgrade...
# NEEDS FIXING! (asks for user input - search for "noninteractive")
sudo apt upgrade -y
echo done!
echo

# install nginx
echo install nginx...
# not needed to run app, but will need it later for reverse proxy
# NEEDS FIXING! (asks for user input - search for "noninteractive")
sudo apt-get install nginx -y
echo done!
echo

# download installation script for nodejs 20.x
echo download installation script for nodejs 20.x...
curl -sL https://deb.nodesource.com/setup_20.x -o nodesource_setup.sh
echo Done!
echo

# run installation script for nodejs 20.x
echo run installation script for nodejs 20.x...
# NEEDS FIXING! (asks for user input - search for "noninteractive")
sudo bash nodesource_setup.sh
echo done!
echo


# install nodejs v20.x
echo install nodejs v20.x...
# NEEDS FIXING! (asks for user input - search for "noninteractive")
sudo apt install nodejs -y
echo done!
echo 


# get app code

# run app