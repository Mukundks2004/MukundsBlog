# Posts 101

## Method 1: Task

The recommended method to create a post is via VS Code tasks.

1. Ensure repo is open in VS Code
1. Ensure branch is `main` and there are no uncommitted changes with `git status`
1. Run `Create Post` task (`Ctrl + Shift + P -> Tasks: Run Task -> Create Post`)
1. Edit the created file.

## Method 2: Script

You can run the script that the task wraps directly.

1. Ensure branch is `main` and there are no uncommitted changes with `git status`
1. Run `./tools/create_post.sh {Post Name}`
1. Edit the created file.

## Method 3: Manual

You can also replicate these steps manually:

1. Create a new branch off `main`. The branch must meet the pattern: `^(add/|edit/|admin/|dependabot//).+`. 'add' is for adding a post, 'edit' is for editing a post, 'admin' is for other non-post changes, and 'dependabot' is for version changes. Other branches cannot be pushed to remote.

1. A blog post is any `.md` file in `./_posts/` that matches the pattern `YYYY-MM-DD-dash-separated-title.md`, so that Jekyll can recognise the file as a post. Every post needs to have a YAML header ([frontmatter](https://www.markdownlang.com/advanced/frontmatter.html)) with the format below.

   ```yaml
   ---
   title: Title
   date: 2024-12-18 17:00:00 +1100

   categories: [Thoughts]
   tags: [misc]
   image: # Optional, exclude if unused
     path: "/common/placeholder.jpg"
   math: true # Optional for latex, exclude if no maths
   mermaid: true # Optional for mermaid, exclude if no mermaid
   ---
   ```

1. Edit the newly created file
1. After you are satisifed with your changes, commit and push to remote.

## Linking to the Blog

For links to posts, use Jekyll's `post_url` tag with the post's path under `_posts`, without the `.md` extension:

```markdown
[Read the post]({% post_url 2025/09/2025-09-12-on-design-and-normativity %})
```

Jekyll generates a link using the configured base path and permalink, without hardcoding the domain. Keep post filenames and their paths under `_posts` stable so references continue to resolve.

For other pages, use `relative_url` so the configured base path is included:

```markdown
[About]({{ '/about/' | relative_url }})
```
