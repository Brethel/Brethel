# Ko-fi page source

Desired state for https://ko-fi.com/brethel. This is not an official Ko-fi API configuration; deployment is manual.

## Workflow

1. Edit the copy in `content/`, the configuration in `page.json`, and SVG masters in `assets/` or `../branding/assets/`.
2. Run `bash ko-fi/scripts/render.sh` from the repository root (requires Inkscape).
3. Open `ko-fi/preview.html` in a browser. It is a static brand preview, not a live rendering of `page.json`; keep its copy synchronized manually.
4. Review and commit the source and desired PNG exports.
5. Upload the cover/avatar, update profile and support settings, publish/pin the welcome post, and set the social preview on Ko-fi. Use available native settings; the platform controls its own theme.
6. Check the public page on desktop and mobile. Record the deployed revision in `CHANGELOG.md`, then optionally tag the verified commit.

Never commit payment credentials, webhook secrets, donor information, or account cookies.

## Render prerequisites (Debian)

```sh
sudo apt install inkscape fonts-dejavu-core
bash ko-fi/scripts/render.sh
```

PNG files are generated artifacts, not empty placeholders. The render script replaces them intentionally. Do not edit them as masters.
