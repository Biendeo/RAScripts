# Singstar Pop

## Game Site

https://retroachievements.org/game/38256

## Overview

Singstar Pop is a 2005 music video game for the PlayStation 2 and the third title in the Singstar franchise. It was released in PAL regions on May 13th, 2005. The similarly named Singstar Pop released in 2007 for North America is a different game entirely. Sing along to yet another 30 songs that span a variety of genres and time periods using the two bundled Singstar microphones and USB dongle. New to Singstar Pop is a medley feature where you sing five choruses back to back, either with a pre-determined theme or a completely random shuffle of songs. Otherwise, it's the same Singstar you know and love.

![Singstar Pop](Icons/Screenshots/singstarpop.gif)

## Set Design

### Game Flow Description

Just like Singstar Party, Pop is a pretty straightforward set where everything is self-contained in the Sing Solo mode.

### Regional Exclusives Subset

The SCES_531.78 (Europe), SCES_531.79 (France), and SCES_533.23 (UK, released as Singstar Popworld) releases all contain the exact same 30 songs and pre-determined medleys, and thus can all be considered as the primary releases for this game. All the rest are considered as regional variants, and thus have some small differences. If a song from the primary release appears on this subset

### Achievements

#### Progression

Every Easy score achievement is marked for progression, as there's no other way to really ask that the player has beaten a game.

#### Win Condition

There's no explicit win condition, the progression achievements should cover "beating" the game.

#### Per Song

Each of the 125 songs total has three (or four) achievements, either in the base set if present on the Europe disc, or in the Regional Exclusives subset if they're only present on any non-primary release:
- Beating the easy score on any difficulty.
- Beating the hard score on the hard difficulty (which is **always** 540 points less).
- Getting a line bonus (this was formerly called Phrase Bonus in older games) on 75% (rounded up) of the song's phrases on each of the song parts (eleven of the songs (four in the base set) have two parts so they're treated separately).
    - A line bonus is acquired when the player gets a cool rated phrase while their star bar is at least 80% full, and the player will get line bonus points for doing so.

For note, Roses, Ojú, and Loving You Girl have a player-presented toggle for using rap scoring, so the feature must be turned on to satisfy the achievements for those songs.

#### Per Medley

All deterministic medlies in the game have a set path of songs that it goes through, and the game presents a leaderboard at the end. I've chosen most of them to be candidates for an achievement where you achieve the easy score on any difficulty. The medlies excluded are ones in the regional releases that consist of four or five songs already featured in the primary release, as they'd be too similar to reward again.

The Random Medley also has an achievement for reaching 7500 points; this medley is purely random though so the game doesn't prompt for a leaderboard. I've opted to do a similar achievement for the Spanish release, as it has 28 exclusive songs. Other releases have at most 18 exclusive songs, which means there's a decent chance you might get songs that would already be tested for in other releases.

#### Miscellaneous

There exist a few extra achievements:
- Turn on the Eyetoy camera and get 10 Golden Note phrases.
- Achieve a score of 9000 on any song on hard (10 points).

### Leaderboards

Every song can be sung on three difficulties. Most songs consist of one part with a normal and short length option, so each length has its own set of three leaderboards . Eleven songs across the 125 total contain two singers, so each part has its own set of normal/short * 3 difficulty leaderboards. Separately, the three rap songs (which are only single part songs) provide the rap scoring option only on the normal length version, so there's an extra set of three leaderboards for that with the rap scoring off. This totals to 201 leaderboards in the base set and 615 leaderboards in the regional exclusives subset.

As for medleys, the only option for each is the difficulty, so there's three leaderboards for each medley. The Golden Oldies Medley and the Grrrl Power Medley in the German release are identical to the version in the primary release so that won't get a separate set of leaderboards. Otherwise that leaves 18 leaderboards in the base set and 102 in the regional exclusives subset to account for the medlies.

This provides us a total of 219 leaderboards in the base set and 717 leaderboards in the regional exclusives subset.

### Rich Presence

The rich presence when in a song or medley in Sing Solo Mode displays to the following format (this is the same as my Singstar Party Regional Exclusives subset):

```
[EUR] Solo Mode: I Just Wanna Live by Good Charlotte - Difficulty: Easy, Score: 4000, Time: 2:00/3:12
```

There's also Freestyle Mode which doesn't have points or difficulty:

```
[EUR] Freestyle Mode: I Just Wanna Live by Good Charlotte - Time: 2:00/3:12
```

And there's some Party Mode tracking in case you're in that mode:
```
[EUR] Pass The Mic Mode: Blue 3 vs. Red 2
```

```
[EUR] Party Mode: I Just Wanna Live by Good Charlotte - Difficulty: Easy, Score: 4000, Time: 2:00/3:12
```

Also if you've switched the disc there's a generic RP to highlight that:

```
[EUR] Singing with a different disc
```

Otherwise if you're in any other menu:

```
[EUR] Looking through menus
```