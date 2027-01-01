# Getting Started

Getting started takes only 5 - 10 minutes. You can run the blog, using both dev containers or native development, on both Windows and Linux.

Note that whether you use containers (that require VS Code) or native development (that doesn't), using VS Code to make changes is preferable because this enables you to use 'tasks' to do things like create posts and merge changes. Tasks are only possible to run in VS Code, but they all have underlying scripts that you can run directly.

## Method 1: Dev Containers

This it the recommended method of running the blog locally. If you are a developer you should use this method.

Requisites:

- Internet Access
- At least 5 Gb of disk and 4 Gb RAM

- Git
- Docker
- VS Code

### Setup

1. Open VS Code. You will be prompted to install 'Dev Containers' if you don't already have it.
1. `Ctrl + Shift + P` and run `Dev Containers: Clone Repository in Container Volume...`
1. Search for `Mukundks2004/MukundsBlog`
1. Select branch `main`
1. Wait for the build. The first time it will pull a 2.5 GB image and installs required gems, which may take a few minutes. The bottom left corner will display a blue tab reading `Dev Container: Blog`
1. Confirm `git config user.name` and `git config user.email` are correct

![Progress](https://img.mukunds.blog/readme/dev-container-progress.png)

![Success](https://img.mukunds.blog/readme/dev-container-success.png)

To end the session, close VS Code. By default this shuts down the container.

To continue your session, instead of recloning, just open VS Code and click `File -> Open Recent -> {your container}`. This reuses volumes from the previous session.

### To Serve the Site

1. `Ctrl + Shift + P` and select `Tasks: Run Task`
1. Select `Run Jekyll Server`
1. Access the site at `http://localhost:4000`

### To Build the Site

1. `Ctrl + Shift + P` and select `Tasks: Run Task`
1. Select `Build Jekyll Site`. This is the equivalent of a production build (what gets deployed) and includes a `htmlproofer` check.

## Method 2: Native Development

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

### Native Setup

```sh
git clone git@github.com:Mukundks2004/MukundsBlog.git

cd MukundsBlog/

bundle install
```

### Confirm Requisites

Run these from the repo folder after setup. Use a terminal on Linux and Git Bash on Windows.

```sh
git --version     # any recent version
ruby -v           # 3.3 or newer
bundle -v
gh --version
bundle exec ruby -e "require 'ethon'; puts Ethon::Curl.version"    # prints a libcurl version if Ruby can load it
```

### To Serve the Site Natively

Run this in Git Bash:

- `./tools/run.sh`

### To Build the Site Natively

Run this in Git Bash:

- `./tools/test.sh`
