# spaces-viewer rename fix (GitHub username migration, Dec 2026)

These `/spaces/<slug>` pages live in R2 (`spaces-viewers/models/<slug>/index.html`), not in git.
The live copies loaded their UI icons from `raw.githubusercontent.com/<old-owner>/...`, which
stops working once the GitHub account is renamed and the old name is claimed by the holder org.

`<slug>/index.html` here is the live page (fetched Dec 8 2026) with only those icon URLs
changed to `/assets/shared-icons/...`. Those files ship with the spcprt.com site itself
(`web/public/assets/shared-icons/`, byte-identical copies), so the pages stay same-origin
and do not depend on the account name.

Order (nothing here has been published):
1. Merge this branch so spcprt.com serves `/assets/shared-icons/...` (check
   `curl -sI https://spcprt.com/assets/shared-icons/FigmaSVGButtons/NorthOutline.svg` = 200).
2. Run `./publish.sh` (needs wrangler logged in to the Spaceport Cloudflare account). It
   overwrites only `models/<slug>/index.html` for the slugs below.
3. Re-run `rename-check runtime` (computing-fabric) for the spaces pages: all must be GREEN.
Rollback: the pre-change pages are saved on Pluto in `~/migration-work/sweep-dec8/r2-backup/`.

Red Arrow Ranch (`red-arrow-ranch-7lyy`) is prepared in the Red-Arrow-Ranch repo
(branch `agent-12082026-rename-Red-Arrow-Ranch-main`, folder `spaces-r2/`) because it also
needs its tap-dot photos uploaded.
