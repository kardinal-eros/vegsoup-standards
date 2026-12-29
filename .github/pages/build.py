#!/usr/bin/env python3
"""Build the website from README.md and the README.md of each folder.

usage: python3 .github/pages/build.py <output folder>

The files are rendered by GitHub itself (command line tool gh), so the website
looks like the README in the repository. Links to folders and files of the
repository point to GitHub, because the website only contains the pages.
"""
import glob, html, os, posixpath, re, shutil, subprocess, sys, urllib.parse

REPO = "kardinal-eros/vegsoup-standards"
BLOB = "https://github.com/%s/blob/master/" % REPO
TREE = "https://github.com/%s/tree/master/" % REPO
PAGES = {"README.md": ""}  # source: address, without blanks in the address
for f in sorted(glob.glob("*/README.md")):
    PAGES[f] = os.path.dirname(f).replace(" ", "-") + "/"
SHORT = {"austrian standard list 2008": "Standard list", "austrian bryophytes checklist 2026": "Bryophytes",
         "ellenberg indicator values austria": "Indicator values", "red data books": "Red lists",
         "vegetation of europe": "Vegetation of Europe"}  # folders shown in the navigation

CSS = """
:root { color-scheme: light dark; --fg: #1f2328; --bg: #fff; --soft: #f6f8fa; --line: #d1d9e0; --muted: #59636e; --link: #0969da; }
@media (prefers-color-scheme: dark) { :root { --fg: #f0f6fc; --bg: #0d1117; --soft: #151b23; --line: #3d444d; --muted: #9198a1; --link: #4493f8; } }
body { margin: 0; background: var(--bg); color: var(--fg); font: 16px/1.5 -apple-system, "Segoe UI", "Noto Sans", Helvetica, Arial, sans-serif; overflow-wrap: break-word; }
nav, main { max-width: 860px; margin: 0 auto; padding: 16px 20px; }
nav { display: flex; flex-wrap: wrap; gap: 4px 20px; border-bottom: 1px solid var(--line); }
a { color: var(--link); }
h1, h2 { border-bottom: 1px solid var(--line); padding-bottom: .3em; line-height: 1.25; }
h1 { font-size: 1.9em; } h2 { font-size: 1.45em; margin-top: 1.6em; }
img { max-width: 100%; height: auto; }
code, pre { font: 85% ui-monospace, Menlo, Consolas, monospace; background: var(--soft); border-radius: 6px; }
code { padding: .2em .4em; } pre { padding: 16px; overflow-x: auto; } pre code { padding: 0; font-size: 100%; }
table { border-collapse: collapse; display: block; max-width: 100%; overflow-x: auto; margin: 0 0 16px; }
th, td { border: 1px solid var(--line); padding: 6px 13px; text-align: left; vertical-align: top; }
tr:nth-child(even) td { background: var(--soft); }
img[align=right] { margin: 0 0 12px 24px; }
@media (max-width: 600px) { img[align=right] { float: none; display: block; margin: 0 0 16px; } }
blockquote { margin: 0 0 16px; padding: 0 1em; color: var(--muted); border-left: .25em solid var(--line); }
"""


def render(path):
    with open(path, encoding="utf-8") as f:
        text = f.read()
    r = subprocess.run(["gh", "api", "markdown", "-f", "mode=markdown", "-F", "text=@-"],
                       input=text.encode("utf-8"), stdout=subprocess.PIPE, check=True)
    return r.stdout.decode("utf-8").replace("user-content-", "")


def rewrite(body, source, out):
    here = posixpath.dirname(source)
    root = "../" * PAGES[source].count("/")

    def one(m):
        attr, url = m.group(1), html.unescape(m.group(2))
        if re.match(r"[a-z][a-z0-9+.-]*:|//|#", url, re.I):
            return m.group(0)
        url, _, frag = url.partition("#")
        path = posixpath.normpath(posixpath.join(here, urllib.parse.unquote(url)))
        if not os.path.exists(path):
            print("::warning::%s: link to missing file %s" % (source, path))
            return m.group(0)
        if attr == "src":
            os.makedirs(os.path.join(out, posixpath.dirname(path)), exist_ok=True)
            shutil.copy(path, os.path.join(out, path))
            new = root + urllib.parse.quote(path)
        elif path == "." or path in PAGES or path + "/README.md" in PAGES:
            page = "README.md" if path == "." else path if path in PAGES else path + "/README.md"
            new = (root + PAGES[page]) or "./"
        else:
            new = (TREE if os.path.isdir(path) else BLOB) + urllib.parse.quote(path)
        return '%s="%s"' % (attr, html.escape(new + ("#" + frag if frag else "")))

    return re.sub(r'\b(href|src)="([^"]*)"', one, body)


def main(out):
    for source, address in PAGES.items():
        body = render(source)
        # the link to the website is only needed in the repository
        body = re.sub(r"<p[^>]*>This page is also available as a .*?</p>\n?", "", body)
        # GitHub wraps images in a link to the image file, which is not needed here
        body = re.sub(r'<a [^>]*href="[^"]*"[^>]*>(<img [^>]*>)</a>',
                      lambda m: m.group(0) if "creativecommons" in m.group(0) else m.group(1), body)
        # images of other sites: original address instead of the image proxy of GitHub
        body = re.sub(r'src="https://camo[^"]*" data-canonical-src="([^"]*)"', r'src="\1"', body)
        body = rewrite(body, source, out)
        title = re.search(r"<h1[^>]*>(.*?)</h1>", body, re.S)
        title = re.sub(r"<[^>]+>", "", title.group(1)).strip() if title else "vegsoup-standards"
        root = "../" * address.count("/") or "./"
        links = [(root, "vegsoup-standards")]
        links += [(root + PAGES[k + "/README.md"], v) for k, v in SHORT.items()]
        links += [("https://github.com/" + REPO, "Files on GitHub")]
        nav = "".join('<a href="%s">%s</a>' % x for x in links)
        os.makedirs(os.path.join(out, address), exist_ok=True)
        with open(os.path.join(out, address, "index.html"), "w", encoding="utf-8") as f:
            f.write('<!DOCTYPE html>\n<html lang="en">\n<head>\n<meta charset="utf-8">\n'
                    '<meta name="viewport" content="width=device-width, initial-scale=1">\n'
                    "<title>%s</title>\n<style>%s</style>\n</head>\n<body>\n"
                    '<nav>%s</nav>\n'
                    "<main>\n%s\n</main>\n</body>\n</html>\n" % (title, CSS, nav, body))


if __name__ == "__main__":
    main(sys.argv[1])
