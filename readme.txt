=== Asset Auto Cache Busting ===
Contributors: neojp
Donate link: https://ko-fi.com/neojp
Tags: cache, performance, assets, scripts, styles, optimization, developer-tools
Requires at least: 6.0
Tested up to: 7.0
Stable tag: 1.0.0
Requires PHP: 7.0
License: GPLv2 or later
License URI: https://www.gnu.org/licenses/gpl-2.0.html

Automatically appends the file's last-modified time (mtime) as the version query string for enqueued scripts and styles, ensuring effective cache-busting.

== Description ==

Stop worrying about manually bumping version numbers every time you make a change to your CSS or JS files. Asset Auto Cache Busting ensures your users always see the latest version of your assets by dynamically appending the file's modification time (mtime) as the `ver` query parameter.

WordPress typically versions assets using a static theme or plugin version number. If you forget to update that number, browsers and caching layers may continue serving stale files. This plugin automates the process, ensuring that as soon as you save a change to a file on disk, the browser sees a new version string and fetches the fresh file.

= Plugin Homepage =
[Asset Auto Cache Busting on GitHub](https://github.com/neojp/asset-auto-cache-busting/)

= Key Features =

* **Automatic Cache Busting:** Leverages `filemtime()` to update asset versions instantly upon modification.
* **Safe and Selective:** Automatically ignores external URLs, CDNs, and files not found on the local server to prevent broken requests.
* **Lightweight:** Written with modern PHP namespaces and zero dependencies.
* **Zero Configuration:** Activate it, and it works for all properly enqueued WordPress assets.

= How it Works =

The plugin intercepts asset enqueues, maps the URL to a local filesystem path, and appends the file's last-modified timestamp to the query string.

== Installation ==

1. Upload the `asset-auto-cache-busting` folder to the `/wp-content/plugins/` directory.
2. Activate the plugin through the 'Plugins' menu in WordPress.
3. That's it! All enqueued scripts and styles will now use their actual file modification time for versioning.

== Frequently Asked Questions ==

= Does this work with minified files? =
Yes. As long as your minification process updates the file on the server, this plugin will detect the new timestamp and update the version string accordingly.

= Does this work on managed hosting platforms? =
Yes. This plugin has been tested and verified to work seamlessly on enterprise-managed WordPress environments, including:
* **Pantheon:** Integrates perfectly with their global CDN and Varnish-based edge caching.
* **WP Engine:** Fully compatible with their proprietary caching layers, ensuring that your asset updates are purged and refreshed as expected across their architecture.

= Does this affect files loaded from a CDN? =
No. The plugin verifies the host of the asset URL. If the asset is served from a different domain (like a CDN), it leaves the URL untouched.

= Will this slow down my site? =
The plugin performs a simple filesystem `stat` check to get the file modification time. In almost all environments, this is extremely fast and adds negligible overhead.

However, if you are using advanced caching layers, keep in mind:

* **Page Caching (e.g., Varnish, Nginx FastCGI Cache):** Since this plugin modifies the asset URL by changing the query string (e.g., `?ver=123456789`), the page cache will treat this as a unique URL. This ensures that when you update a file, the cache is effectively "busted" and users receive the new version immediately.
* **Edge Caching (e.g., Cloudflare, CloudFront):** If you use a CDN, these services will also respect the new query string. When the version string updates, the CDN will see it as a "cache miss" and fetch the fresh file from your server.

== Support & Contributing ==

= Issues =
If you encounter any bugs or have feature requests, please submit them via the [GitHub Issues tracker](https://github.com/neojp/asset-auto-cache-busting/issues).

= Contributing =
Contributions are always welcome! Whether it’s a bug fix, documentation improvement, or a new feature, feel free to submit a pull request on [GitHub](https://github.com/neojp/asset-auto-cache-busting/).

= Donations =
If this plugin has helped you save time or improved your workflow, consider supporting its development:
[https://ko-fi.com/neojp](https://ko-fi.com/neojp)

== Screenshots ==

1. The plugin operates automatically in the background. No settings page is required; it simply works upon activation.

== Changelog ==

= 1.0.0 =
* Initial release.

== Upgrade Notice ==

= 1.0.0 =
* This is the initial release of Asset Auto Cache Busting. No special upgrade steps are required.

== Author ==
This plugin is developed and maintained by **Joan Piedra** ([@neojp](https://profiles.wordpress.org/neojp/)). You can find more of my work at [https://joanpiedra.com/](https://joanpiedra.com/)

== Sponsored by ==
This plugin is proudly maintained and sponsored by [256bits.dev](https://256bits.dev/)