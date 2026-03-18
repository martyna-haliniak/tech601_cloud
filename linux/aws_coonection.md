# Run Linux from terminal 

* Create a VM instance with EC2
* Start instance
* Click 'Connect'
* -> SSH client
* run the example command at the bottom from the '.ssh' folder in terminal
  
    `ssh -i "tech601-martyna-aws.pem" ubuntu@ec2-54-247-29-58.eu-west-1.compute.amazonaws.com`
  * or from any directory: `$ ssh -i "~/.ssh/tech601-martyna-aws.pem" ubuntu@ec2-54-247-29-58.eu-west-1.compute.amazonaws.com` (add aboslute path to .pem file)
* might have to run this first is connecting for the first time:
    ```
    chmod 400 "tech601-martyna-aws.pem"
    ```