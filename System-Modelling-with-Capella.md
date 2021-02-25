### Cloning the Capella Repository

Create a new folder locally in the home directory through Git Bash script.

```html
cd ~
mkdir Capella_Folder
cd Capella_Folder
```

From the link https://gits-15.sys.kth.se/AD-EYE/ADI_Capella, click on the Clipboard to copy the Git url for the repository.

Now that we are in the folder Capella_Folder, we can clone the repository using **git clone** and the link we previously copied.

```html
git clone https://gits-15.sys.kth.se/AD-EYE/ADI_Capella.git 
```

This will ask for a Username and Password. Username is your KTH username. Password here refers to your Personal Access Token. 

To creat your Personal Access Token, visit the link https://docs.github.com/en/github/authenticating-to-github/creating-a-personal-access-token

Once you have entered your username and password, the repository is cloned.

### Opening Capella

The software requires Java jre-8u221 in order to be launched. Open the folder and install Java by clicking on the **jre-8u221-windows-x64** file.

Once Java is installed, you can open the software located in#  Capella_Folder -> ADI_Capella -> Capella -> Eclipse -> Eclipse Application

Once the application opens, select the workplace folder that contains ADI and RVCE. 