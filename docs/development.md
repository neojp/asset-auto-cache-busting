# Development

## Making a release

1. Set the new version in three places: `Version` in `asset-auto-cache-busting.php`, and `Stable tag` and a changelog section in `readme.txt`.
2. Check that `Tested up to` in `readme.txt` is the current WordPress version. Plugin Check fails if it's older.
3. Commit, then push a tag with the same version:

```bash
git tag v1.1.0
git push origin main v1.1.0
```

GitHub Actions does the rest:

```mermaid
flowchart LR
    T[Push a tag] --> C{Do the version,<br/>PHP and Plugin Check<br/>checks pass?}
    C -->|No| X[Nothing is published]
    C -->|Yes| W[WordPress.org<br/>trunk and tag]
    W --> G[GitHub release<br/>with the install zip]
```

The GitHub release notes are the commit messages since the previous version, so write those for people who use the plugin.

## Things to know

- The repository needs two Actions secrets: `WP_SVN_USERNAME` and `WP_SVN_PASSWORD`. The password is the SVN one from the WordPress.org account settings, not the login password.
- A version that is already on WordPress.org is skipped, so fixing one means releasing a new version.
- `tools/build-zip.sh` lists the files that are published. Add new plugin files there.
- The icon, banner and screenshots go in `.wordpress-org/`. They are uploaded with the next version.
