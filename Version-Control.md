## General setup

We use the *https* protocol to access the remote repository.
For authentication, the username is the KTH mail address and the password is use generated [*personal access token*](https://docs.github.com/en/github/authenticating-to-github/creating-a-personal-access-token).

Be careful when copying the token as it might give an error because of the line endings. It is strongly recommended to use the copy button next to token.


## General rules

**Never use**:
- `git add *`
- the force, `-f`, option with `push`

Avoid using:
- `git add -a`
- `git add .`

Always make sure you know what you are staging (`git add`) and committing (`git commit`). In case of doubt use `git status` and, eventually, go back to the git tutorial.

Try to avoid merges. If one is required, a pull has probably been forgotten.





## Common git commands/cheatsheet
The most common git commands are represented in the next diagram:

<p align="center">
<img src="https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Images/Git_Diagram.png" width="400">
</p>

Some other commands can be found [here](Git_hints)

A tutorial about git can be found [Here](https://marklodato.github.io/visual-git-guide/index-en.html)



## Setting up and using Git LFS

1. Download the Git LFS command line extension [here](https://git-lfs.github.com/).
2. `git lfs install`
3. If any file needs to be added use `git lfs track "W10_KTH_overhaul.zip"` with the file that LFS will manage
4. `git add .gitattributes`
5. Now add, commit and push normally

## Setting up the git hooks for automatic unzipping of the W10 models archive

Git version must be higher or equal to 2.9.

`git config core.hooksPath .githooks`