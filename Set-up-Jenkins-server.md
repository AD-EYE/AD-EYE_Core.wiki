<p align="center">
<img src="https://webapp.io/content/images/2021/03/logo-title-opengraph.png">
</p>

# How to install Jenkins

First, ensure to have OpenJDK with Java 8 or 11 installed on your computer.

Then in a terminal, type:

`wget -q -O - https://pkg.jenkins.io/debian/jenkins.io.key | sudo apt-key add -`

`sudo sh -c 'echo deb https://pkg.jenkins.io/debian-stable binary/ > \ /etc/apt/sources.list.d/jenkins.list'`

***

`sudo apt-get update -y`

`sudo apt-get install jenkins -y`

***

To run the software you need: `sudo systemctl start jenkins`

For the first time you will launch Jenkins, you have to type: `sudo systemctl enable jenkins`

***
Now, to open Jenkins you can browse to http://localhost:8080

***
