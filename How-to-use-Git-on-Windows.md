**GIT**

To understand the basic workflow of GIT and GITHUB, you can follow this link.

https://product.hubspot.com/blog/git-and-github-tutorial-for-beginners

**GIT on Windows**

If you haven’t installed GIT already you can do it using this link.

https://git-scm.com/downloads

(Make sure you work with the latest version)

Once, GIT has been installed locally, you need to set it up before you can start creating repositories. For that first open the Git Bash (from the Start button).

<p align="center">
<img src="https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Images/How-to-use-Git-on-Windows/git_bash.png" width="200">
</p>

**To Clone a Repository from GitHub: -**

Go to your repository on GitHub. In the top right above the list of files, open the Clone or download drop-down menu. Copy the URL for cloning over HTTPS.
<p align="center">
<img src="https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Images/How-to-use-Git-on-Windows/clone_repository.png" width="900">
</p>


Then go to the Git Bash and enter the following command in the terminal – git clone repository_url
<p align="center">
<img src="https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Images/How-to-use-Git-on-Windows/git_clone.png" width="600">
</p>


The working directory should now have a copy of the repository from GitHub. It should contain a directory with the name of the repository, AD-EYE_Core. Change to the directory using this command.
<p align="center">
<img src="https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Images/How-to-use-Git-on-Windows/cd_command.png" width="300">
</p>

**Configure GitHub Credentials**

Configure your local Git installation to use your GitHub credentials by entering the following
<p align="center">
<img src="https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Images/How-to-use-Git-on-Windows/config_name.png" width="400">
</p>
<p align="center">
<img src="https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Images/How-to-use-Git-on-Windows/config_email.png" width="400">
</p>




Make sure to replace “github_username” and “useremail_address” with your GitHub credentials.

The links given below will help you understand the difference between local and global configuration.

https://stackoverflow.com/a/66108560 
https://www.atlassian.com/git/tutorials/setting-up-a-repository/git-config

Note:- Sometimes a case may arise where you cannot configure your credentials. In that case use the following command 
**git config --list** 
 
This shows the credentials of the user for which the system is configured. If it doesnt match your credentials then use either of the following two commands

**git config --edit** or **git config --global --edit** to solve the issue.

To know more about the git conventions and general rules go through the wiki page 

https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Version-Control
