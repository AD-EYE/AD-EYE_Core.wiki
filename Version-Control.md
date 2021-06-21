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


## Branching conventions

[Guide based on this link](https://web.archive.org/web/20190216174843/https://nvie.com/posts/a-successful-git-branching-model/)

#### Contribute/Edit code
 
1. `git checkout intern_dev` switches to intern_dev branch 
2. `git pull` updates the local intern_dev branch 
3. `git checkout -b <new-branch-name>` creates a new branch   
4. Work on the branch and push branch upstream when ready regularly
5. Once the work is finished and tested, create a pull request for the branch to be merged into `intern_dev`

One person is assigned weekly to the code reviews for the intern_dev branch.
Then, every week Maxime will review the intern_dev branch and merge it into dev once approved.


#### Branch protection
- Pushes to the master and dev branch are disabled.  
- All integration to `master` are done via pull requests assigned to Naveen.  
- All integration to `dev` are done via pull requests assigned to Maxime.  

#### Pull requests

Before doing the pull request make sure that the feature you have implemented is functional and that it does not interfere with the platform (it does not break existing features). `W01_Base_Map` should always be functional and all the launch files should point to that map when creating the pull request.

After the pull request is created you will be able to see a diff between `dev` and the branch to be merged in `dev`. Check all the modified files and make sure that there is no unintended modification. If there is close the pull request and explain why as a comment.

## Naming conventions

A branch's name should never contain the name of its creator, but should explicitly refers to the work they're used for. You should use the following convention :

- `feature/...` indicates the new feature you're working on

- `bugfix/...` indicates the bug you're trying to fix

- `refactor/...` indicates what you're modifying

A commit name should be explicit, and never exceed a sentence.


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
1. Open MATLAB, the process begins with right-click anywhere on **the current folder section** and open `Branches`. 
<p align="center">
<img src="https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Images/Git-Version-Control/select_branch_section.png" width="400">
</p>

2. Under `Branches` section, we can see the current branch name (your branch) on the top left side. After that, choose a selected branch (i.e. intern_dev) under Branch Browser. We can see the differences between your branch and a selected branch on right side section. Carefully check each difference and then click on **the merge button**.

<p align="center">
<img src="https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Images/Git-Version-Control/branch_section.png" width="400">
</p>

3. Now, because of the conflict, you will receive the error.

<p align="center">
<img src="https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Images/Git-Version-Control/conflict_error.png" width="400">
</p>

4. If you go back to the current folder section, the conflicting files with red conflict symbol will look like:

<p align="center">
<img src="https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Images/Git-Version-Control/conflict_red_dot.png" width="400">
</p>

5. Right click on the file and select **View Conflicts** to launch the Three-Way Model Merge tool. You will then be able to see:



#### Resolving the conflicts.

1. In the bottom left section of the Three-Way Model Merge, for each block and signal, you can select which version you want to be merged in the target model. For conflicts that cannot be automatically merged, you can manually fix them in the target model and individually mark them as resolved.
- At the top, **Theirs**, **Mine**, and **Base** columns show the differences in the conflicting revision (selected branch simulink model), your revision (your branch simulink model), and the base ancestor of both files respectively.

- Underneath, the Target panel shows the local file that you will merge changes into. The Merge tool already automerged the differences it can merge.

<p align="center">
<img src="https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Images/Git-Version-Control/three_way_merge.PNG" width="400">
</p>

2. In the Target model panel, select a version to keep for each change by clicking the buttons in the Target pane. You can merge modified, added, or deleted nodes, and you can merge individual parameters. The Merge tool selects a choice for every difference it could resolve automatically. Review the selections and change them if you want. Look for warnings in the Conflicts column. Select a button to use Theirs, Base, or Mine for each conflicted item (see the colour symbol for each button section).

<p align="center">
<img src="https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Images/Git-Version-Control/target_panel.png" width="400">
</p>

3. Some differences you must merge manually. In the Target panel, look for the manual merge icon in the Conflicts column that shows you must take action. Then, select the check option to mark the node as complete.

<p align="center">
<img src="https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Images/Git-Version-Control/target_file_buttons.png" width="400">
</p>

4. Examine the summary table (right besides Target panel) to see the number of automatic merges and remaining conflicts you need to resolve.


5. Once you are satisfied with the target model, click **Accept and Close**. Now the conflicts have been resolved for that Simulink model. Repeat this process for each Simulink models in which if you can see the red conflict symbol.

<p align="center">
<img src="https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/wiki/Images/Git-Version-Control/accept_close.png" width="400">
</p>

## Setting up and using Git LFS

1. Download the Git LFS command line extension [here](https://git-lfs.github.com/).
2. `git lfs install`
3. If any file needs to be added use `git lfs track "W10_KTH_overhaul.zip"` with the file that LFS will manage
4. `git add .gitattributes`
5. Now add, commit and push normally

## Setting up the git hooks for automatic unzipping of the W10 models archive

Git version must be higher or equal to 2.9.

`git config core.hooksPath .githooks`