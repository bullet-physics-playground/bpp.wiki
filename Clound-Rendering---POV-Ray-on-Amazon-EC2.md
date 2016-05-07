#### Initial setup

To create an EC2 instance on Amazon with Ubuntu 14.04 LTS and to make it accessible via SSH, do the following steps:

* Sign in to Amazon Web Services (AWS) Console: https://aws.amazon.com/

![AWS Console](pics/aws-console.png)

create an EC2 instance with Ubuntu 14.04 LTS:

* Click "Compute -> EC2 -> Launch Instance":

![EC2](pics/ec2-instance.png)

* Select "Ubuntu Server 14.04 LTS (HVM), SSD Volume Type - ami-9abea4fb":

![EC2 AMI](pics/ec2-ami.png)

* Select "Filter by: Compute optimized":

![EC2 filter by](pics/ec2-compute.png)

* Select "Type: c4.8xlarge" and click "Next: Configure Instance Details":

![EC2 c4.8xlarge](pics/ec2-c4.8xlarge.png)

* Select "Auto-assign Public IP: Enable" and click "Review and Launch":

![EC2 automatic public ip enable](pics/ec2-autoip.png)

* Select an existing key pair or create a new key pair and click "Launch instance":

![EC2 SSH](pics/ec2-ssh.png)

#### Setup ssh on your computer:

```bash
$ tail -n 7 ~/.ssh/config

Host ec2
 Hostname ec2-52-25-43-224.us-west-2.compute.amazonaws.com # your EC2 hostname
 User ubuntu
 IdentitiesOnly yes
 IdentityFile ~/.ssh/pov.pem
```

* Check that ssh works:

```bash
$ ssh ec2
...
```

#### Setup POV-Ray, ffmpeg, youtube-upload

* ...

#### Upload your first POV-Ray scene and start the rendering process

* ...