# Merging

Merging is how to get changes from your local branch into remote master. In one session, you should complete and merge your work.

## Method 1: Task

The recommneded method of merging is using the `Merge It` task. It takes your work all the way to the remote `main`.

Requisites:

- You need to be authenticated to GitHub and have permission to merge.
- If you are running the blog outside of devcontainers, you need [GitHub CLI](https://cli.github.com/), logged in once with `gh auth login`.
  - On Windows, install it with `winget install GitHub.cli` and restart VS Code.
  - On Ubuntu, install it with `sudo apt install gh`.

Steps:

1. Ensure you have commits or changes on an [allowable branch](creating-posts.md#method-3-manual), or uncommitted changes on `main`.
1. Run the `Merge It` task (`Ctrl + Shift + P -> Tasks: Run Task -> Merge It`). If you are on a dedicated `add` branch that was created with the `Create Post` task, the `Merge It` task will figure out the name from the frontmatter. On `main`, it asks whether this is an `admin` or `edit` change, asks for the change name, and creates the branch for you.

The task does the following:

1. Shows what will be included and asks you to confirm.
1. Runs the production build, and stops if it fails.
1. Commits everything, pushes, and opens a PR. A new post is named `Add: {title}`; otherwise you are asked for a description.
1. Squash merges the PR, deletes the branch and returns you to an up to date `main`. The merge [deploys the site](deploying.md).

If something fails part way, fix it, and run the task again.

## Method 2: Manual

Requisites:

- You need to be authenticated to GitHub and have permission to merge.

Steps:

1. Ensure you are on an [allowable branch](creating-posts.md#method-3-manual) with commits or changes.
1. If there are uncommitted changes, commit them.
1. `git push` all changes
1. Go to GitHub and create a new PR. This PR name should match the pattern `^(Admin|Add|Edit|Bump):\ .+` (corresponding to the branch name). This is currently not enforced.
1. Close the PR with a squash merge. The commit name should be the same as the PR name. This is currently not enforced.
1. After you merge, the site is [built and deployed](deploying.md) automatically.
