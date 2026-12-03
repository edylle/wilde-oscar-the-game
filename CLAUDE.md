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

Before opening or updating a pull request that **changes code**, run a SonarQube analysis and fix new issues (bugs,
vulnerabilities, security hotspots, code smells). Mention the result in the PR description. Docs-only PRs are exempt.

Sonar isn't set up yet, because there's no code. **Set it up as part of the first code PR:**

- **Local analysis (what Claude runs before a PR):** SonarQube Community Build in Docker plus the scanner:
  - `docker run -d --name sonarqube -p 9000:9000 sonarqube:community`
  - Use the npm scanner `npx @sonar/scan` (no global install), with a `sonar-project.properties` file at the repo root.
  - The token stays in an environment variable (`SONAR_TOKEN`), never in the repo.
- **In the editor (optional):** the *SonarQube for IDE* extension (formerly SonarLint) for live feedback in VS Code.
- **On GitHub (optional, later):** SonarQube Cloud is free for public repos and can comment on every PR. It's worth
  adding once there's real code. If the repo goes private, it stops being free, so local analysis stays the baseline.

Before relying on these commands, check Sonar's current docs: tool names and image tags change.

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
