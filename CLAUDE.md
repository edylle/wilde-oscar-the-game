# CLAUDE.md

Guidance for Claude (and anyone else) working on this repository.

## What this is

A free browser game for the Calgary indie rock band **Wilde Oscar** (https://wildeoscar.com/), built to promote their
show at **Capitol Music Club, Saskatoon, on March 13, 2027**. The story follows the band's unreleased songs **"Saskatoon
by 11"** (the plot: a road trip from Calgary to Saskatoon) and **"Dude Let's Go"** (the energy: title screen, the
"crank the radio" boost).

**Status: planning.** The plan lives in [docs/GAME_PLAN.md](docs/GAME_PLAN.md). Read it before doing anything; it
holds the story, the chapters, the characters, the promotion, and the open questions for the band. Keep it up to date
when decisions are made.

### The band (selectable characters)

| Member | Role |
|---|---|
| Neil Cooke | Lead vocals, rhythm guitar. Wrote the lyrics. |
| Mike Lowes | Guitar, backing vocals |
| Edylle "Eddy" Landy | Lead guitar. Owns this repo and works with Claude on it. |
| Marc Kelley | Drums |
| Barry Taitinger | Bass, backing vocals |

Personalities, in-jokes, and most of the jokes come from a band brainstorm. Don't invent personal traits for real
people. Leave placeholders and ask.

## Hard rules

### This repository is public, and the songs are unreleased

- **Never commit audio, stems, or lyric files.** The originals live outside the repo, in
  `/Users/edylle/Music/wilde-oscar-the-game/`. `.gitignore` blocks common audio and document formats. Don't weaken it.
- **Never quote the unreleased lyrics** in code, docs, commits, PRs, or issues. Describe the story in your own words.
- When audio is needed for development, load it from a local path outside the repo (an ignored folder or an
  environment variable), never a committed file. At launch, the audio is added once the songs are out, or served from
  private storage.

### Tone and sensitivities

- The game must be **fun and funny**. Every stop needs at least one joke.
- **Chad** is an old friend of Neil, not a band member. **Chad's mom has passed away.** She's shown warmly, only in
  the way Neil approves, and jokes are never at her expense.
- The coffee shop is a **parody** that reminds people of Tim Hortons without using their name, logo, cup design, or
  trademarked phrases ("Double-Double", "Roll Up the Rim").
- The driver never drinks, and the beer stays in the cooler until after the show. Speeding is a risk that gets
  punished, never a reward.
- The Rosetown girl is fictional and treated kindly.
- Don't present real people or organizations in a way they haven't agreed to.

## Workflow

- Every change goes on a **new branch** and gets a **pull request** against `main`. Never merge a pull request:
  Eddy merges.
- End commit messages and PR descriptions with the attribution lines Claude Code provides.

### Code quality: SonarQube before every PR

Before opening or updating a pull request that **changes code**: `npm run check` passes, and there are **no SonarQube
issues** in the files you changed. If a rule gives a false positive, disable it on that line with a comment saying
why, and mention it in the PR. Docs-only PRs are exempt.

It isn't set up yet, because there's no code. **Set up the rest in the first code PR,** the same way as
`the-carnage-racing-game` (a sibling repo on this machine; copy from it):

- **SonarQube rules inside ESLint:** `eslint-plugin-sonarjs` (SonarSource's own JS/TS rules, the same ones *SonarQube
  for IDE* uses) with its `recommended` config, next to `typescript-eslint` strict. Sonar issues then fail `npm run
  lint`, `npm run check`, and CI. No SonarQube server, no token.
- **`npm run check`** = lint + typecheck + unit tests + build + e2e smoke.
- **Claude Code hooks** (already in place, in `.claude/settings.json` and `.claude/hooks/`; they do nothing until
  `package.json` exists):
  - `post-edit-lint.sh` (PostToolUse on Edit/Write) lints each edited `.ts`/`.js` file and reports SonarJS/ESLint
    problems right away.
  - `pre-pr-check.sh` (PreToolUse on Bash) runs `npm run check` before every `gh pr create` and blocks the PR if it
    fails. It skips the check when the branch only changes Markdown files.
  - Never bypass or edit either hook to get a PR through.
- **Pre-commit hook** (simple-git-hooks + lint-staged) running ESLint and Prettier on staged files.
- **GitHub Actions CI** running `npm run check` on pull requests and on `main`.
- **Editor (optional):** the *SonarQube for IDE* extension (formerly SonarLint) for live feedback in VS Code. Its
  diagnostics are extra: an empty list doesn't prove a file was checked. The ESLint run is the real check.

### Versions: always the latest LTS

When adding or upgrading a runtime, framework, or library:

- Use the **latest LTS (long-term support)** version when the project has an LTS line (for example Node.js: the newest
  release marked *Active LTS*, not the *Current* line).
- When a project has no LTS line (most npm libraries, such as Phaser, Vite, TypeScript), use the **latest stable**
  release, never a beta, RC, or nightly.
- **Look the version up at the time** (nodejs.org release schedule, npm registry, official docs). Don't trust memory.
- Pin it: `.nvmrc` and `"engines"` in `package.json` for Node; exact or caret versions in `package.json`, with the
  lockfile committed.
- When a new LTS comes out, propose the upgrade in its own PR.

## Planned tech (not started)

- Browser game, **mobile first**, no install. Likely **Phaser + TypeScript + Vite**, hosted as a static site (GitHub
  Pages, Netlify, or Cloudflare Pages).
- Adaptive music from the **stems** (the band can provide them): drums only when stopped, full band when the radio's
  cranked, guitar solo during the boost.
- A small backend or form service only for the ticket draw (see the plan, section 5b). That's the only personal data;
  it needs a privacy note and a separate, unticked mailing-list opt-in.
