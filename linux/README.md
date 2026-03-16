# Linux learning

- [Linux learning](#linux-learning)
  - [Why learn Linux](#why-learn-linux)
  - [What is Linux?](#what-is-linux)
  - [What is Bash?](#what-is-bash)
  - [What is a shell?](#what-is-a-shell)
  - [Shell commands](#shell-commands)
  - [Bash scripts, ngix](#bash-scripts-ngix)

<br> 

## Why learn Linux

* fast-growing 
* inexpensive (Red Hat Enterprise version of Linux does cost)
* flexible, scales (down) well
* often used in DevOps
* stable 

## What is Linux?

* A spinoff of Unix OS
* Unix used to be used on large mainframes
* Linux can be run on small or large computers now
* made up of kernel (core OS), plus libraries/utilities that rely on the kernel 
* many different distributions (Ubuntu being the most popular)
  

Check version of Linux (or OS name): `uname -a`

Check current used: `whoami` (ubuntu)


## What is Bash?

* Stands for Bourne Again Shell 
* most commonly used shell in Linux

## What is a shell?

* processes the commands that you put in the terminal window 


## Shell commands
* `ps`: shows the list of processes associated with the current terminal session (shows bash)


* `history`: check all the commands you've ran 
 (`history -c` to clear it)

* `ls -a` to see files + folders + hidden folders in cd
* `ls -la` for more detail + permissions

* Download from url:
  * `curl url --output file_name`: downloads the url content and saves as specified file name and type
  * alternative: `wget url -o file_name` (curl more powerful, can also be used for uploading)
  



* `mv [filename] [newfile]` (move/rename files) 

* `ls` (list files and folders) 

* `file [filename]` (identify file type) 

* `cp [filename] [new copied filename]` (copy files)

* `rm [filename]` (remove files) 

* `mkdir [dirname]` (make directories) 

* `rmdir [dirname]` (remove directories)

* `ls -l` (detailed list of files/folders) 

* `rm -r` (remove directories recursively) 

* `rm -d [dirname]` (remove empty directories)

* `rm -rf` (remove directory recursively with force) 

* `pwd` (print working directory)
  * /home/ubuntu
    * First slash - root dir
    * Middle slashes - separate directories

* `cd` (change directory, ran on its own moves to home dir)

* `cd ~` (tilde for home)


* `touch [filename]` (create empty file)

* `nano [filename]` (edit files in text editor, need 'w' permissions)

* `cat [filename]` (print file contents to screen) 



* `head -2 [filename.txt]` (show top 2 lines of a file)

* `tail -2 [filename]` (show bottom 2 lines of a file)

* `nl` (numbers lines in a file)

* `grep ` (search for keywords in files)
    * `cat [filename] | grep chicken` - pipe to combine commands

* `tree` (visualise directory structure - alternative to ls, needs installing)

* `(sudo) apt install [package]` (install packages, might need to update & upgrade first (see below) if it says 'Unable to loacte package')

* `sudo` (run command as superuser)

* `sudo apt update` (update package sources - checks for newer versions but doesn't upgade) 

* `sudo apt upgrade` (upgrade packages - risky one, might break things)
  * `sudo apt upgrade -y` - if asked any questions automatically say Yes


* `cd /` (root dir, different from /home)

    * `cd root` needs permission, run `sudo su` before
  
* `su` (switch user, used with sudo - gives su permissions to access root folder)

* `exit` (log out from superuser/root)


    * ubuntu@ip-172-31-29-128:/$ `cd`
  
    * ubuntu@ip-172-31-29-128:~$ 
    
    Here the /$ means we're in root and /~ means home dir


## Bash scripts, ngix

* `sudo apt update` 

* `sudo apt upgrade -y` 
* `sudo apt install nginx -y` 

* `systemctl status nginx` 

* `systemctl is-enabled nginx` 
* `sudo systemctl enable nginx`
*  `sudo systemctl restart nginx`
*  `systemctl stop nginx` 
*  `systemctl start nginx` 
*  `nano install_nginx.sh` 
*  `ls -l` 
*  `chmod +x install_nginx.sh` 
*  `./install_nginx.sh` 
*  `cat install_nginx.sh` 

---

* `install-nginx.sh` Bash script used in recording 

    #!/bin/bash 

    

    # update 

    sudo apt update -y 

    

    # upgrade 

    sudo apt upgrade -y 

    

    # install nginx 

    sudo apt install nginx -y 

    

    # restart nginx 

    sudo systemctl restart nginx 

    

    # enable nginx 

    sudo systemctl enable nginx 