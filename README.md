# Xueying Luo — Quarto Portfolio (clean version)

This folder contains the Quarto website and a separate proposal document.
The proposal is **not** a page on the public portfolio.

## 1. Render the proposal with the RStudio Render button

1. Open `M10.Rproj` in RStudio.
2. In **Files**, open **`proposal/portfolio-proposal.qmd`** (not a copy in the M10 root).
3. Click **Render** at the top of the source editor.
4. Check that `proposal/portfolio-proposal.html` opens in the viewer/browser.

The `proposal/_quarto.yml` file declares a small *default* Quarto project.
This prevents the website preview server from trying to serve the proposal
from the `docs/` folder, which caused the earlier localhost "Not Found" error.

If RStudio still has an old preview running, press **Control+C** in its Terminal,
close old localhost tabs, reopen the QMD, and click Render again.

Or, from the M10 Terminal, run:

```bash
quarto render proposal/portfolio-proposal.qmd --to html
```

For the **M10 project proposal submission**, upload these *two files*:

- `proposal/portfolio-proposal.qmd`
- `proposal/portfolio-proposal.html`

## 2. Render and preview the public website

From the Terminal opened in `M10`:

```bash
quarto render
quarto preview
```

Your website output goes to `docs/`. Open `docs/index.html` directly if you
need to check the generated output without the Quarto preview server.
The `docs/` folder in this ZIP contains the latest output saved in your
original upload; it has **not been regenerated here**. Render it on your Mac.

## 3. What's inside

- `index.qmd`: home and featured work
- `digital-marketing.qmd`: multiple marketing projects
- `marketing-analytics.qmd`: analysis projects, planned GA4 report, Revealjs
- `resume.qmd`: current Markdown résumé
- `buhi-presentation.qmd`: Revealjs source
- `case31-dashboard.qmd`, `dashboard.qmd`, `data/`: Case 31 R dashboard and workbook
- other `.qmd` case studies: SEO, Buhi, orthodontics, Golf Performance Lab
- `site.scss`: the website's colors, fonts, and basic layout styling
- `proposal/`: separate Quarto project for the submission document

## 4. What I cleaned

Removed `.quarto/` render cache, `.Rproj.user/` RStudio state, `.Rhistory`,
`__MACOSX` metadata, redundant root `site_libs/` output, redundant `styles.css`,
and the old proposal HTML in the M10 root. I merged basic CSS into `site.scss`.
I removed the reference to a missing `dashboard.scss` file and kept the built-in
Cosmo dashboard theme, without changing any analysis code.

`docs/` is retained because it holds the existing rendered site, Revealjs
assets, generated R plots, and related files needed for publishing. Generated
font binaries are excluded from this ZIP; Quarto regenerates them on your Mac.
The `proposal/` directory is in `.gitignore` so it is not pushed with the
public portfolio when you run `git add .`.

## 5. What's not done yet for the **final** website project

- A Vitae-generated CV; the current resume is Markdown only.
- Publish to Netlify with updates driven by GitHub (GitHub Pages output alone
  does not meet the stated Netlify requirement).
- Configure and test GA4, verify/index in GSC, link GA4 and GSC, enable
  GA4-to-BigQuery export, publish a Looker Studio report and a Quarto findings page.
- Review client-related content before putting it on a public site.

These are not required to be implemented for the **proposal submission**.
