# Hosting Images

If you want images, or other binary files, in your post, **do not commit them to source control even if they are small**. Instead upload them to the R2 bucket `blog-images` located at `https://img.mukunds.blog/`.

![R2](https://img.mukunds.blog/readme/R2.png)

Images, videos, etc. for a post should go under `posts/YYYY/MM/{post-slug}/`. 

## Getting the URL

The first step is upload the file and getting the URL. The recommended method of asset upload is using the automated asset upload task.

### Method 1: Automated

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

The recommended method of uploading assets is via the `Upload Asset` task.

Requisites:

- [`.r2.env` file with details filled in](#setup)

1. Ensure the post is already created.
2. Run `Ctrl + Shift + P -> Tasks: Run Task -> Upload Asset`.
3. Enter the post's title or slug in the first prompt, then image absolute path in the second. If the asset or the post named doesn't exist, the task will error.
    1. You can alternatively run the script that the task wraps directly. On Linux:

    ```sh
    bash tools/upload_asset.sh "{post name}" {path-to-image} {path-to-other-image}
    ```

    1. Or Windows:

    ```powershell
    & "C:\Program Files\Git\bin\bash.exe" tools/upload_asset.sh "{post name}" "$HOME\Downloads\demo.mp4"
    ```

After the task/script runs, the terminal will print the asset path. Select and right click or `Ctrl + C` to copy it. If you accidentally close the terminal, you can reconstruct the path as `/posts/{YYYY}/{MM}/{slug}/{filename}`.

### Manual Upload

This is not recommended because you might accidentally put it in the wrong directory (although this won't break anything, it is bad practice).

1. Log into the [Cloudflare dashboard](https://dash.cloudflare.com/)
1. Navigate to the bucket
1. Upload the asset directly.
1. Use the object key prefixed with `/` as the asset path.

![Getting URL from Cloudflare](https://img.mukunds.blog/readme/url.png)

## Usage

Once you have uploaded the image, use its 'root relative' path in posts. On build, all these paths are prefixed with `cdn` from `_config.yml` and turned into full urls.

In frontmatter:

```yaml
image:
  path: "/posts/YYYY/MM/post-slug/image.jpg"
```

Or markdown:

```markdown
![Name for Accessibility](/posts/YYYY/MM/post-slug/image.jpg)
```

For videos and audio, use the media includes so their paths are also resolved against `cdn`.

Video:

```liquid
{% include embed/video.html src='/posts/YYYY/MM/post-slug/video.mp4' %}
```

For audio, specify the MIME type (usually `audio/mpeg` for MP3 or `audio/wav` for WAV).

```liquid
{% include embed/audio.html src='/posts/YYYY/MM/post-slug/audio.mp3' type='audio/mpeg' %}
```
