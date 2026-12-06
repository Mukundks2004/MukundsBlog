# My Blog

## What is 'Mukund's Blog'?

Mukund's Blog is a personal blog. Roughly once a month I publish a new blog post. Topics include uni, coding, and book reviews. The blog is powered by the [Jekyll SSG](https://jekyllrb.com/) which means that articles are written as [mardown files](https://www.markdownguide.org/) and the corresponding website is generated automatically.

You can access the blog [here](https://mukunds.blog/).

## Getting Started

Getting started takes only 5 - 10 minutes. You can run the blog on both windows and linux.

### Dev Containers

This it the recommended method of running the blog locally. If you are a developer you should use this method.

Prerequisites:

- Git
  - Authenticated to GitHub if you plan on contributing
- Docker
- VS code

Inside VS Code:

1. Open VS Code
1. `Ctrl + Shift + P` and run `Dev Containers: Clone Repository in Container Volume...`
1. Search for `Mukundsks2004/MukundsBlog`
1. Select branch `main`
1. Wait for the build. The first time it pulls a 2.5 Gb image and installs required gems, which may take a few minutes. The bottom left corner will display a blue tab reading `Dev Container: Blog`
1. Confirm `git config user.name` and `git config user.email` are correct

![Progress](https://img.mukunds.blog/readme/dev-container-progress.png)

![Success](https://img.mukunds.blog/readme/dev-container-success.png)

To serve the site:

1. `Ctrl + Shift + P` and select `Tasks: Run Task`
1. Select `Run Jekyll Server`
1. Access the site at `http://localhost:4000`

To build the site:

1. `Ctrl + Shift + P` and select `Tasks: Run Task`
1. Select `Build Jekyll Site`. This is the equivalent of a production build (what gets deployed) and includes a `htmlproofer` check.

### Native Development

You don't need Dev Containers to run this blog. This method is recommended if you do not have docker installed, or if you are not a developer. You don't need VS Code or any IDE either.

Prerequisites:

- Git
  - Authenticated to GitHub if you plan on contributing
- Ruby 3.3 or newer. This should include bundle.

Confirm requisites are met with:

```sh
C:\Users\mks>git -v
git version 2.50.1.windows.1

C:\Users\mks>ruby -v
ruby 3.4.5 (2025-07-16 revision 20cda200d3) +PRISM [x64-mingw-ucrt]

C:\Users\mks>bundle -v
Bundler version 2.6.9
```

Clone the repo:

```sh
git clone git@github.com:Mukundks2004/MukundsBlog.git

cd .\MukundsBlog\

bundle install

code .
```

To serve the site:

- `./tools/run.sh`

To build the site:

- `./tools/test.sh`

## Contributing

1. Create a new branch off `main`. The branch must meet the pattern: `^(add/|edit/|admin/|dependabot//).+`. Add is for adding a post, edit is for editing a post, admin is for other non-post changes, and dependabot is for version changes. Other branches cannot be pushed to remote.

1. To add a blog post, add a file in `./_posts/`. The filename has to match the pattern `YYYY-MM-DD-dash-separated-title.md`, so jekyll can recognise them as posts. Every post needs to have a YAML header with the format below. If you are unsure, just copy the sample file `./_drafts/YYYY-MM-DD-dash-separated-title.md` and change the details.

   ```yaml
   ---
   title: Title
   date: 2024-12-18 17:00:00 +1100

   categories: [Misc]
   tags: [misc]
   image:
     path: /assets/img/image.png
   ---
   ```

1. After you are satisifed with your changes, push to remote and create a new PR. This PR must match the pattern `^(Admin|Add|Edit|Bump):\ .+` (corresponding to the branch name), merge will not be allowed until it is. When you merge, the commit name should be the same as the PR name (this is currently not enforced).

1. After you merge, a CI build will run.

## Deploying

Deployments are manual. To deploy:

1. Go to the `Actions` tab
1. Select `Deploy` in the left-hand sidebar
1. Click the green `Run workflow` button

## Hosting Images

If you want images in your blog, or other binary files, **do not commit them to source code even if they are small**. Instead, upload them to the R2 bucket located at `https://img.mukunds.blog/`.

![R2](https://img.mukunds.blog/readme/R2.png)
