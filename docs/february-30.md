# February 30 is a Monday, according to Node.js

Try this in a terminal.

```sh
node -p "new Date('2026-02-30T00:00:00Z').toISOString()"
# 2026-03-02T00:00:00.000Z
```

Imagine importing a CSV of invoices. A malformed February date silently moves an invoice into March. A test that checks only whether the timestamp is finite will pass.

## Give the reviewer a different job

Here is a small exercise for two coding agents. Give each the same contract. Ask the reviewer to write counterexamples before reading the implementation. That gives you a way to tell whether the review actually caught anything.

The contract accepts exactly four digits for the year (including 0000), two for the month and two for the day, separated by hyphens. The calendar date must exist. Reject timestamps, offsets and surrounding whitespace.

In [Duetto](https://duettocode.com/download.html?utm_source=github&utm_medium=organic&utm_campaign=jan27&utm_content=date_lab), start `team` in an empty scratch project with Claude Code and Codex enabled. Open the panel with **Alt+3** and paste this goal.

> Claude Code, implement and export validDate in date.mjs. Codex, independently write a Node test in date.test.mjs using node:assert/strict. Only edit your own file. Accept real Gregorian dates in exactly YYYY-MM-DD, years 0000 through 9999. Reject all other input. Codex, before reading date.mjs, record your expected results for leap centuries, month boundaries and malformed input on the board. Once both files are ready, run node date.test.mjs. Show any failing input. Claude, fix the implementation if needed. Codex, run the tests again. Report commands and actual output. No packages, commits or pushes.

**A useful check on the reviewer:** temporarily replace the function body with `return Number.isFinite(Date.parse(s));` and rerun the tests. They should fail. Restore the implementation. If both versions pass, look at which invalid dates the tests actually cover.

## A reference implementation you can run without Duetto

Save as `check.mjs` and run `node check.mjs`.

```js
import assert from 'node:assert/strict';

function validDate(s) {
  if (typeof s !== 'string' || !/^[0-9]{4}-[0-9]{2}-[0-9]{2}$/.test(s)) return false;
  const d = new Date(s + 'T00:00:00Z');
  return Number.isFinite(d.getTime()) && d.toISOString().slice(0, 10) === s;
}

for (const s of ['2024-02-29', '2000-02-29', '2026-04-30', '0000-01-01'])
  assert.equal(validDate(s), true, s);

for (const s of ['2026-02-30', '1900-02-29', '2026-04-31', '2026-13-01',
                 '2026-2-03', '2026-02-03T00:00:00Z', '2026-01-01 ', null])
  assert.equal(validDate(s), false, String(s));

console.log('12 checks passed');
```

The shape check excludes other date formats. UTC keeps the comparison independent of the machine’s local timezone. The round trip catches a date that was normalized into another month. The finite check keeps invalid dates away from `toISOString()`, which would throw.

The reference script passed all 12 checks on Node.js 24.24.0 in UTC, Asia/Kuala_Lumpur and America/Los_Angeles. Those are results for the script above. The two-agent exercise is yours to try.

[Explore a related sample session in the browser](https://ambartsumov.github.io/duetto/?demo) · [Duetto setup and usage](../README.md)

