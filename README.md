# lecture-pdfs

Frequently updated lecture PDFs, served via GitHub Pages at
`https://bogdan-savchynskyy.github.io/lecture-pdfs/<file>.pdf`
and linked from the homepage repo (`webpage`).

This repo deliberately keeps **only one commit**: every update replaces it,
so old PDF versions do not accumulate in the history.

## Updating a PDF

Always publish with `update.sh`, never with a normal `git commit` / `git push`:

```bash
./update.sh path/to/lecture-Applied-CO.pdf   # copy the file here and publish it
./update.sh                                  # publish whatever you changed/added in this folder
```

The script first syncs the folder with GitHub (keeping the files being
published), so running it from an out-of-date copy on another machine is safe.
It then amends the single commit and force-pushes. The new PDF is online
about a minute later.

> **Do not run `git pull` (or `git commit`/`git push`) in this repo.**
> Because every update replaces the commit, copies on different machines
> diverge; `git pull` then fails or creates a merge commit that keeps the old
> PDF versions. To just bring a copy up to date, run `./update.sh` without
> changing anything — it syncs and reports "Nothing changed" (but note: any
> files you did change or add in the folder will be published).

## Adding a new PDF

Put it in this folder, run `./update.sh`, and link to
`https://bogdan-savchynskyy.github.io/lecture-pdfs/<name>.pdf`.

## New machine

```bash
git clone git@github-iwr:bogdan-savchynskyy/lecture-pdfs.git
```
