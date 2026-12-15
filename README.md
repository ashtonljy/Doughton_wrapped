# Doughton Wrapped 2026

A year-in-review story for Doughton by Ashton customers. A customer types their name (or opens their personal link) and taps through seven story slides, ending on a summary card they can save and post.

Live site: https://ashtonljy.github.io/Doughton_wrapped/

## What's in this folder

| Path | What it is | In the GitHub repo? |
|---|---|---|
| `docs/` | The website: `index.html` plus `img/`. GitHub Pages serves this folder. | Yes |
| `data/doughton-data.json` | Full data from the spreadsheet, including amounts spent | **No, kept out by `.gitignore`** |
| `customer-links.md` | Personal link and message for each customer | No, kept out by `.gitignore` |
| `source-photos/` | Original photos | Yes |
| `tools/build-data.mjs` | Copies names, order counts and ranks (no amounts) from the data file into `docs/index.html` | Yes |
| `tools/make-images.ps1` | Resizes `source-photos/` into `docs/img/` | Yes |
| `tools/links.mjs` | Makes `customer-links.md` | Yes |
| `tools/serve.mjs` | Local preview at http://localhost:5173 | Yes |

## Putting it online (GitHub Pages)

1. On GitHub, open the repo, then **Settings → Pages**.
2. Under **Build and deployment**, set **Source** to **Deploy from a branch**.
3. Set **Branch** to `main` and the folder to `/docs`, then **Save**.
4. Wait a minute or two. The page shows "Your site is live at https://ashtonljy.github.io/Doughton_wrapped/".

To update the site later, change files in `docs/`, then commit and push. GitHub republishes within a few minutes.

## Getting it to customers

1. **Post and pin the general link in your Telegram channel**: https://ashtonljy.github.io/Doughton_wrapped/. Everyone in the channel sees every post, so don't post personal links there.
2. **Optional: message each customer their own link** (from `customer-links.md`). A link like `…/#dorothy` opens Dorothy's story straight away.
3. **Ask customers to tap Save my card** and post it on their Instagram story, tagging Doughton.
4. **Make it a pre-order moment.** The note slide ends with an "Order your next loaf" button that opens Ashton's Telegram.

## Things to change in `docs/index.html`

Look for the block marked `Things Ashton can change`:

- `orderLink`: where "Order your next loaf" goes. Now `https://t.me/ashtonljy` (Telegram). Any web link works; empty hides the button.
- `note`: the message on the "A note from Ashton" slide. `{name}` is replaced with the customer's name.
- `noteNames`: a nickname to use in the note instead, keyed by lowercase name with no spaces or dashes. Charisse is "Day 1".
- `notes`: personal notes that replace the shared one. Boon Hee, Dorothy and Pepin have their own.
- `PHOTOS`: the caption shown on each photo print. Check the flavour captions are right.

To change the numbers, edit `data/doughton-data.json` and run `node tools/build-data.mjs`.

## Privacy

- Amounts spent are never published: the page only holds names, order counts and ranks, and the data file stays off GitHub.
- Anyone with the address can type any customer's first name and see that customer's dates, order count and rank.
