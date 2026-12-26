---
title: "Hacking Part I: A Short History of NSMBWii Hacking"
date: 2026-12-21 15:00:00 +1100

categories: [Technical, Hacking]
tags: [technical,hacking,programming,cs,computer-science,mario,nsmbwii,newer,newersmbwii,rom,hack,hacker,mod,modding,wii,history,personal,doom,bad-apple,def-con]
image:
  path: "https://img.mukunds.blog/posts/2026/12/hacking-part-i-a-short-history-of-nsmbwii-hacking/nsmbwii.jpg"
---

In this day and age, the word 'hack' has taken on a somewhat specific meaning: gaining unauthorized access to a computer, account, or network. It wasn't so long ago that software was not all that ubiquitous, and looking at magazines and societies established in the 50s and 60s, we can trace the noun 'hack' to its original meaning: [an undertaking without a constructive purpose](https://en.wikipedia.org/wiki/Hacker#Terminology_and_scope:~:text=an%20undertaking%20without%20a%20constructive%20purpose). The origin of this word is apparent in the context of the '[MIT Great Hacks](https://en.wikipedia.org/wiki/Hacks_at_the_Massachusetts_Institute_of_Technology)'. Soon after, programming communities appropriated the word to mean '[exploring programmable systems, modifying software, and finding clever ways around technical limits](https://en.wikipedia.org/wiki/Hacker#Terminology_and_scope:~:text=exploring%20programmable%20systems%2C%20modifying%20software%2C%20and%20finding%20clever%20ways%20around%20technical%20limits)'. This definition can be seen today in self-described 'hacking conventions', such as [DEF CON](https://en.wikipedia.org/wiki/DEF_CON), and in the name '[ROM Hack](https://en.wikipedia.org/wiki/ROM_hacking)'. At some point, this use of the word increased in popularity and communities began to adopt 'mod', short for 'modification', to distinguish this kind of hacking from the other kinds.

![Police Car Hack](https://img.mukunds.blog/posts/2026/12/hacking-part-i-a-short-history-of-nsmbwii-hacking/Police-car-hack.jpg)
*In 1994, MIT Students Managed to Get a Police Car On Top of the Great Dome. In 2017, Students at Hurlstone Agricultural Did the Same with a Cow!*

Engineers put a huge amount of effort into 1) making games easy to use the intended way, and hard to misuse, and 2) giving software and hardware no more resources than necessary to work (e.g. there is very rarely RAM available, or a public API to interact with the various layers in a video game). These optimisation criteria make it so, so difficult to manipulate a game to do things you want. But people do it!

The most famous example of game hacking in popular culture is porting of the [1993 version of *Doom*](https://en.wikipedia.org/wiki/Doom_(1993_video_game)) to various hardwares and displays. In fact, it is an entire [art form](https://en.wikipedia.org/wiki/Doom_modding). People have done it on graphing calculators, mp4 players, Garmin watches, and pdfs. There is [an entire subreddit](https://www.reddit.com/r/itrunsdoom/) dedicated to showing off (without explanation) doom running on these various devices. The prevalence of this famous example of hacking has spawned [an internet meme](https://en.wikipedia.org/wiki/It_runs_Doom#) and inspired [similar hacking trends](https://en.wikipedia.org/wiki/Touhou_Project_fandom#Bad_Apple!!:~:text=The%20song%20and%20its%20shadow%20art%20video%20also%20became%20a%20staple%20in%20the%20demoscene%20and%20retrocomputing%20communities%2C%20often%20used%20to%20demonstrate%20the%20capabilities%20of%20hardware%20presumed%20incapable%20of%20playing%20back%20full%2Dmotion%20video.).

{% include embed/youtube.html id='KdlHvkbaw4I' %}

The craziest part of this is just how much you have to figure out yourself. You have to identify the exact hardware you have, confirm it meets the (relatively relaxed) specs of the game, figure out the OS, find a way to run your own code (e.g. a fridge might have an app development platform) or otherwise a mechanism to update the firmware and bootloader, porting itself which requires development of a platform adaptation layer (graphics, input, audio, timing). I tried it once, just for kicks, and got nothing out of it except a smashed up mp4 player.

![My Attempt at Porting Doom](https://img.mukunds.blog/posts/2026/12/hacking-part-i-a-short-history-of-nsmbwii-hacking/mp4.jpg)
*My Attempt at Porting Doom to an Mp4*

DOOM never appealed to me because it was from before my time. Instead, I found my way into modding through a game I grew up with- [New Super Mario Bros. Wii](https://en.wikipedia.org/wiki/New_Super_Mario_Bros._Wii) (abbreviated as NSMBWii in the community). NSBMWii was released in November 2009, when I was 5 years old, and I used to play it after school on my friend's console since I didn't have one of my own. I finally got my own Wii when I was 10, and my passion for the game was reignited.

![Gamplay](https://img.mukunds.blog/posts/2026/12/hacking-part-i-a-short-history-of-nsmbwii-hacking/NSMBW_World_7-2_Screenshot.webp)
*NSMBWii Gameplay*

One reason why I had stayed interested for so long was because I sucked at the game! Had I finished it first try, I might have moved on sooner. Dozens of hours over many months of playing (at that age my screen time was monitored very closely), and I couldn't even clear 1-Tower, the fourth level. It took a friend two my years senior finally getting up to world 2 in a very intense, three hour gaming session, for me to overcome the mental barrier of beating a boss. In barely a few weeks after that, I cleared the game with this friend at his house. In a few weeks after that, I cleared it at my house. A year later, I turned 12 and my parents bought me a laptop for school. This was the first time in my life having unregulated access to the internet, and I would go on to discover Mario Wii hacking legends such as [Skawo](https://www.youtube.com/@Skawo/featured), [Treeki](https://github.com/Treeki), and [Megazig](https://github.com/Megazig).

The following is a timeline of major milestones in the NSMBWii hacking community. I don't have sources for most of these dates, I've accrued the information over years of browsing dead forums and talking to the original team on discord.

- December 2006: The Wii console is released
- December 2008: Homebrew is released, the first software that let users run their own code- such as mods or custom games- on the Wii
- November 2009: NSMBWii is released
- November 2009: The first prototype of *Reggie!*, a level editor for NSMBWii, is released
- December 2009: NSMBWii is in the top 10 most sold video games of all time. [New'er' SMBWii](https://newerteam.com/wii/), the largest and most culturally influential mario hack to date, is conceieved.

![Reggie!](https://img.mukunds.blog/posts/2026/12/hacking-part-i-a-short-history-of-nsmbwii-hacking/Reggie_program_img.png)
*Screenshot of Reggie! Level Editor*

- 2010: Reggie is released.
- 2010: Another Super Mario Bros. Wii, widely recognised as the first ever complete NSMBWii hack, is released by Skawo. It replaces every level in the game. Every other part of the game, such as music, world map, character sprites, cutscenes, and credits, remain unchanged.
- 2011: Newer development team make breakthroughs in modifying parts of the game more fundamental than levels to achieve the effect they want. It is around this time that [CTGP Revolution](https://chadsoft.co.uk/) (the greatest Mario Kart Wii hack created to date) is released. The Wii hacking community begins to develop a deep understanding of the Wii [PowerPC](https://en.wikipedia.org/wiki/PowerPC) architecture. Treeki begins to learn how the game's object creation system works- instantiating objects, game classes, game functions, and patching code.
- 2012: The art of resource hacking is conquered. Hacks now routinely change music, sprites, and tiles. This is evidenced in [Newer: Summer Sun](https://horizon.miraheze.org/wiki/Newer:_Summer_Sun), released July 2012, which has all of the aforementioned changes. Newer relies on custom code execution, which is still not well understood.

![Summer Sun](https://img.mukunds.blog/posts/2026/12/hacking-part-i-a-short-history-of-nsmbwii-hacking/summersun.jpg)
*Title Screen for 'Newer: Summer Sun'*

- 2012 - Mid 2013: Newer increasingly resembles a standalone Mario game rather than a hack. Previews demonstrate a custom powerup, a new shop mechanism with a new UI, new bosses, and a custom world map that is so different stylistically to the one present in base NSMBWii that it is all but guaranteed that dedicated tools have been developed to support custom map creation.
- November 2012: New Super Mario Bros. U comes out. This game uses the same engine as NSMBWii, with some patches (e.g., the Yoshi infinite flutter glitch is patched). The game is really good and the NSMBWii community gets an influx of new members. Critics argue NSMBU is too similar to NSMBWii. NSMBU, as with all newer games, ends up being much harder to hack, and to date there is no Newer SMBWii equivalent for it.
- June 2013: Newer SMBW is released. This is arguably the defining achievement in NSMBWii hacking to date. It has everything previously mentioned, and hundreds of new features on top of these such as changes to the physics, enemies, cutscenes, and more. It is clear that extensive modification to the game's source code has occurred, tens of thousands of lines at a minimum.
  - Newer SMBWii is concrete proof that the game can be modified at a much deeper level than just swapping out music and levels.
- November 2013: Treeki releases the source code for newer under the MIT license, so other devs can also understand the source code.
  - Sometime around now, koopatlas, the software used to modify the world map in Newer, is released. It is huge in the community, and all hacks adopt Newer-style custom maps.

{% include embed/youtube.html id='Evu-tUNeUK8' %}

- Mid 2014: I get my first Wii and a copy of NSMBWii, oblivious to most of the above.
- Late 2014: [MrBean35000vr](https://www.youtube.com/user/MrBean35000vr) releases NetSlug for online multiplayer. This is huge in the Mario Kart Wii modding community, where Mr Bean is a major contributor. The Nintendo WFC (Wi-Fi Connection service) was shut down in early 2014, taking away online multiplayer for Mario Kart Wii players. NSMBWii is hacked to use NetSlug for online multiplayer.
- 2014 - 2015: Kamek, the toolkit used to create Newer, is ported to C# from python.
- 2015: I finish the game for the first time. This marks the beginning of my obsession, not the end.
- 2017: A youtube channel called '[MayroSMM](https://www.youtube.com/@MayroSMM/featured)' begins amassing followers. They begin posting videos of Mario Maker (released 2015) level completions.
- 2017: I get my first laptop in January, and start high school.
- 2018: I create my first Discord account.
- 2018: NSMBWii hacking communities begin adopting discord. The '[Horizon](https://horizon.miraheze.org/wiki/Main_Page)' NSMBWii Wiki and Discord server are set up, alongside many others. 
- Late 2018: I hack my Wii following instructions on the Newer SMBWii website. I install the [Homebrew channel](https://wiibrew.org/wiki/Homebrew_Channel), Newer SMBWii, and, in 2019, CTGP Revolution. I need my mum to drive me to the reject shop to get an SD card to make it work.

![Homebrew](https://img.mukunds.blog/posts/2026/12/hacking-part-i-a-short-history-of-nsmbwii-hacking/homebrew.jpg)
*The Homebrew Channel*

- 2018 December - 2019 January (Summer holidays): I go to India for my holidays, taking my laptop with me. I become obsessed with hacking. Between now and 2021, I join over 20 hacking servers for NSMBWii and [NSMB](https://en.wikipedia.org/wiki/New_Super_Mario_Bros.), regarding developments of specific mods. I figure out how to write and modify batch scripts to create hacks that can run on an emulator on a laptop, instead of on the Wii. The de facto emulator for the Wii is [Dolphin](https://dolphin-emu.org/). Dolphin runs 'disc' file types, which have extension `.iso` when ripped from a disc (roughly 4GB in size), or `.wbfs` when compressed from an ISO (roughly 400MB in size). Distributing copies of either of these files breaches copyright laws, and Nintendo militantly takes them down. The hacking community's endorsed method is to rip your own ISO from a disc that you have paid for, and run this on Dolphin. To play a hack, the documented process is to download a patch that the creator will distribute, usually a ~50mb zip file. These zips contain binaries and textures that replace assets in the original game but are useless without an ISO. Guides in forums have steps to apply these patches over a physical disk while it runs in the Wii (which is closer to live code injection than burning the disc since undoing the patch is as simple as ejecting an SD card), which complies with Nintendo's rules. I figure out a way, starting with an existing `iso` file on a computer and the patch files, to combine them into another `iso` that Dolphin can run. I'm ecstatic! I spend a lot of time learning how to use Dolphin, but for some reason I can't figure out a way to change the banner of the game (like the thumbnail) in the game select screen. That summer I get excellent results for my finals. Grandpa sits on my laptop when I leave it on a chair, and cracks the screen.
- Over 2019 my interest in hacking waxes and wanes. I spend a lot of time on forums where I learn about the history I've presented above. The main one being DarkUmbra, which has since been taken down.
- Mid 2019: I discover Mayro, who is a major player in growing the NSMBWii community. Mayro's humour is dry and I love it. While I enjoy other NSMBWii youtubers, like Nathaniel Bandy and Ceave, they are nowhere near as technical as Mayro. Mayro's content is primarily comedy, demos of hacks, and speedrunning, but the quality of commentary she gives indicates she has hundreds of hours in the game not just as a player but as a developer and hacker. For example, I learn of niche kaizo (mechanically hard but rewarding) manoeuvres such as GP-cancelling, P-switch jumps, one-sided wall jumping, infinite flutter, yoshi ceiling clipping, shell jumps, and midairs, from casual commentary. Mayro has advanced knowledge of what triggers the anti-piracy screen, knows how tiling works in the editor (frequently calling out bad tiling), mods levels here and there to demonstrate a point, and will drop knowledge spontaneously of secret patching methods. I spend these days waiting eagerly for a new Mayro NSMBWii video. My interest in Mayro peaks when she releases an '[End of 2019 special](https://www.youtube.com/watch?v=UCINJsCXhSg)'. This will be the last Mayro video I watch.
- 2019 December - 2020 January: I spend this summer playing a lot of Mario Kart Wii base and CTGP, for some reason.

![Dolphin Emulator](https://img.mukunds.blog/posts/2026/12/hacking-part-i-a-short-history-of-nsmbwii-hacking/dolp.png)
*Dolphin Emulator*

- 2020: I go on a quest patching and 100%ing as many hacks as I can. For some reason, I only include hacks that have a custom map. There are way too many otherwise. The hack list is about 30 entries long and includes New Super Luigi Wii: Dark Moon, New Super Mario All Stars HD, Newer Apocalypse, Newer SMBWii: Falling Leaf, and RVLution Wii.
- End of 2020: I experiment with the Yuzu emulator for Wii U and Switch, 100%ing NSMBU and NSLU (New Super Luigi U)
- 2020 December - 2021 Summer: I gain a special interest in kaizo and sink dozens of hours into playing kaizo hacks. I create my own kaizo hack- in kaizo, the focus is on quality of the levels, and not on atmosphere, ambience, music, style, etc. The levels are unfortunately lost.
- 2021 March: I complete a playthrough of Newer SMBWii, start to finish, after exam season. This will be the final time to date that I finish a Mario platformer.
- 2022: [A project to reverse engineer the game](https://nsmbw-community.github.io/NSMBW-Decomp/) is started.
- 2023 - 2024: AI tools become more and more popular. By the end of 2024, many developers have adopted agentic LLM tools that modify code in-place. This has groundbreaking implications for hacking, hacking is now easier and more accessible than ever before.
- 2025: I find the Kamek engine and realise that Newer SMBWii is open source.

Sources:

- [How I Began Modding NSMBWii](https://wuffs.org/blog/how-i-began-modding-nsmbwii)
- [Treeki/Ninji's Website](https://wuffs.org/projects/nsmb)
- [NSMBWii Community GitHub](https://github.com/NSMBW-Community)

In this article I've presented an overview of hacking, a rough guide to hacking hardwares to port games like DOOM, and shown how a hacking community can evolve and what it can accomplish. In the next article, I'll take you with me step by step as I hack an actual game to add a new feature.
