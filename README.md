# Dr. Genomic – GenomeX Learning Website (Quarto)

## Requirements
[Quarto](https://quarto.org/docs/get-started/) ≥ 1.4, R ≥ 4.2, and R packages `yaml`, `htmltools`, `knitr`, `rmarkdown`:
```r
install.packages(c("yaml", "htmltools", "knitr", "rmarkdown"))
```

## Preview
```bash
quarto preview
```

## Build
```bash
quarto render      # output in docs/
```

## Publish (free)
**GitHub Pages (manual):** `quarto publish gh-pages`
**GitHub Pages (automatic):** push to `main`; `.github/workflows/publish.yml` publishes to the `gh-pages` branch. Then set Settings → Pages → branch `gh-pages`.
Also works on Netlify / Cloudflare Pages (publish dir `docs`).
Update `site-url` in `_quarto.yml` after choosing your address.

## Edit content
| What | Where |
|---|---|
| Email, phone, WhatsApp, social URLs | `data/site.yml` (empty URL = "coming soon" placeholder) |
| Services (add new ones as list items) | `data/services.yml` |
| Portfolio projects | `data/portfolio.yml` |
| Team members and photos | `data/team.yml` |
| Biography | `about.qmd` |
| Certifications (PDFs in `assets/certificates/`) | `data/certificates.yml` |
| Colors / design | `assets/styles.css` |
| Images | `assets/img/` (add profile photo, OG image) |

## Before publishing – verify
- Test each certificate "Verify" link (built from the code printed on each certificate).
- "MD" for Sultan Sikander = Managing Director?
- Add real social URLs, profile photos, and project outcomes only where verified.
- Contact form uses `mailto:`; for a hosted form use Formspree/Web3Forms.
