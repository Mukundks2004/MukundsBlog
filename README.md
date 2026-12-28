# My Blog

## What is 'Mukund's Blog'?

Mukund's Blog is my personal blog. Roughly once a month, I publish a new blog post to it. Topics include uni, coding, and book reviews. The blog is powered by the [Jekyll SSG](https://jekyllrb.com/), which means that articles are written as [markdown files](https://www.markdownguide.org/) and the site is generated automatically. It uses the ['Chirpy' theme](https://github.com/cotes2020/jekyll-theme-chirpy).

You can access the blog [here](https://mukunds.blog/).

At the time of writing, it looks like this:
![Page](https://img.mukunds.blog/readme/blog-page.png)

## Getting Started

Getting started takes only 5 - 10 minutes. You can run the blog, using both dev containers or native development, on both Windows and Linux.

### Method 1: Dev Containers

This it the recommended method of running the blog locally. If you are a developer you should use this method.

Requisites:

- Internet Access
- At least 5 Gb of disk and 4 Gb RAM

- Git
- Docker
- VS Code

#### Setup

1. Open VS Code. You will be prompted to install 'Dev Containers' if you don't already have it.
1. `Ctrl + Shift + P` and run `Dev Containers: Clone Repository in Container Volume...`
1. Search for `Mukundks2004/MukundsBlog`
1. Select branch `main`
1. Wait for the build. The first time it will pull a 2.5 GB image and installs required gems, which may take a few minutes. The bottom left corner will display a blue tab reading `Dev Container: Blog`
1. Confirm `git config user.name` and `git config user.email` are correct

![Progress](https://img.mukunds.blog/readme/dev-container-progress.png)

![Success](https://img.mukunds.blog/readme/dev-container-success.png)

To end the session, close VS Code. By default this shuts down the container.

To continue your session, instead of recloning, just open VS Code and click `File` -> `Open Recent` -> `{your container}`. This reuses volumes from the previous session.

#### To Serve the Site

1. `Ctrl + Shift + P` and select `Tasks: Run Task`
1. Select `Run Jekyll Server`
1. Access the site at `http://localhost:4000`

#### To Build the Site

1. `Ctrl + Shift + P` and select `Tasks: Run Task`
1. Select `Build Jekyll Site`. This is the equivalent of a production build (what gets deployed) and includes a `htmlproofer` check.

### Method 2: Native Development

You don't need Dev Containers to run this blog. This method is recommended if you do not have docker installed, or if you are not a developer. You don't need VS Code or any IDE either.

Requisites:

- Internet Access
- At least 5 Gb of disk and 4 Gb RAM

- Git
  - On Windows, Git installed in `C:\Program Files\Git` (for git bash).
- Ruby 3.3 or newer. This should include bundle.
- `libcurl` (for building the site). On Linux it is usually installed already. On Windows:
  1. Download the 64-bit zip from [curl.se](https://curl.se/windows/).
  1. Copy `bin\libcurl-x64.dll` into your Ruby `bin` folder, e.g. `C:\Ruby34-x64\bin`.
  1. Rename the copy to `libcurl.dll`.

#### Setup

```sh
git clone git@github.com:Mukundks2004/MukundsBlog.git

cd MukundsBlog/

bundle install
```

#### Confirm Requisites

Run these from the repo folder after setup. Use a terminal on Linux and Git Bash on Windows.

```sh
git --version     # any recent version
ruby -v           # 3.3 or newer
bundle -v
curl --version    # 7.76 or newer
gh --version
bundle exec ruby -e "require 'ethon'; puts Ethon::Curl.version"    # prints a libcurl version if Ruby can load it
```

#### To Serve the Site

- `./tools/run.sh`

#### To Build the Site

- `./tools/test.sh`

Note: If you use native development method but have VS Code installed, you can use VS Code Tasks (detailed steps [here](#to-serve-the-site) and [here](#to-build-the-site)) instead of raw commands.

## Creating Posts

### Method 1: Task

The recommended method to create a post is via VS Code tasks.

1. Ensure repo is open in VS Code
1. Ensure branch is `main` and there are no uncommitted changes with `git status`
1. Run `Create Post` task (`Ctrl + Shift + P -> Tasks: Run Task -> Create Post`)
1. Edit the created file.

### Method 2: Script

You can run the script that the task wraps directly.

1. Ensure branch is `main` and there are no uncommitted changes with `git status`
1. Run `./tools/create_post.sh {Post Name}`
1. Edit the created file.

### Method 3: Manual

You can also replicate these steps manually:

1. Create a new branch off `main`. The branch must meet the pattern: `^(add/|edit/|admin/|dependabot//).+`. 'add' is for adding a post, 'edit' is for editing a post, 'admin' is for other non-post changes, and 'dependabot' is for version changes. Other branches cannot be pushed to remote.

1. A blog post is any `.md` file in `./_posts/` that matches the pattern `YYYY-MM-DD-dash-separated-title.md`, so that Jekyll can recognise the file as a post. Every post needs to have a YAML header ([frontmatter](https://www.markdownlang.com/advanced/frontmatter.html)) with the format below.

   ```yaml
   ---
   title: Title
   date: 2024-12-18 17:00:00 +1100

   categories: [Misc]
   tags: [misc]
   image: # Optional, exclude if unused
     path: "https://img.mukunds.blog/common/placeholder.jpg"
   math: true # Optional for latex, exclude if no maths
   ---
   ```

1. Edit the newly created file
1. After you are satisifed with your changes, commit and push to remote.

## Shipping

### Method 1: Task

The recommneded method of shipping is using the `Ship It` task. It takes your work all the way to the remote `main`.

Requisites:

- You need to be authenticated to GitHub
- [GitHub CLI](https://cli.github.com/), logged in once with `gh auth login`. Dev Containers include it (rebuild an existing container, then log in inside it).
  - On Windows, install it with `winget install GitHub.cli` and restart VS Code.
  - On Ubuntu, install it with `sudo apt install gh`.

Steps:

1. Ensure you are on an [allowable branch](#method-3-manual) with commits or changes
1. Run the `Ship It` task (`Ctrl + Shift + P -> Tasks: Run Task -> Ship It`).

It:

1. Shows what will be included and asks you to confirm.
1. Runs the production build, and stops if it fails.
1. Commits everything, pushes, and opens a PR. A new post is named `Add: {title}`; otherwise you are asked for a description.
1. Squash merges the PR, deletes the branch and returns you to an up to date `main`.

If something fails part way, fix it, and run the task again. If you run it on `main` with uncommitted changes (such as a typo fix), it creates the branch for you.

### Method 2: Manual

Requisites:

- You need to be authenticated to GitHub

Steps:

1. Ensure you are off master and have some new commits or changes.
1. If there are uncommitted changes, commit them.
1. `git push` all changes
1. Go to GitHub and create a new PR. This PR name should match the pattern `^(Admin|Add|Edit|Bump):\ .+` (corresponding to the branch name). This is currently not enforced.
1. Close the PR with a squash merge. The commit name should be the same as the PR name. This is currently not enforced.
1. After you merge, a CI build will run.

## Deploying

Deployments are manual. This is because there is a lot of admin work being done currently, and we don't want unnecessary deployments. Especially if changes come across multiple PRs. To deploy:

1. Go to the `Actions` tab
1. Select `Deploy` in the left-hand sidebar
1. Click the green `Run workflow` button

![Action](https://img.mukunds.blog/readme/action.png)

## Hosting Images

If you want images, or other binary files, in your post, **do not commit them to source control even if they are small**. Instead upload them to the R2 bucket `blog-images` located at `https://img.mukunds.blog/`.

![R2](https://img.mukunds.blog/readme/R2.png)

Images, videos, etc. for a post should go under `posts/YYYY/MM/{post-slug}/`. The recommended method of asset upload is using the asset upload task.

### Setup

The first time you try to upload a file, you need to do the following setup:

1. In the [Cloudflare dashboard](https://dash.cloudflare.com/), go to `R2 Object Storage` -> `Manage API Tokens` -> `Create User API token`.
1. For permission, select `Object Read & Write`. Select `Apply to specific buckets only` and select only the `blog-images` bucket.
1. Leave the Cloudflare tab open. Run this command:

   ```sh
   cp .r2.env.example .r2.env
   ```

1. Fill in `.r2.env` with your account ID, and the access key ID and secret access key from Cloudflare. Click `Finish`.

`.r2.env` is gitignored. **Never commit it**, and never put real keys in `.r2.env.example`.

![Creating Token](https://img.mukunds.blog/readme/create-api-token.png)

### Upload

#### Method 1: Task

The recommended method of uploading assets is via the `Upload Asset` task.

Requisites:

- [`.r2.env` file with details filled in](#setup-2)

Create the post first. Enter the post's title or slug in the first prompt, then image absolute path in the second. If the asset or the post named doesn't exist, the task will error.

The terminal will print the path of the asset. Select and right click or `Ctrl + C` to copy it. If you accidentally close the terminal, you can reconstruct the url with `https://img.mukunds.blog/posts/{YYYY}/{MM}/{slug}/{filename}`.

#### Method 2: Script

You can run the script that the task wraps directly.

Requisites:

- [`.r2.env` file with details filled in](#setup-2)

Create the post first. Enter the post's title or slug in the first prompt, then image absolute path in the second. If the asset or the post named doesn't exist, the task will error. Then run the script.

On Linux:

```sh
bash tools/upload_asset.sh "{post name}" {path-to-image} {path-to-other-image}
```

Or Windows:

```powershell
& "C:\Program Files\Git\bin\bash.exe" tools/upload_asset.sh "{post name}" "$HOME\Downloads\demo.mp4"
```

Same as above, terminal will print the path of the asset. Select and right click or `Ctrl + C` to copy it. If you accidentally close the terminal, you can reconstruct the url with `https://img.mukunds.blog/posts/{YYYY}/{MM}/{slug}/{filename}`.

#### Method 3: Manual Upload

This is not recommended because you might accidentally put it in the wrong directory (although this won't break anything, it is bad practice).

1. Log into the [Cloudflare dashboard](https://dash.cloudflare.com/)
1. Navigate to the bucket
1. Upload the asset directly.
1. You can then click on the asset in the dash to get the url.

![Getting URL from Cloudflare](https://img.mukunds.blog/readme/url.png)

### Usage

Once you have uploaded the image and have the url, usage is as follows for images (which is 99% of assets).

In frontmatter:

```yaml
image:
  path: "url"
```

Or markdown:

```markdown
![Name for Accessibility](url)
```

For other file types, such as videos, or files to download, there is no existing guide on how to present the asset in the post.

## Helpful Commands

If you are working within a repo that is already set up, here are some commands that may help during development:

### Live Reload the Browser

```sh
bundle exec jekyll serve -l
```

### Include Drafts

```sh
bundle exec jekyll serve -l -D
```

### Build Into `_site/`

```sh
bundle exec jekyll build
```

### Delete `_site/`

Use this when something looks stale. It deletes the `./jekyll-cache` folder.

```sh
bundle exec jekyll clean
```

### Report Configuration and Content Problems

```sh
bundle exec jekyll doctor
```

### Useful Flags

```sh
--drafts                  # inlcude `_drafts/` folder.
--future                  # include posts dated in the future. These are not generated otherwise.
--port XXXX               # serve at a specific port (if 4000 is taken).
--limit_posts N           # build only the N most recent posts.
--trace                   # show a full backtrace on errors.
--config a.yml,b.yml      # load multiple config files- later ones override earlier ones.
```
