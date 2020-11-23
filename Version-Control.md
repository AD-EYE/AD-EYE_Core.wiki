## Branching conventions

### Contribute/Edit code
 
1. `git checkout dev` switches to dev branch 
2. `git checkout -b <new-branch-name>` creates a new branch for your needs   
3. Work on the branch and push branch upstream when ready  
4. Create a pull request for the branch to be merged into dev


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



## Known possible problems

### Error when using the git token
Be careful when copying the token, it might give an error because of the line endings. There is a button next to it to directly copy it.

### Setting up and using Git LFS

1. Download the Git LFS command line extension [here](https://git-lfs.github.com/).
2. `git lfs install`
3. `git lfs track "W10_KTH_overhaul.zip"` selects the file that LFS will manage
4. `git add .gitattributes`
5. Now add, commit and push normally

### Setting up the git hooks for automatic unzipping of the W10 models archive

Git version must be higher or equal to 2.9.

`git config core.hooksPath .githooks`