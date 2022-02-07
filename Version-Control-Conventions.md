## Branching conventions

[Guide based on this link](https://web.archive.org/web/20190216174843/https://nvie.com/posts/a-successful-git-branching-model/)

#### Contribute/Edit code
 
1. `git checkout intern_dev` switches to intern_dev branch 
2. `git pull` updates the local intern_dev branch 
3. `git checkout -b <new-branch-name>` creates a new branch   
4. Work on the branch and push branch upstream when ready regularly
5. Once the work is finished and tested, create a pull request for the branch to be merged into `intern_dev`


#### Pull requests creation

Before doing the pull request make sure that the feature you have implemented is functional and that it does not interfere with the platform (it does not break existing features). `W01_Base_Map` should always be functional and all the launch files should point to that map when creating the pull request.

During the pull request creation use the [**pull request template**](https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/blob/dev/PULL_REQUEST_TEMPLATE.md) and fill it in (leave the review part to the reviewer).

After the pull request is created, you will be able to see a diff between both branches. Check all the modified files and make sure that there is no unintended modification. If there is close the pull request and explain why as a comment.

#### Pull requests review

All the pull requests should contain the [**pull request template**](https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/blob/dev/PULL_REQUEST_TEMPLATE.md).
This template contains a list of things to be checked by the reviewer during the review process.

Some modifications might be required. In that case the reviewer can request changes.
Once everything the reviewer has gone through the full review checklist and does not have any changes to request, they can approve the pull request and merge it.


#### Weekly process

Every week, one (or more) person is responsible for the `intern_dev` branch.
That week, that person must:
- review all the pull requests raised to `intern_dev`
- merge the pull request to `intern_dev` once approved
- raise a pull request from `intern_dev` to `dev` on *Friday* and notify Maxime
- redistribute the requested changes by Maxime to the relevant code owners (if needed use git blame)
- repeat this process until Maxime approves the pull request and synchronizes `intern_dev` and `dev`

The Friday `intern_dev`-`dev` pull request is high priority and all people that have to make changes should put their current task on hold.



## Branch Naming conventions

A branch's name should **never contain the name of its creator**, but should explicitly refers to the work they're used for. You should use the following **prefixes**:

- `feature/...` indicates the new feature you're working on

- `bugfix/...` indicates the bug you're trying to fix

- `refactor/...` indicates what you're modifying

The name of the branch itself must describe the feature well and follow the **snakecase convention** (words separated by underscores, `_`, all written in lowercase). 
A few examples are listed below:
- Let's say you are working on a branch where you implement a new functionality for the GUI: to add a panel that represents the linear velocity of the car. Then, a good branch name is `feature/linear_velocity_pannel`
- Imagine you want to fix a bug in the detection module classifying objects from camera images. A branch name for this case could be `bugfix/camera_object_detector`

The titles are short, but descriptive.     

A commit name should be explicit, and never exceed a sentence.

## Branch protection
- Pushes to the master and dev branch are disabled.  
- All integration to `master` are done via pull requests assigned to Naveen.  
- All integration to `dev` are done via pull requests assigned to Maxime.  