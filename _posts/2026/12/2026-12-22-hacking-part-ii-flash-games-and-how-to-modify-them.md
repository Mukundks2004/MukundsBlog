---
title: "Hacking Part II: Flash Games and How to Modify Them"
date: 2026-12-23 14:00:00 +1100

categories: [Technical, Hacking]
tags: [hacking,hack,technical,guns-gun,gun-mayhem,flash,games,gaming,flash-games,edit,code,coding,actionscript,decompile,reverse-engineering]
image:
  path: "https://img.mukunds.blog/posts/2026/12/hacking-part-ii-flash-games-and-how-to-modify-them/thumb_new.png"
math: true
---

> You can read Part I [here](https://mukunds.blog/posts/hacking-part-i-a-short-history-of-nsmbwii-hacking/)
{: .prompt-info }

In the previous post in this series we gave an introduction to hacking, a bit of the philosophy behind it, and two examples of hacking communities and what they've accomplished. In this entry, I want to walk through what hacking can actually look like with a more approachable (but still non-trivial) example.

We'll be hacking Gun Mayhem II: More Mayhem!

> Gun Mayhem and Gun Mayhem II are different games made by the same guy, that use the same engine and have the same mechanics. This article will focus on Gun Mayhem II- but I'll refer to it as Gun Mayhem, or GM, for brevity.

## What is Flash?

Gun Mayhem is a flash game. Before we can get into the specifics of GM, we need to understand Flash. A flash game is a game built on the Flash platform. This means it was created with a Flash authoring tool, and runs on the Flash runtime. An authoring tool is like an IDE that lets you develop multimedia such as a game or animation, while the runtime is analogous to the [JVM](https://en.wikipedia.org/wiki/Java_virtual_machine) or [PVM](https://www.geeksforgeeks.org/python/python-virtual-machine/). Together they provide the entire pipeline and ecosystem to develop and run multimedia.

Most browser-based games that you played on Cool Math Games, Newgrounds, Armor Games, Miniclip, and Friv.com, were flash games. These days flash games are no longer produced, but for a long time they ruled the internet- so the process to create flash games is incredibly well-documented. In order:

1. Draw art and animate it in a Flash authoring tool. Flash multimedia are based on [vector art](https://en.wikipedia.org/wiki/Vector_graphics), so vector drawings and animations are integral to flash games. This is also which is why many games made in Flash look so crisp even today.
  - The original Flash tool was called 'Macromedia Flash' and was popular in the late 90s/early 00s. This was then rebranded to Adobe Flash Professional when Adobe acquired Macromedia in 2005, and, finally, was rebranded again to [Adobe Animate](https://en.wikipedia.org/wiki/Adobe_Animate) in 2015. 
1. Attach ActionScript (a basic scripting language) to your art for game logic. This is also done inside the Flash tool.
1. Compile it into a `.swf`, a binary file that contains all the game assets and code.
1. Embed the `.swf` in a web page.

![Adobe Flash Professional](https://img.mukunds.blog/posts/2026/12/hacking-part-ii-flash-games-and-how-to-modify-them/flash.jpg)
*Adobe Flash Professional UI*

As mentioned, a runtime is required to actually play a flash game. If you wanted to run the `.swf` file locally, you had to install [Adobe Flash Player](https://en.wikipedia.org/wiki/Adobe_Flash_Player). Older browsers would then load the runtime through a plugin interface (such as [NPAPI](https://en.wikipedia.org/wiki/NPAPI) or [ActiveX](https://en.wikipedia.org/wiki/ActiveX)) to run flash games in the browser. Newer browsers like Chrome came packaged with it.

## The Death of Flash

The bundling mechanism was not just for convenience, but security. Flash Player was written in C and C++ and had a [long history of memory-safety bugs](https://www.darkreading.com/cyber-risk/7-infamous-moments-in-adobe-flashs-security-history). Given that running flash games is essentially executing arbitrary code provided by the website you are visiting, a malicious website could exploit flash by serving a carefully crafted `.swf` that could escape Flash's sandbox and run native code using your account's privileges. By packaging Flash with the browser, Google could control the version of Flash run by users and could keep it up to date. Chrome also ran Flash inside its own sandbox, limiting the damage an exploit could do.

But unfortunately this wasn't enough. There were still vulnerabilities that could be exploited by chaining bugs. iPhones never supported flash, and Adobe was not invested in maintaining a flash player for mobile browsers. Alongside these issues, [HTML5 video](https://en.wikipedia.org/wiki/HTML_video), [Canvas](https://en.wikipedia.org/wiki/Canvas_element), [WebGL](https://en.wikipedia.org/wiki/WebGL), and faster JavaScript engines filled the various holes that prompted flash's creation in the first place. The final nail in the coffin were the newer browsers deciding that they would no longer support/depend on closed code maintained by a single company. In 2017, Adobe coordinated with Apple, Google, Microsoft, Mozilla, and Facebook and announced it would end Flash Player at the end of 2020.

## Flash Games Today

It has been 7 long years since flash was discontinued, and the internet has since adapted to provide legacy support for flash content.

The best launcher to play flash games today is [BlueMaxima's Flashpoint](https://flashpointarchive.org/). Flashpoint is a local application that bundles many versions of Flash Player with an archive of thousands of flash games. It also includes a local server that intercepts requests to a website for additional content, and serves this content from its own archive. Since Flashpoint doesn't load and run arbitrary `.swf`s served by websites, it is low risk.

![Flashpoint](https://img.mukunds.blog/posts/2026/12/hacking-part-ii-flash-games-and-how-to-modify-them/flashpoint.jpg)
*Screenshot of Flashpoint UI*

The general purpose Flash Player has been replaced by [Ruffle](https://ruffle.rs/), an open source Flash Player emulator that you can download and run. Ruffle is written in [Rust](https://rust-lang.org/), which is a low-level programming language similar to C++. However, Rust is 'safe' from memory related bugs due to its type checker. This makes it resistent to the exploits affecting Flash Player.

Ruffle can be compiled into [Wasm](https://en.wikipedia.org/wiki/WebAssembly) to run in the browser. This is incredible for flash sites, because it means they can continue offering free browser games without any modification to their servers- the old `.swf` shipping mechanism can remain untouched. A minority of games have been directly translated into HTML5. These two methods are how classic flash sites like [twoplayergames.org](https://www.twoplayergames.org/) are still operational.

We'll be using Ruffle to test our mod.

## A Quick Introduction to Gun Mayhem

Gun Mayhem is a 2D, campaign-based arena shooter game. The player starts each level alongside one or more 'enemy' bots, on a series of platforms suspended over a void. The goal of each team is to be the last team standing by taking all the enemy's lives while staying alive yourself. To kill an enemy, you simply have to knock them off the platform into the void. The primary mechanism for knocking them back is hitting them with a bullet. To push an enemy off the platform, you need to hit them many times in succession while they try to recover and hit you in turn. In each level, players have the option to change their current weapon, with different styles of guns (such as snipers, shotguns, assault rifles, and pistols) offering different advantages.

If you want to keep up with this tutorial, which I recommend, you can start by downloading Ruffle from the [link above](https://ruffle.rs/).

You also need a copy of the game of course. I could link it here, but I will do you one better by showing you how to get it yourself. First go to the site that hosts the game:

[https://www.twoplayergames.org/game/gun-mayhem-2-more-mayhem](https://www.twoplayergames.org/game/gun-mayhem-2-more-mayhem)

Second, open DevTools (F12) and switch to the network tab. If you cannot see assets being loaded in, you were too slow. Refresh the page to reload them.

![DevTools](https://img.mukunds.blog/posts/2026/12/hacking-part-ii-flash-games-and-how-to-modify-them/network_tab.png)
*Network Tab in the Website- with Gun Mayhem `.swf` Selected*

Each row in the 'Name' column represents a '[Request](https://en.wikipedia.org/wiki/HTTP#Request)'. This is the website's code running on your browser on your computer, 'asking' the server (which is a computer that the website owns sitting inside their building) for files it needs to work. The very first request asks for the HTML code for the page itself. Click this request, named 'gun-mayhem-2-more-mayhem'. You can see on the right hand side in the 'headers' tab, the request header: `accept  text/html,application/xhtml+xml,application/xml;q=0.9,image/jxl,image/avif,image/webp,image/apng,*/*;q=0.8,application/signed-exchange;v=b3;q=0.7`, meaning that this request should return HTML code. Other requests return [JSON data](https://en.wikipedia.org/wiki/JSON), or files.

![HTML Request](https://img.mukunds.blog/posts/2026/12/hacking-part-ii-flash-games-and-how-to-modify-them/network_tab_html.png)
*Initial Request for the Site Code*

The request we are interested in is the one for the game code, the `.swf` file. Clicking the request named `Gun_Mayhem_2_More_Mayhem.swf`, we can see that the request URL is `https://files.twoplayergames.org/files/games/o3/Gun_Mayhem_2_More_Mayhem.swf` (visible in the first 'network tab' screenshot above). You can make this request manually. Just copy the URL and paste it into the browser search bar in a new tab. Not all requests are that simple to make, but this one is. Since the browser can't display this type of file once it receives it, it falls back to downloading it. Move this file from `Downloads` into a convenient folder.

You can open the downloaded game in Ruffle by:

1. Opening Ruffle
1. Clicking 'Open File'
1. Browsing to the `.swf` location and double clicking the file
1. Clicking 'Start' in Ruffle

![Opening the Game in Ruffle](https://img.mukunds.blog/posts/2026/12/hacking-part-ii-flash-games-and-how-to-modify-them/ruffle_gun_mayhem.png)
*Opening the Game in Ruffle*

The game will now load. It might display a loading screen/splash screen, or some ads for the producer. These are all built into the game.

![Ads](https://img.mukunds.blog/posts/2026/12/hacking-part-ii-flash-games-and-how-to-modify-them/ad_ruffle.png)
*Armor Games is the Original Publisher of Gun Mayhem*

Here is a clip of GM gameplay:

{% include embed/video.html src='https://img.mukunds.blog/posts/2026/12/hacking-part-ii-flash-games-and-how-to-modify-them/gameplay.mp4' %}

In the 'Custom Game' mode, the largest number of players we can have on the map simultaneously is 4. When you play with 4 players for the first time, you realise that there truly could not be a better name for the game- it is complete mayhem.

The change we want to make is upping the cap to 8 players.

This requires, at a minimum, changing the 'Player Setup' screen:

![Player Setup Screen](https://img.mukunds.blog/posts/2026/12/hacking-part-ii-flash-games-and-how-to-modify-them/player_select.png)
*Player Setup Screen*

The HUD:

![HUD](https://img.mukunds.blog/posts/2026/12/hacking-part-ii-flash-games-and-how-to-modify-them/hud.png)
*The HUD Needs to be Modified*

And the post-game summary:

![Summary](https://img.mukunds.blog/posts/2026/12/hacking-part-ii-flash-games-and-how-to-modify-them/summary.png)
*Post-Game Summary Page*

This is quite a complex change!

Let's start with something more approachable- hacking the game to show we have completed a challenge, without having actually done it.

## Save States

Flash games save state in binary `.sol` files, which are read once per time the game is loaded. There is no server, everything is local and unencrypted, so changing game state is as simple as editing the `.sol`. This is how your browser can 'remember' your game state- it stores the `.sol` as a cookie. This is also how those 'hacked' versions of games worked, the ones that gave you infinite cash. They simply had a customised `.sol` ready to go that was fed into the `.swf` on startup.

Ruffle defaults the `.sol` to the location: `C:\Users\{you}\AppData\Local\ruffle\SharedObjects\localhost\{path-of-swf}`. Since the save state path depends on the game path, and the game uses state, you can't move either without affecting the other.

![Sol File](https://img.mukunds.blog/posts/2026/12/hacking-part-ii-flash-games-and-how-to-modify-them/sol_file.png)
*`.sol` File in Explorer*

To be able to read and edit the file, you need a binary (or [hex](https://en.wikipedia.org/wiki/Hexadecimal)) viewer. I am using [Notepad++](https://notepad-plus-plus.org/) with the ['HEX' plug-in](https://stackoverflow.com/questions/60641199/use-notepad-as-hex-editor). Note that before opening the file, it is important to close the game, as the game can edit the `.sol` while it is running and on closing. In hex, the file should look like this:

![File in Hex](https://img.mukunds.blog/posts/2026/12/hacking-part-ii-flash-games-and-how-to-modify-them/hex.png)
*File in Hex*

While this is not 100% human readable, it is important to know that `.sol` files are meant to be super compact. Boolean state such as 'is this level unlocked or not' is meant to be stored in hex integers such as `4C` and `02`. The right hand side shows the conversion to [ASCII](https://en.wikipedia.org/wiki/ASCII), which is useful ONLY for 'strings' such as player name. Most of the time you will be editing the left hand side of the scren.

Now, figuring out how parts of the `.sol` correspond to parts of the game state is not easy. It requires a bit of trial and error, editing and reloading the game. In my case, I had already had a peek into the game's code.

To edit the high scores for the challenges (which is state held between game runs), we can do the following. First find where the challenge state is referenced in the code. I started with the `.sol` itself, which had the word 'challenge' in it in ASCII. I guessed this corresponded to a challenge state. I did a Ctrl-F in the game code for 'challenge' (which I will show you how to do soon), and found this code:

```js
function checkstars()
{
   if(_root.savedata.data.challenge[0][1] <= 37000)
   {
      _root.savedata.data.challenge[0][0] = 1;
   }
   if(_root.savedata.data.challenge[0][1] <= 30000)
   {
      _root.savedata.data.challenge[0][0] = 2;
   }
   if(_root.savedata.data.challenge[0][1] <= 23000)
   {
      _root.savedata.data.challenge[0][0] = 3;
   }
   if(_root.savedata.data.challenge[1][1] <= 34000)
   {
      _root.savedata.data.challenge[1][0] = 1;
   }

...
```

Which shows that challenge is a 2D array, and how it translates to stars. The loop limits give 7 rows (for 7 challenges) and 2 columns (for stars and time).

From playing the game, I know the cutoff for 3 stars for 'Hangun Training' is 23 seconds- doing it in under 20 seconds is borderline impossible, and doing it under 10 is impossible outside of, potentially, glitched [TAS](https://en.wikipedia.org/wiki/Tool-assisted_speedrun). Let's set our score to 10.

To find the location to edit in the `.sol`, we start at the word 'challenge'- since `.sol` (at the top level) stores data in key-value pairs. The `challenge` array itself starts with `0x08` (according to Adobe's [AMF](https://en.wikipedia.org/wiki/Action_Message_Format) standard), and then `00 00 00 07` to declare 7 elements within it. Each subarray within it similarly starts with `00 00 00 02` to indicate it has 2 elements. Each element starts with a 3-byte name and a 1-byte type, which tells us how big it is. For `challenge`, the type is always `0x00` which is an [8 byte number](https://en.wikipedia.org/wiki/Double-precision_floating-point_format). We can now find that the addresses to modify in our save file are `0x373` and `0x37f`.

To encode the number '10', which is 10000 milliseconds, we start with the sign, which is $$0$$ for positive, then the binary exponent, which is $$1.220703125$$, then finally the exponent, $$13$$. $$10000 = 1.220703125 \times 2^{13}$$. The exponent is stored with [$$1023$$ added](https://en.wikipedia.org/wiki/Exponent_bias), so it is stored as $$1036$$ (`0x40C`). The $$1$$ is dropped from the coefficient since it is implicit. The exponent is stored in hex in 3 digits, so multiply it by $$16^3$$, which is $$4096$$. This becomes `0.220703125 × 4096 = 904 = 0x388`. The final number is just joining them and padding $$0$$s. `40 C3 88 00 00 00 00 00`. You can do something similar to encode `3`, which is how many stars we want for our score of 10.

![Editing the Hex File](https://img.mukunds.blog/posts/2026/12/hacking-part-ii-flash-games-and-how-to-modify-them/editing.png)
*Editing the Hex File*

Save the file, and open the game.

![Score of Exactly 10](https://img.mukunds.blog/posts/2026/12/hacking-part-ii-flash-games-and-how-to-modify-them/exactly_10.png)
*Score of Exactly 10*

## Decompilation: Something Heavier

To make actual edits to the code, we need to decompile the `.swf` into code, edit the code, and recompile the code into a game. We can use the tool [Free Flash Decompiler](https://github.com/jindrapetrik/jpexs-decompiler).

![JPEXS Decompiler](https://img.mukunds.blog/posts/2026/12/hacking-part-ii-flash-games-and-how-to-modify-them/jpexs.png)
*JPEXS Free Flash Decompiler*

Open the editor and load in the `.swf`. There should be a tree on the left with folders such as 'scripts' (for code), 'sprites'/'shapes' (for images), etc. You can Ctrl-F to search for objects inside the GUI, but it might be easier to do it in a proper source code editor. Navigate to `File -> Export all parts`, go with the default export settings, and then pick an empty folder. This will decompile the `.swf` into its source code and assets. After it has decompiled, open this folder in VS Code.

Changing the player cap from 4 to 8 requires changing about 20 files.

After editing these files, recompiling them is as simple as importing the edited scripts into the original `.swf`. This is sufficient for our use case, since we won't add any new files.

The import command uses the `ffdec.bat` CLI tool:

`.\ffdec.bat -importScript "swf path" "new swf path" "path to modified script"`

The third argument should be a folder containing `.as` files in subfolders. Each of these files is imported into the original `.swf` to make the modded one (the original is untouched).

To actually make the code change, Ctrl-F for everywhere in the codebase that has text such as `case1`, `case2`, `case3`, `case4`, or `player1`, `player2`, `player3`, `player4`. If it has 1 to 4 repeated, this is a strong indicator that we need 4 more for 4 new players. I queries the codebase for this with some nifty regex, then I modified each instance to have cases for players 5 - 8. The logic is identical.

To change the GUIs to make space for the extra players is a bit more difficult.

For the file `scripts\scripts\DefineSprite_729\frame_1\DoAction.as` which contained the player select screen logic, I added this code at line `28` to make space for more players. I found this file via Ctrl-F for the text 'Clear Slot', which is an asset found on that page, and traced it from there.

```js
manyplayers = false;
rown = 4;
while(rown < 8)
{
   if(_root.pgsdata[rown][1] != -1 && _root.pgsdata[rown] != undefined)
   {
      manyplayers = true;
   }
   rown++;
}
if(manyplayers)
{
   _xscale = 52;
   _x = 226 + number * 75;
}
```

I did the same for the file `scripts\scripts\DefineSprite_1984\frame_1\DoAction.as`, for the HUD (this time doing Ctrl-F for `hud`), and for the 'post game summary' screen.

![Editing the Code](https://img.mukunds.blog/posts/2026/12/hacking-part-ii-flash-games-and-how-to-modify-them/code.png)
*99% of the Edits are as Simple as Adding Cases for Players 5 - 8*


## Presenting: Gun Armageddon

{% include embed/video.html src='https://img.mukunds.blog/posts/2026/12/hacking-part-ii-flash-games-and-how-to-modify-them/8_player_select.mp4' %}

