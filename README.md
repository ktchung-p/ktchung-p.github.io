# Kristian Tyn Kai Chung

Source of my academic website, **[ktchung-p.github.io](https://ktchung-p.github.io)**.

I am a theoretical condensed matter physicist working on frustrated magnetism, emergent gauge theories, and the role of symmetry in many-body physics.

- [Research](https://ktchung-p.github.io/research/)
- [Publications](https://ktchung-p.github.io/publications/)
- [Talks](https://ktchung-p.github.io/talks/)
- [CV](https://ktchung-p.github.io/cv/)

## About this repository

The site is built with [Jekyll](https://jekyllrb.com) and hosted on GitHub Pages. Pushing to `master` deploys it.

| Path | Contents |
|---|---|
| `_pages/` | Home, Research, Publications, Talks and CV pages |
| `_publications/`, `_talks/` | One Markdown file per paper or talk |
| `_data/` | News items, CV entries and the menu |
| `_figures/` | Mathematica source of figures made for the site |
| `images/`, `files/` | Figures, posters and the CV |

To preview it locally (Ruby 3.3):

```bash
bundle install
bundle exec jekyll serve -l -H localhost
```

## Credits

Based on the [Academic Pages](https://github.com/academicpages/academicpages.github.io) template, a fork of the [Minimal Mistakes](https://mademistakes.com/work/minimal-mistakes-jekyll-theme/) theme by Michael Rose. See [LICENSE](LICENSE) for the template's license.
