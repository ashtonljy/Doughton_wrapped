# Doughton Wrapped 2026

A year-in-review story for Doughton by Ashton customers. A customer types their name (or opens their personal link) and taps through seven story slides, ending on a summary card they can save and post.

## What's in this folder

| Path | What it is | Goes online? |
|---|---|---|
| `site/` | The website: `index.html` plus `img/` | **Yes, upload this folder only** |
| `data/doughton-data.json` | Full data from the spreadsheet, including amounts spent | No, keep private |
| `source-photos/` | Original photos | No |
| `tools/build-data.mjs` | Copies names, order counts and ranks (no amounts) from the data file into `site/index.html` | No |
| `tools/make-images.ps1` | Resizes `source-photos/` into `site/img/` | No |
| `tools/links.mjs` | Makes `customer-links.md`: a personal link and WhatsApp message per customer | No |
| `tools/serve.mjs` | Local preview at http://localhost:5173 | No |

## Putting it online (Netlify Drop, free, about 5 minutes)

1. Go to https://app.netlify.com/drop and sign up with a free account. Without an account, a dropped site is deleted after about an hour.
2. Drag the `site` folder onto the page. Netlify gives you an address like `https://random-name-123.netlify.app`.
3. In **Site configuration → Change site name**, rename it, for example `doughton-wrapped`, so the address becomes `https://doughton-wrapped.netlify.app`.
4. To update the site later, open **Deploys** and drag the `site` folder in again.

Other free hosts work the same way, for example Cloudflare Pages (direct upload) or GitHub Pages.

### After it's online

- In `site/index.html`, change `content="img/share-preview.jpg"` in the `og:image` line to the full address, such as `https://doughton-wrapped.netlify.app/img/share-preview.jpg`, then upload again. WhatsApp and Instagram need the full address to show the bread photo in link previews.
- Run `node tools/links.mjs https://doughton-wrapped.netlify.app` to create `customer-links.md`.

## Getting it to customers

1. **Send each customer their own link on WhatsApp** (from `customer-links.md`). A link like `…/#dorothy` opens Dorothy's story straight away. A personal message from Ashton works better than a broadcast.
2. **Post your own summary card on your Instagram story** with a link sticker to the main address. Ask customers to tap **Save my card** and post theirs, tagging Doughton. Repost the ones you're tagged in.
3. **Make it a pre-order moment.** The note slide ends with an "Order your next loaf" button that opens Ashton's Telegram. Sending before Christmas turns the recap into holiday orders.
4. **Put a QR code** for the main address on the parchment wrap or a thank-you card in the next bake.

## Things to change in `site/index.html`

Look for the block marked `Things Ashton can change`:

- `orderLink`: where "Order your next loaf" goes. Now `https://t.me/ashtonljy` (Telegram). Any web link works; empty hides the button.
- `note`: the message on the "A note from Ashton" slide. `{name}` is replaced with the customer's name.
- `noteNames`: a nickname to use in the note instead, keyed by lowercase name with no spaces or dashes. Charisse is "Day 1".
- `notes`: personal notes that replace the shared one. Boon Hee, Dorothy and Pepin have their own.
- `PHOTOS`: the caption shown on each photo print. Check the flavour captions are right.

To change the numbers, edit `data/doughton-data.json` and run `node tools/build-data.mjs`.

## Privacy

- Amounts spent are never published: the page only holds names, order counts and ranks.
- Anyone with the address can type any customer's first name and see that customer's dates, order count and rank. Consider telling customers before you share it publicly.
