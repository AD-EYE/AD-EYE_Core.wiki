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

#### Pull requests creation

Before doing the pull request make sure that the feature you have implemented is functional and that it does not interfere with the platform (it does not break existing features). `W01_Base_Map` should always be functional and all the launch files should point to that map when creating the pull request.

During the pull request creation use the [**pull request template**](https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/blob/dev/PULL_REQUEST_TEMPLATE.md).

After the pull request is created, you will be able to see a diff between both branches. Check all the modified files and make sure that there is no unintended modification. If there is close the pull request and explain why as a comment.

#### Pull requests review

All the pull requests should contain the [**pull request template**](https://gits-15.sys.kth.se/AD-EYE/AD-EYE_Core/blob/dev/PULL_REQUEST_TEMPLATE.md).
This template contains a list of things to be checked by the reviewer during the review process.

Some modifications might be required. In that case the reviewer can request changes.
Once everything the reviewer has gone through the full review checklist and does not have any changes to request, they can approve the pull request and merge it.



## Branch Naming conventions

A branch's name should never contain the name of its creator, but should explicitly refers to the work they're used for. You should use the following convention :

- `feature/...` indicates the new feature you're working on

- `bugfix/...` indicates the bug you're trying to fix

- `refactor/...` indicates what you're modifying

A commit name should be explicit, and never exceed a sentence.


## Branch protection
- Pushes to the master and dev branch are disabled.  
- All integration to `master` are done via pull requests assigned to Naveen.  
- All integration to `dev` are done via pull requests assigned to Maxime.  