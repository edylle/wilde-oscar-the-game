# Saskatoon by 11: game plan (draft v0.2)

A working document for the band. Nothing here is decided. Add ideas, cross things out, argue in the PR comments.

> **This repo is public.** The two new songs aren't out yet, so this document describes the story in its own words and
> doesn't quote the lyrics. Audio and lyric files are blocked by `.gitignore`.

---

## 1. The pitch

**It's 5 AM in Calgary. The show in Saskatoon is tonight. The band swears they'll be there by 11.**

A short, funny road-trip game you play in the browser, on your phone or laptop, in about 10 to 20 minutes. You pick a band
member, load the van, and drive east across the prairie: coffee in Drumheller, a dinosaur, a "quick" hello to an
old friend's mom in Hanna, a time zone that steals an hour, a distraction in Rosetown, and a manager blowing up your phone the whole
way. It ends on stage in Saskatoon, with a link to come see the real show:
**Capitol Music Club, Saskatoon, March 13, 2027.**

**Tone: fun and funny first.** Every stop should have at least one joke (see the jokes bank in section 5).

The song's trip is its own story (the gig in the lyrics is at "the Roxy"), so the game happens in the song's world and
only the end screen points to the real show.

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
| Park in the alley, a *quick* hello to Chad's mom (Chad is an old friend of Neil, who wrote the song) | Hanna | **Ch. 3: Hanna** |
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
| **Neil Cooke** (lead vocals, rhythm guitar; wrote the song) | Talks the band out of trouble (speed trap, angry manager) | Hanna is Neil's chapter: Chad is Neil's old friend, so the visit to his mom is longer and more personal |
| **Mike Lowes** (guitar, backing vocals) | Harmony bonus: sing-alongs keep morale up longer | ? (brainstorm) |
| **Eddy Landy** (lead guitar) | Solo boost lasts longer | Takes the Rosetown detour from a guitarist's angle? A busking minigame to pay for gas? |
| **Marc Kelley** (drums) | Packs the van faster (drums are the hardest gear to fit) | Rhythm minigame for loading/unloading the kit; "drums and volume" at the show |
| **Barry Taitinger** (bass, backing vocals) | Holds the low end: the van stays steadier in prairie wind and on ice | ? (brainstorm) |
| **The Manager** (unlockable?) | Plays the trip in reverse: phone calls, schedules, damage control | Hidden mode after you finish once |

Other ways the choice could change things:

- **Who drives** changes the driving segments (careful driver vs. lead foot).
- **Different dialogue** in Hanna: Neil knows her well; the others are meeting her for the first time.
- **The Rosetown chapter** changes the most, depending on whose story it is (see "Things to be careful with").

## 4. How it plays

### Core loop

**Drive → stop → mini-scene → back on the road**, always against **the clock**.

Every choice costs minutes: a bigger coffee order, a dinosaur photo, staying for a second slice of pie in Hanna. Skipping things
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
3. **Drumheller.** The coffee run at the parody coffee shop (section 7): remember everyone's order (a memory minigame). Optional dinosaur selfie (costs
   time, boosts morale, and unlocks a share image).
4. **Hanna.** Park in a tight alley (a parking minigame), then "say hi *fast*": a dialogue scene where you try to
   leave and Chad's mom keeps finding kind reasons for you to stay. The joke is on the band, who are in a rush and
   trying not to be rude, never on her. Leaving too fast costs morale (and the care package).
   **Chad's mom has passed away**, so this scene should feel warm, like a memory, and Neil decides how
   she's shown (see section 8).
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
  The trip happens before the March show, so it should look like winter.
- **Music (stems confirmed):** with separate drums, bass, guitars, and vocals, the music reacts to gameplay: just
  drums while you're stopped, full band when you crank the radio, and the solo during the boost. This is the
  standout feature. Stems stay out of the repo like the rest of the audio.
- **Voice:** band members recording short lines ("Dude, let's go!", groans at the time zone) would add a lot of charm for
  very little effort.

### Jokes bank (add more!)

The game should be funny. Ideas to pick from, with each stop getting at least one:

- **The time zone.** The border sign says "Welcome to Saskatchewan. Set your clock ahead one hour. Your manager already
  did." A local explains, very proudly, that Saskatchewan *never* changes its clocks.
- **It's flat.** "Out here you can watch your dog run away for three days." The GPS says: "Continue straight for 412
  km." There's an "I spy" minigame where the only answers are "grain elevator" and "sky".
- **The manager's texts** escalate from "where r u", to "WHERE R U", to a voice memo that's just screaming, to a single
  🙂, which is by far the scariest.
- **Packing the van.** The drummer insists every cymbal is essential. The van has a name, and a personality.
- **The coffee order.** Someone always changes their order at the window, and somebody always forgets their wallet.
- **The dinosaur** in Drumheller gives surprisingly good life advice. Selfie in its mouth?
- **Hanna** is famously the hometown of a *very* successful rock band. A sign says "Hometown of a huge rock band"
  and, underneath, "(not this one)". No names, just a wink.
- **The beer cooler** has a padlock and a sticky note in the manager's handwriting: "AFTER THE SHOW."
- **The radio.** There's one station on the prairie and it keeps playing Wilde Oscar. "Dude, that's us!"
- **The speed trap.** The officer turns out to be a fan and wants a selfie, which costs you time anyway.
- **Deer.** A staring contest you can't win.
- **"Last gas for 200 km"** signs that get more dramatic every time.

## 5b. Promotion: free tickets (proposal)

The idea: players who finish the game can win a free ticket to the Saskatoon show.

**Why not "the first 10 to finish":**
- It's easy to cheat. The game runs in the browser, so anyone technical can fake a finish in seconds.
- It rewards whoever hears about the game first, so it stops working after day one, and the game is meant to build
  hype over several weeks.
- Many winners may not be anywhere near Saskatoon.

**Proposal:**
1. **Finish the game → enter a draw.** The ending screen shows an entry form: name, email, city, a box to confirm they
   can get to Saskatoon on March 13, and a box (unticked by default) to join the mailing list.
2. **Draw 5 pairs of tickets** (or whatever the venue allows), about a week before the show. Pairs, because nobody
   road-trips alone, and the winner brings a friend who might buy merch.
3. **The secret "by 11" ending** gives a bonus entry or a special prize: watch soundcheck, a signed setlist, or a
   shout-out from the stage.
4. **Everyone who finishes** gets a small discount code for tickets, if the venue or ticketing platform supports it.
   That rewards every player, not just the winners.

**To check before announcing** (not legal advice, just the usual Canadian contest checklist):
- A short **rules page**: dates, number and value of prizes, how winners are picked, eligibility, and that no purchase
  is needed.
- Canadian contests based on chance usually ask winners a **skill-testing question**, a simple math question asked
  before the prize is given.
- Many contests **exclude Quebec** because it has extra contest rules.
- **Email consent:** joining the mailing list has to be a separate, unticked opt-in (Canada's anti-spam law).
- **With the venue:** how many comp tickets or guest-list spots we get, and whether a discount code is possible.
- **Tech impact:** the entry form needs a small backend or a form service, and we'd be collecting personal data, so
  we need a short privacy note.

## 6. Tech (short version)

- Runs in the browser, **mobile first** (most people will tap it from Instagram). No install.
- A 2D web game framework (Phaser + TypeScript is the likely choice), hosted as a static site (GitHub Pages, Netlify,
  or Cloudflare Pages). It's free or nearly free.
- **The music stays private until release.** Audio files never go in this repo. At launch, we either add them once the
  songs are out, or load them from private storage.
- No accounts. The only personal data is the optional ticket-draw entry (section 5b). A leaderboard, if we want one, comes later.

## 7. Things to be careful with

- **The coffee shop is a parody.** It should remind people of Tim Hortons without using their name, logo, cup design,
  or slogans. Their phrases like "Double-Double" and "Roll Up the Rim" are trademarks, so we make up our own.
  Suggestion: **"Tim Rex's"**, a dinosaur-themed donut shop in Drumheller, with a "Scratch the Claw to Win" cup
  contest and "Dino Bits". Other names are welcome.
- **Beer and driving.** The song has beer in the van. In the game, the beer stays in the cooler for *after* the show,
  and the driver never drinks. Same with speeding: it's a risk that gets punished, not a strategy.
- **Real people.** Chad's mom has passed away. She can stay in the game as a warm, kind character, but only the way
  Neil wants her shown, and the jokes are never at her expense. It's worth checking with Chad too, if Neil is still
  in touch. The manager should OK their character. The Rosetown girl should be clearly fictional
  and handled sweetly: it's a crush and a lost afternoon, nothing more.
- **Real places.** Drumheller's dinosaur and the town names are fine to reference. The penitentiary appears as scenery
  only, not as a joke.

## 8. Questions for the band

**Already answered**

- Show: **Capitol Music Club, Saskatoon, March 13, 2027** (the website is right). The song's "Roxy" stays in the game
  world; the end screen links to the real show.
- Stems for both songs: yes, we can get them.
- Coffee shop: a parody that reminds people of Tim Hortons (see section 7).
- The band: **Neil Cooke** (lead vocals, rhythm guitar), **Mike Lowes** (guitar, backing vocals), **Eddy Landy**
  (lead guitar), **Marc Kelley** (drums), **Barry Taitinger** (bass, backing vocals).
- Chad is an old friend of Neil, not a band member. His mom has passed away.

**Still open**

1. **Band brainstorm: personalities and jokes.** For each member: one or two real habits or in-jokes, who drives (and
   how), what they order at the coffee shop, and what they'd fight about in the van. This decides the perks, the
   dialogue, and most of the jokes bank. The perks in section 3 are placeholders until then.
2. **For Neil:** how should Chad's mom appear? Options: (a) a warm on-screen character, (b) only hinted at
   (a lit porch, a care package waiting, her voice through the screen door), or (c) a short dedication in the credits.
   Should Chad appear, and is he OK with it?
3. **Is this a real trip?** Any true stories from it (or from other tours) that should be in the game? More jokes?
4. **"Dude Let's Go":** is this the 2022 EP song re-recorded, or a new one with the same name?
5. **Other songs** to use, for example "Always Dance in the Kitchen" for the Hanna scene, or "Swing Sway" for Rosetown?
6. **The manager:** a real person? Would they voice their own angry phone calls?
7. **Launch timing:** release the game with the new single, or as a countdown to the show?
8. **Ticket draw:** how many comp tickets can we get from Capitol Music Club? Is a discount code possible?
9. **What should the game drive people to:** tickets, the new single, Instagram follows, a mailing list?

## 9. Rough timeline (show: March 13, 2027)

| When | What |
|---|---|
| Dec 2026 | Finish this plan with the band; answer the open questions; pick an art style; get the stems |
| Early Jan 2027 | Playable prototype: driving + clock + one stop (Drumheller) |
| Late Jan | All chapters roughly playable; first art and music pass |
| Early Feb | Band playtest, jokes pass, results card, ticket links |
| Mid Feb (~4 weeks before the show) | Launch, ideally alongside the new single |
