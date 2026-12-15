// Writes customer-links.md: one personal link and a ready-to-paste WhatsApp message per customer.
// Usage, once the site is online:  node tools/links.mjs https://your-site.netlify.app
import { readFileSync, writeFileSync } from 'node:fs';
import { fileURLToPath } from 'node:url';
import { dirname, join } from 'node:path';

const root = join(dirname(fileURLToPath(import.meta.url)), '..');
const base = (process.argv[2] || '').replace(/\/+$/, '');
if (!/^https?:\/\//.test(base)) { console.error('Give the site address, e.g. node tools/links.mjs https://ashtonljy.github.io/Doughton_wrapped'); process.exit(1); }

const { leaderboard } = JSON.parse(readFileSync(join(root, 'data', 'doughton-data.json'), 'utf8'));
const key = s => s.toLowerCase().normalize('NFKD').replace(/[^a-z]/g, '');
const rows = leaderboard.map(([name]) => {
  const link = `${base}/#${key(name)}`;
  return `## ${name}\n\n${link}\n\n> Hi ${name}! Thank you for ordering from Doughton this year. I made you a little recap of your year in sourdough: ${link}\n`;
});
const out = `# Personal Doughton Wrapped links\n\nEach link opens that customer's story straight away. Anyone can still type any name on the start page.\n\nGeneral link for Instagram and group chats: ${base}/\n\n${rows.join('\n')}`;
writeFileSync(join(root, 'customer-links.md'), out);
console.log(`Wrote customer-links.md with ${rows.length} links.`);
