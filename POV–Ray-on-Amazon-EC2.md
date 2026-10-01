Rendering hundreds of POV-Ray frames is CPU-bound and embarrassingly
parallel across frames, so it benefits directly from a short-lived,
many-core cloud instance rather than tying up your own machine for hours.
This walks through renting one on Amazon EC2, rendering an animation
exported from bpp, and tearing the instance back down afterward.

#### Initial setup

To create a dedicated EC2 instance for POV-Ray 3.7 with Ubuntu 14.04 LTS:

* Sign in to the Amazon Web Services (AWS) Console at https://aws.amazon.com:

![AWS Console](pics/aws-console.png)

* Click "Compute -> EC2 -> Launch Instance":

![EC2](pics/ec2-instance.png)

* Select "Ubuntu Server 14.04 LTS (HVM), SSD Volume Type - ami-9abea4fb":

![EC2 AMI](pics/ec2-ami.png)

* Select "Filter by: Compute optimized":

![EC2 filter by](pics/ec2-compute.png)

* Select "Type: c4.8xlarge" (36 vCPUs -- compute-optimized instances are chosen here since POV-Ray rendering is pure CPU work with no need for extra memory or a GPU) and click "Next: Configure Instance Details":

![EC2 c4.8xlarge](pics/ec2-c4.8xlarge.png)

* Select "Auto-assign Public IP: Enable" and click "Review and Launch":

![EC2 automatic public ip enable](pics/ec2-autoip.png)

* Select an existing key pair or create a new key pair and click "Launch instance":

![EC2 SSH](pics/ec2-ssh.png)

#### Setup ssh on your computer

* Download the ```ec2.pem``` file from the [EC2 Management Console](https://us-west-2.console.aws.amazon.com/ec2/v2/home#KeyPairs:sort=keyName) and copy it to ```~/.ssh/ec2.pem```.

* Set permissions:

```bash
$ chmod 400 ~/.ssh/ec2.pem
```

* Add to your ```~/.ssh/config``` the following lines:

```bash
Host ec2
 Hostname ec2-52-25-43-224.us-west-2.compute.amazonaws.com # your EC2 hostname
 User ubuntu
 IdentitiesOnly yes
 IdentityFile ~/.ssh/ec2.pem
```

* Check that ssh works.

  You should now be able to log in to the EC2 instance without entering a password:

```bash
$ ssh ec2
```

#### Setup POV-Ray, ffmpeg, youtube-upload

```bash
ubuntu@ec2~$ sudo apt-get -y install htop screen make povray
```

#### Render your first POV-Ray movie on EC2

* Upload the ```00-hello``` POV-Ray scene files exported with BPP to EC2:

```bash
$ cd ~/bpp/exports/00-hello
$ make ec2-up
```

* Log in to the EC2 instance and start the rendering process inside a `screen` session, so the render keeps running on the instance even if your SSH connection drops or you close your laptop:

```bash
$ ssh ec2
$ screen
$ cd 00-hello
$ make final
```

  POV-Ray creates the files ```00-hello-[N].png```.

* To create the movie file ```00-hello.mkv``` run:

```bash
$ make mkv
```

or a looped version ```00-hello-loop.mkv```:

```bash
$ make mkv-loop
```

#### Upload your first POV-Ray movie to YouTube (optional):

* Upload ```00-hello.mkv``` to YouTube:

```bash
$ make youtube-up
```

or upload ```00-hello-loop.mkv``` to YouTube:

```bash
$ make youtube-up-loop
```

Please post your results at:
* https://www.reddit.com/r/povray
* http://news.povray.org/povray.animations

---
*[Bullet Physics Playground](https://github.com/bullet-physics-playground/bpp) | [Documentation Wiki](https://github.com/bullet-physics-playground/bpp/wiki)*
