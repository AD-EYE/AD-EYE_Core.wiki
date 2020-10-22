## Branching conventions

### Contribute/Edit code

Switch to dev branch  
1. `git checkout dev`  
Create a new branch for your needs   
2. `git checkout -b <new-branch-name>`
Work on the branch
3. push branch upstream when ready  
4. merge changes to dev by setting a pull request  


### Branch protection
Pushes to the master and dev branch are disabled.  
All integration to 'master' via pull requests assigned to Naveen.  
All integration to 'dev' via pull requests assigned to Maxime.  

## Common git commands/cheatsheet
The most common git commands are represented in the next diagram:
[[Images/Git_Diagram.png]]

Some other commands can be found [here](Git_hints)

A tutorial about git can be found [Here](https://marklodato.github.io/visual-git-guide/index-en.html)

## Conventions

[Guide based on this link](https://web.archive.org/web/20190216174843/https://nvie.com/posts/a-successful-git-branching-model/)

### Commit conventions

### Pull requests

### Submodules or embedded repos

### Autoware

### Pex_Data_Extraction

## Known possible problems

### Error when using the git token
Be careful when copying the token, it might give an error because of the line endings. There is a button next to it to directly copy it.

### Git LFS
1. Download the Git command line extension [here](https://git-lfs.github.com/).

Install it.

2. git lfs install

Select the file that LFS will manage.

3. git lfs track "W10_KTH_overhaul.zip"

4. git add .gitattributes

5. Now add, commit and push normally