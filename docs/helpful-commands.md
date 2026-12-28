# Helpful Commands

If you are working within a repo that is already set up, here are some commands that may help during development. These are all customised variants of the `Run Jekyll Server` task.

## Live Reload the Browser

```sh
bundle exec jekyll serve -l
```

## Include Drafts

```sh
bundle exec jekyll serve -l -D
```

## Build Into `_site/`

```sh
bundle exec jekyll build
```

## Delete `_site/`

Use this when something looks stale. It deletes the `./jekyll-cache` folder.

```sh
bundle exec jekyll clean
```

## Report Configuration and Content Problems

```sh
bundle exec jekyll doctor
```

## Useful Flags

```sh
--drafts                  # inlcude `_drafts/` folder.
--future                  # include posts dated in the future. These are not generated otherwise.
--port XXXX               # serve at a specific port (if 4000 is taken).
--limit_posts N           # build only the N most recent posts.
--trace                   # show a full backtrace on errors.
--config a.yml,b.yml      # load multiple config files- later ones override earlier ones.
```
