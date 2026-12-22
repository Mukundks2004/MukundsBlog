---
title: "Hacking II: Flash Games and How to Modify Them"
date: 2026-12-23 14:00:00 +1100

categories: [Technical, Hacking]
tags: [hacking,hack,technical,guns-gun,gun-mayhem,flash,games,gaming,flash-games,edit,code,coding,actionscript,decompile,reverse-engineering]
image:
  path: "https://img.mukunds.blog/gun-apocalypse/maxresdefault.jpg"
---

In the previous post in this series we gave an introduction to hacking- a bit of the philosophy behind it, and two large examples of hacking communities and what they've accomplished. In this entry I want to walk through what hacking can actually look like, with a more approachable (but still non-trivial) example.

We'll be hacking Gun Mayhem II: More Mayhem!

Gun Mayhem II (GM) is a flash game- a flash game is a game built on the Flash platform. This means it was created with a Flash authoring tool, and runs on the Flash runtime. An authoring tool is like an IDE that lets you develop multimedia such as a game or animation, while the runtime is analogous to the [JVM](https://en.wikipedia.org/wiki/Java_virtual_machine) or [PVM](https://www.geeksforgeeks.org/python/python-virtual-machine/). Together they provide the entire pipeline and ecosystem to develop and run multimedia.

Most browser based games that you played on CoolMathGames, Newgrounds, Armor Games, MiniClip, and Friv.com, were flash games.

To make a flash game you need to do roughly the following:

1. Draw art and animate it in a Flash authoring tool. The Flash platform is based on [vector art](https://en.wikipedia.org/wiki/Vector_graphics), which is why many games made in flash look so crisp even today.
  1. The original Flash tool was called 'Macromedia Flash' and was popular in the late 90s/early 00s. This was then rebranded to [Adobe Flash Professional](https://en.wikipedia.org/wiki/Adobe_Flash) when Adobe acquired Macromedia in 2005, and finally, was rebranded again to [Adobe Animate](https://en.wikipedia.org/wiki/Adobe_Animate) in 2015. 
1. Attach ActionScript to your art for game logic. This is also done inside the Flash tool.
1. Compile it into a `.swf`, a binary file that has all the game assets and code
1. Embed the `.swf` in a web page.

As mentioned, a runtime is required to actually play a Flash game. If you want to run the `.swf` file locally, you had to install [Adobe Flash Player](https://en.wikipedia.org/wiki/Adobe_Flash_Player). Older browsers would then load the runtime through a plugin interface (such as [NPAPI](https://en.wikipedia.org/wiki/NPAPI) or [ActiveX](https://en.wikipedia.org/wiki/ActiveX)) to run flash games in the browser. Newer browsers like Chrome came packaged with it.

## The Death of Flash

The bundling mechanism was not just for convenience, but security. Flash Player was written in C and C++ and had a [long history of memory-safety bugs](https://www.darkreading.com/cyber-risk/7-infamous-moments-in-adobe-flashs-security-history). Given that the nature of flash games is executing arbitrary code (that is provided by the website you are visiting), a malicious website could exploit this by serving a carefully crafted `.swf` that could potentially escape Flash's sandbox and run native code using your account's privileges. By packaging Flash with the browser, Google could control the version of Flash run by users and could keep it up to date. Chrome also ran Flash inside its own sandbox, limiting the damage an exploit could do.

But unfortunately this wasn't enough. There were still vulnerabilities that could be exploited by chaining bugs. iPhones never supported flash, and Adobe was not invested in maintaining a flash player for mobile browsers. Alongside these issues, [HTML5 video](https://en.wikipedia.org/wiki/HTML_video), [Canvas](https://en.wikipedia.org/wiki/Canvas_element), [WebGL](https://en.wikipedia.org/wiki/WebGL), and faster JavaScript engines, filled the various holes that prompted flash's creation in the first place. The final nail in the coffin were the newer browsers deciding that they would no longer support/depend on closed code maintained by a single company. In 2017, Adobe announced it would end Flash Player at the end of 2020- coordinated with Apple, Google, Microsoft, Mozilla, and Facebook.

## Flash Games Today

- ruffle
- how do we run inside browsres today

enough history, lets get hacking

## What is the game, what do we want to change

- gun mayhem
- add mp4
- want to make it 8 players

## Start with something simple: Infinite money

- explain how state works in browser and local with .sol
- edit the save file

## Decomp: something heavier

flash has a manifest xml. We can decompile using the tool jpexs or similar
editing the code
recompiling

## Final clip

TODO rename to armageddon?

