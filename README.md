# My Blog

## What is 'Mukund's Blog'?

Mukund's Blog is my personal blog. Roughly once a month, I publish a new blog post to it. Topics include uni, coding, and book reviews. The blog is powered by the [Jekyll SSG](https://jekyllrb.com/), which means that articles are written as [markdown files](https://www.markdownguide.org/) and the site is generated automatically. It uses the ['Chirpy' theme](https://github.com/cotes2020/jekyll-theme-chirpy).

You can access the blog [here](https://mukunds.blog/).

At the time of writing, it looks like this:
![Page](https://img.mukunds.blog/readme/blog-page.png)

## Getting Started

Getting started takes only 5 - 10 minutes. You can run the blog, using both dev containers or native development, on both Windows and Linux.

### Dev Containers

This it the recommended method of running the blog locally. If you are a developer you should use this method.

Prerequisites:

- Git
  - Authenticated to GitHub if you plan on contributing.
- Docker
- VS Code

#### Setup

1. Open VS Code. You will be prompted to install 'Dev Containers' if you don't already have it.
1. `Ctrl + Shift + P` and run `Dev Containers: Clone Repository in Container Volume...`
1. Search for `Mukundks2004/MukundsBlog`
1. Select branch `main`
1. Wait for the build. The first time it pulls a 2.5 GB image and installs required gems, which may take a few minutes. The bottom left corner will display a blue tab reading `Dev Container: Blog`
1. Confirm `git config user.name` and `git config user.email` are correct

![Progress](https://img.mukunds.blog/readme/dev-container-progress.png)

![Success](https://img.mukunds.blog/readme/dev-container-success.png)

To end the session, just close VS Code. By default this shuts down the container.

To continue your work, instead of recloning just open VS Code, select `File` -> `Open Recent` -> `{your container}`. This reuses volumes from the previous session.

#### To Serve the Site

1. `Ctrl + Shift + P` and select `Tasks: Run Task`
1. Select `Run Jekyll Server`
1. Access the site at `http://localhost:4000`

#### To Build the Site

1. `Ctrl + Shift + P` and select `Tasks: Run Task`
1. Select `Build Jekyll Site`. This is the equivalent of a production build (what gets deployed) and includes a `htmlproofer` check.

#### To Create a Post

1. `Ctrl + Shift + P` and select `Tasks: Run Task`
1. Select `Create Post`
1. Enter a title, e.g. `My Blog Post`. This creates `./_posts/YYYY/MM/YYYY-MM-DD-my-blog-post.md` from the sample file, with the title and the current date filled in.

### Native Development

You don't need Dev Containers to run this blog. This method is recommended if you do not have docker installed, or if you are not a developer. You don't need VS Code or any IDE either.

Prerequisites:

- Git
  - Authenticated to GitHub if you plan on contributing.
  - On Windows, Git installed in `C:\Program Files\Git`.
- Ruby 3.3 or newer. This should include bundle.
- `curl` 7.76 or newer, only for [uploading assets](#uploading-assets). Git for Windows includes it.
- `libcurl`, only for building the site. On Linux it is usually installed already. On Windows:
  1. Download the 64-bit zip from [curl.se](https://curl.se/windows/).
  1. Copy `bin\libcurl-x64.dll` into your Ruby `bin` folder, e.g. `C:\Ruby34-x64\bin`.
  1. Rename the copy to `libcurl.dll`.

Confirm requisites are met with:

```sh
C:\Users\mks>git -v
git version 2.50.1.windows.1

C:\Users\mks>ruby -v
ruby 3.4.5 (2025-07-16 revision 20cda200d3) +PRISM [x64-mingw-ucrt]

C:\Users\mks>bundle -v
Bundler version 2.6.9
```

#### Setup

```sh
git clone git@github.com:Mukundks2004/MukundsBlog.git

cd MukundsBlog/

bundle install

code . # Optional, to open the repo in VS Code
```

#### To Serve the Site

- `./tools/run.sh`

#### To Build the Site

- `./tools/test.sh`

#### To Create a Post

- `./tools/create_post.sh "My Blog Post"`

Note: If you use native development method but have VS Code, you can use VS Code Tasks (detailed steps [above](#dev-containers)) instead of raw commands.

## Contributing

1. Create a new branch off `main`. The branch must meet the pattern: `^(add/|edit/|admin/|dependabot//).+`. 'add' is for adding a post, 'edit' is for editing a post, 'admin' is for other non-post changes, and 'dependabot' is for version changes. Other branches cannot be pushed to remote.

1. The recommended method for creating a blog post is `Ctrl + Shift + P -> Tasks: Run Task -> Create Post`. This will both create the post in the right location and fill in the boilerplate such as name, time of creation, etc. You can also create a post manually: a blog post is any `.md` file in `./_posts/` that matches the pattern `YYYY-MM-DD-dash-separated-title.md`, so that Jekyll can recognise the file as a post. Every post needs to have a YAML header ([frontmatter](https://www.markdownlang.com/advanced/frontmatter.html)) with the format below.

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

1. After you are satisifed with your changes, push to remote and create a new PR. This PR name should match the pattern `^(Admin|Add|Edit|Bump):\ .+` (corresponding to the branch name). When you merge, the commit name should be the same as the PR name. These are currently not enforced.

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

### Uploading Assets

Images, videos, etc. for a post go under `posts/YYYY/MM/{post-slug}/`. The recommended method of asset upload is using the asset upload task.

#### Setup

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

#### Upload

Create the post first. Enter the post's title or slug in the first prompt, then image absolute path in the second. If the asset or the post named doesn't exist, the task will error.

If you do not have VS Code, another method you can use is running the script that the task wraps directly.

On Linux:

```sh
bash tools/upload_asset.sh "{post name}" {path-to-image} {path-to-other-image}
```

Or Windows:

```powershell
& "C:\Program Files\Git\bin\bash.exe" tools/upload_asset.sh "{post name}" "$HOME\Downloads\demo.mp4"
```

The terminal will print the path of the asset. Select and right click or `Ctrl + C` to copy it. If you accidentally close the terminal, you can reconstruct the url with `https://img.mukunds.blog/posts/{YYYY}/{MM}/{slug}/{filename}`.

Another alternative is logging into the [Cloudflare dashboard](https://dash.cloudflare.com/), navigating to the bucket and uploading the asset directly. This is not recommended because you might accidentally put it in the wrong directory (although this won't break anything, it is bad practice). You can then click on the asset in the dash to get the url.

![Getting URL from Cloudflare](https://img.mukunds.blog/readme/url.png)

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
