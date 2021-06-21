## Setting up and using Git LFS

1. Download the Git LFS command line extension [here](https://git-lfs.github.com/).
2. `git lfs install`
3. If any file needs to be added use `git lfs track "W10_KTH_overhaul.zip"` with the file that LFS will manage
4. `git add .gitattributes`
5. Now add, commit and push normally

## Setting up the git hooks for automatic unzipping of the W10 models archive

Git version must be higher or equal to 2.9.

`git config core.hooksPath .githooks`