# Saskatoon by 11: game plan (draft v0.1)

A working document for the band. Nothing here is decided. Add ideas, cross things out, argue in the PR comments.

> **This repo is public.** The two new songs aren't out yet, so this document describes the story in its own words and
> doesn't quote the lyrics. Audio and lyric files are blocked by `.gitignore`.

---

## 1. The pitch

**It's 5 AM in Calgary. The show in Saskatoon is tonight. The band swears they'll be there by 11.**

A short, funny road-trip game you play in the browser, on your phone or laptop, in about 10 to 20 minutes. You pick a band
member, load the van, and drive east across the prairie: coffee in Drumheller, a dinosaur, a quick hello to Chad's mom
in Hanna, a time zone that steals an hour, a distraction in Rosetown, and a manager blowing up your phone the whole
way. It ends on stage in Saskatoon, with a link to come see the real show.

The song **"Saskatoon by 11"** is the plot. Each verse is a chapter. **"Dude Let's Go"** is the energy: the title
screen, the departure, and the "crank the radio" boost.

## 2. What the songs give us

### "Saskatoon by 11": the story spine

The lyrics are basically a level map, and the geography is real:

| Song beat | Real place | Game chapter |
|---|---|---|
| The gig, the 6-hour drive, leaving at 5 AM with snacks and music | Calgary | **Ch. 1: Load the van** |
| Heading east, sunrise on the highway | Hwy 9 east of Calgary | Driving segment |
| Past the pen, down into the valley, coffee in "the Drum" | Drumheller (Drumheller Institution, the badlands, the dinosaur) | **Ch. 2: Drumheller** |
| Park in the alley, a *quick* hello to Chad's mom | Hanna | **Ch. 3: Hanna** |
| Running late, and the time zone eats another hour | AB/SK border (in winter Saskatchewan is 1 hour ahead of Alberta) | **Ch. 4: The border** |
| A girl in Rosetown, and a long afternoon | Rosetown, SK | **Ch. 5: Rosetown** |
| The manager is furious, the drums go in, the show is on | Saskatoon | **Ch. 6: Showtime** |
| Regina tomorrow, the end of the run | Regina | **Epilogue / sequel teaser** |

**The best joke is already in the song:** leave at 5 AM, drive 6 hours, and add the time zone hour, and you get to
Saskatoon at **noon** with *zero* stops. "By 11" was never possible, which is exactly why the band believes it.
That gives the game its score:

| Arrival (Saskatoon time) | Ending |
|---|---|
| By 11:00 AM | **Legend.** Secret ending, nearly impossible. Only perfect runs get it. |
| By 3:00 PM | **The song ending.** The "canonical" run. |
| Before doors | **Made it.** The manager is still mad. |
| After doors | **Disaster.** The show goes on, barely. Try again? |

### "Dude Let's Go": the energy

A short, chanting, all-in song about the boys piling into the car, cranking the radio, and going anyway, even if the car
won't get far and there's no turning back.

- **Title screen and departure music.** Press start, and the band shouts the hook.
- **"Crank up the radio" = the boost.** Fill a meter (snacks, good driving, band morale) and crank it: the song kicks
  in, the van goes faster, and everyone's happier for a while. The **guitar solo** could be the big boost moment.
- **"Won't get too far."** A van breakdown or a flat is a guaranteed comedy event.
- **"No way to go home."** Once you're past Drumheller, the game says so: there's no turning back.

## 3. Pick your band member

Each character plays the same trip but **sees it differently**: one perk, one personal scene, and their own version
of one or two chapters. This keeps it short to build but gives a reason to play again ("now try it as Marc").

Placeholder ideas only. **The band should fill in real personalities, in-jokes, and habits.**

| Character | Perk (gameplay) | Their scene / twist |
|---|---|---|
| **Eddy** (lead guitar) | Solo boost lasts longer | Takes the Rosetown detour from a guitarist's angle? A busking minigame to pay for gas? |
| **Marc** (drums) | Packs the van faster (drums are the hardest gear to fit) | Rhythm minigame for loading/unloading the kit; "drums and volume" at the show |
| **Chad** | Skips the Hanna stop's time penalty, or makes it *worse*, because it's his mom | Hanna is *his* chapter: a longer, funnier, more personal scene |
| **(Other members?)** | ? | ? |
| **The Manager** (unlockable?) | Plays the trip in reverse: phone calls, schedules, damage control | Hidden mode after you finish once |

Other ways the choice could change things:

- **Who drives** changes the driving segments (careful driver vs. lead foot).
- **Different dialogue** with Chad's mom depending on who's talking to her.
- **The Rosetown chapter** changes the most, depending on whose story it is (see "Things to be careful with").

## 4. How it plays

### Core loop

**Drive → stop → mini-scene → back on the road**, always against **the clock**.

Every choice costs minutes: a bigger coffee order, a dinosaur photo, staying for Chad's mom's story. Skipping things
saves time but lowers **band morale**, and low morale makes everything slower. The fun is in the trade-offs.

### Things to track

- **The clock:** the main score.
- **Band morale:** goes up with snacks, music, and good stops; goes down with skipped stops and arguments.
- **Fuel / snacks:** light resource management. The chips from the song are a real item.
- **The manager meter:** texts and calls that get angrier as the clock runs. It's mostly comedy, but ignoring a call
  makes it worse.

### Chapter ideas

1. **Calgary, 5 AM: load the van.** A gear-Tetris packing puzzle. What you forget matters later (no cable? A detour
   to a music store).
2. **Highway segments.** Simple lane driving: deer, ice, a snowplow, prairie wind, a semi to pass, and **speed
   traps**. Getting pulled over costs a lot of time, so speeding is a gamble, not a free win.
3. **Drumheller.** The coffee run: remember everyone's order (a memory minigame). Optional dinosaur selfie (costs
   time, boosts morale, and unlocks a share image).
4. **Hanna.** Park in a tight alley (a parking minigame), then "say hi *fast*": a dialogue scene where you try to
   leave and Chad's mom keeps finding reasons for you to stay. Leaving too fast costs morale (and maybe sandwiches).
5. **The border.** A short cutscene where the clock visibly jumps forward an hour. Everyone groans.
6. **Rosetown.** The big choice: stop or keep driving. Stopping is the "song" path (and costs the afternoon);
   skipping it is the only way to the secret 11 AM ending.
7. **Saskatoon: showtime.** Load-in rush, the manager in person, then a short **rhythm game** playing "Saskatoon by
   11" live. Then the ending card and a **real call to action**: tickets, the date, the venue, pre-save links.
8. **Epilogue.** Regina tomorrow. A "to be continued" teaser for a sequel or the next tour stop.

### Replay and sharing

- A **results card** to share on Instagram: "Made Saskatoon by 1:47 PM as Marc. Manager rage: 87%."
- Collectibles across runs: band in-jokes, polaroids, merch, or a hidden demo/teaser clip of the new song.
- An optional leaderboard (needs a small backend, so later).

## 5. Look and sound

- **Visual style:** the band's existing look is black and white with red accents (from the *Hear Me* artwork). A
  simple 2D style (pixel art or flat cartoon) keeps it cheap and readable on phones. Caricatures of band members need
  reference photos and everyone's OK.
- **Prairie scenery:** sunrise, flat fields, grain elevators, the badlands dropping into the Drumheller valley, snow.
  It's a February trip, so it should look like winter.
- **Music:** if we can get **stems** (separate drums, bass, guitars, vocals), the music can react to gameplay: just drums
  while you're stopped, full band when you crank the radio, and the solo during the boost. That would be the
  standout feature.
- **Voice:** band members recording short lines ("Dude, let's go!", groans at the time zone) would add a lot of charm for
  very little effort.

## 6. Tech (short version)

- Runs in the browser, **mobile first** (most people will tap it from Instagram). No install.
- A 2D web game framework (Phaser + TypeScript is the likely choice), hosted as a static site (GitHub Pages, Netlify,
  or Cloudflare Pages). It's free or nearly free.
- **The music stays private until release.** Audio files never go in this repo. At launch, we either add them once the
  songs are out, or load them from private storage.
- No accounts and no personal data collected. A leaderboard, if we want one, comes later.

## 7. Things to be careful with

- **Tim Hortons is a real brand.** "Timmy's" as a word in a song is fine, but in the game we shouldn't use their
  logo, cups, or look. A parody coffee shop with an obvious wink is safer.
- **Beer and driving.** The song has beer in the van. In the game, the beer stays in the cooler for *after* the show,
  and the driver never drinks. Same with speeding: it's a risk that gets punished, not a strategy.
- **Real people.** Chad's mom: is she OK being in a game? Same for the manager. The Rosetown girl should be clearly
  fictional, and handled sweetly. It's a crush and a lost afternoon, nothing more.
- **Real places.** Drumheller's dinosaur and the town names are fine to reference. The penitentiary appears as scenery
  only, not as a joke.

## 8. Questions for the band

1. **Show details:** the plan so far says February, but the website lists **Saskatoon on Mar 13, 2027 at the Capitol Music
   Club**, and the song says "the Roxy". Which date and venue goes on the end screen? (The site's other "upcoming" dates
   also say 2027. Worth checking.)
2. **Who's in the band right now?** Names, instruments, and one or two real habits or in-jokes each. Who is Chad?
3. **Is this a real trip?** Any true stories from it (or from other tours) that should be in the game?
4. **"Dude Let's Go":** is this the 2022 EP song re-recorded, or a new one with the same name?
5. **Stems:** can we get separate tracks for both songs from the mix/master sessions?
6. **Other songs** to use: maybe "Always Dance in the Kitchen" for a scene at Chad's mom's, or "Swing Sway" for the
   Rosetown chapter?
7. **The manager:** a real person? Would they voice their own angry phone calls?
8. **Launch timing:** release the game with the single, or a few weeks before the show as a countdown?
9. **What should the game drive people to:** tickets, the new single, Instagram follows, a mailing list?

## 9. Rough timeline (to fit a February/March show)

| When | What |
|---|---|
| Dec 2026 | Finish this plan with the band; answer the questions above; pick an art style |
| Early Jan 2027 | Playable prototype: driving + clock + one stop (Drumheller) |
| Mid Jan | All chapters roughly playable; first art and music pass |
| Late Jan | Band playtest, polish, results card, ticket links |
| ~3–4 weeks before the show | Launch, ideally alongside the new single |

If the show is really March 13, everything shifts about a month later. That's welcome breathing room.
