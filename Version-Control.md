## General setup

We use the *https* protocol to access the remote repository.
For authentication, the username is the KTH mail address and the password is use generated [*personal access token*](https://docs.github.com/en/github/authenticating-to-github/creating-a-personal-access-token)

## General rules

Never use:
- `git add *`
- the force, `-f`, option with `push`

Avoid using:
- `git add -a`
- `git add .`

Always make sure you know what you are staging (`git add`) and committing (`git commit`). In case of doubt use `git status` and, eventually, go back to the git tutorial.


## Branching conventions

[Guide based on this link](https://web.archive.org/web/20190216174843/https://nvie.com/posts/a-successful-git-branching-model/)

#### Contribute/Edit code
 
1. `git checkout intern_dev` switches to intern_dev branch 
2. `git checkout -b <new-branch-name>` creates a new branch for your needs   
3. Work on the branch and push branch upstream when ready  
4. Create a pull request for the branch to be merged into `intern_dev`

One person is assigned weekly to the code reviews for the intern_dev branch.
Then, every week Maxime will review the intern_dev branch and merge it into dev once approved.


#### Branch protection
Pushes to the master and dev branch are disabled.  
All integration to `master` are done via pull requests assigned to Naveen.  
All integration to `dev` are done via pull requests assigned to Maxime.  

#### Pull requests

Before doing the pull request make sure that the feature you have implemented is functional and that it does not interfere with the platform (it does not break existing features). `W01_Base_Map` should always be functional and all the launch files should point to that map when creating the pull request.

After the pull request is created you will be able to see a diff between `dev` and the branch to be merged in `dev`. Check all the modified files and make sure that there is no unintended modification. If there is close the pull request and explain why as a comment.


## Common git commands/cheatsheet
The most common git commands are represented in the next diagram:

<p align="center">
<img src="https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Images/Git_Diagram.png" width="400">
</p>

Some other commands can be found [here](Git_hints)

A tutorial about git can be found [Here](https://marklodato.github.io/visual-git-guide/index-en.html)


## Resolve conflicts with Simulink three-way merge

Three-Way Merge is to understand and resolve the differences between two conflicting Simulink design changes.

#### Creating a conflict and merging
1. Open MATLAB, the process begins with right-click anywhere on the current folder section and open `Branches`. 



## Known possible problems

#### Error when using the git token
Be careful when copying the token, it might give an error because of the line endings. There is a button next to it to directly copy it.


## Setting up and using Git LFS

1. Download the Git LFS command line extension [here](https://git-lfs.github.com/).
2. `git lfs install`
3. If any file needs to be added use `git lfs track "W10_KTH_overhaul.zip"` with the file that LFS will manage
4. `git add .gitattributes`
5. Now add, commit and push normally

## Setting up the git hooks for automatic unzipping of the W10 models archive

Git version must be higher or equal to 2.9.

`git config core.hooksPath .githooks`