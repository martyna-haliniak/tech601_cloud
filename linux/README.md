# Linux learning

- [Linux learning](#linux-learning)
  - [Why learn Linux](#why-learn-linux)
  - [What is Linux?](#what-is-linux)
  - [What is Bash?](#what-is-bash)
  - [What is a shell?](#what-is-a-shell)
  - [Shell commands](#shell-commands)
  - [Bash scripts: installing nginx](#bash-scripts-installing-nginx)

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


## Bash scripts: installing nginx

* `sudo apt update` 

* `sudo apt upgrade -y` 
* `sudo apt install nginx -y` 

* `systemctl status nginx` - check if nginx was installed (enabled and running)

  * To ckeck from the VM instance page, copy public IP address and paste into new tab. Clicking on it won't work as it automatically opens a https link instead of http.
  
* `systemctl is-enabled nginx` - check if enabled (sometimes done automatically when installing)
* `sudo systemctl enable nginx` - enables nginx (sometimes won't automatically be enabled after intallation)
  
*  `sudo systemctl restart nginx` - stops and starts it (might be needed if e.g. config gets changed)
*  `sudo systemctl stop nginx` - stops it, check if says inactive in the output
*  `sudo systemctl start nginx` - starts it
*  `nano install_nginx.sh` - copy .sh file content into new file in linux
*  `ls -l` - check permissions for install_nginx.sh to be able to run the script ('x' might be missing)
*  `chmod +x install_nginx.sh` - add execute (x) permissions if missing 
*  `./install_nginx.sh` - run script ( path needs to be specified, if script file name doesn't complete it means 'x' permissions are missing)
  
*  `cat install_nginx.sh` - view script


  
Bash script:

```sh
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
```


---
1. printenv: Used to display all environment variables. 0:31

2. echo: Used to print variable values to the screen (e.g., `echo $MYNAME`). 5:59

3. export: Used to set environment variables (e.g., `export MYNAME=ramon`). 7:52

4. unset: Used to clear an environment variable. 13:05

5. nano .bashrc: Used to edit the `.bashrc` file. 18:23

6. source .bashrc: Used to reload the `.bashrc` file. 20:45

Code Pasted into Files

7. .bashrc file:

8. `export MYNAME="Ramon is persistent"` was added to the bottom of `.bashrc` to make the environment variable persistent. 19:14

--- 

Notes taken in the recording

What is process?

· A program that is been loaded into RAM and currently being processed by the CPU

· Although it looks like many processes are running concurrently (at the same time), a single-core CPU can only run one process at a time

· Because Linux quickly switches between the running processes, it appears like they many processes are being run concurrently

· multi-core CPUs can run/execute more than one process concurrently

Two types of processes

· User processes

· System processes

o most processes running are system processes

o they usually don't provide an application or interface for the end user to use

o they provide services like:

§ a web server

§ FTP server

§ a file service

§ a print service

§ a logging service


§ Commands used in the recording

1. `ps` (including options: `ps`, `ps -A`, `ps -E`, `ps aux`) 

2. `top` (with sorting options: `Shift+M` for memory, `Shift+N` for newest process, `Shift+P` for CPU) 

3. `htop` 

4. `systemctl` (including: `systemctl status nginx`, `systemctl start nginx`, `systemctl stop nginx`, `systemctl restart nginx`, `systemctl enable nginx`, `systemctl disable nginx`) 

5. `kill` (with levels: `kill -1`, `kill -15`, `kill -9`, and default `kill`)

6. `sleep` (used as: `sleep 3`, `sleep 5000`, `sleep 7000`, `sleep 9000`, `sleep 30`)

7. `jobs` (including: `jobs`, `jobs -l`) 

8. `Ctrl+C`, `Ctrl+Z`, `q` (used to break out of terminal engagement) 
