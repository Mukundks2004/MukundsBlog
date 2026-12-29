---
title: "Separating the Story of the Character and the Lore of the World"
date: 2026-12-29 11:39:05 +1100

categories: [Thoughts]
tags: [reflective,rain-world,geb,system,game,video-game,slugcat,chess,feynman,physics,lore]
image:
  path: "https://img.mukunds.blog/posts/2026/12/separating-the-story-of-the-character-and-the-lore-of-the-world/rainworld.jpg"
mermaid: true
---

> Spoilers ahead.
{: .prompt-danger }

During early development of Rain World, the creators Joar Jakobsson and James Therrien decided they wanted the main selling point of the game, the flagship feature, to be that you are a small part of a larger ecosystem. The game is indifferent to whether you live or die.

They invented many unique mechanisms to achieve this effect. The most famous of which is the complex ecosystem that keeps entities in the game alive and active offscreen. They don't despawn, but instead continue interacting with each other, remembering every interaction for the next time you meet.

You can make different arguments that the music, the art, and level design all contribute to the goal in different ways.

The most dramatic and awesome way that the game accomplishes its goal get far less attention than it deserves. It's how the creators of Rain World split the lore, the story of the game, across two distinct layers.

There's an immediate lore which is that of the main character, the 'Slug Cat', in the base game. As a beginner, this is what captures your attention. The game is preceded by a backstory where the MC being separated from their family, told in breathtaking still images. And when the game begins, and you spend some time in the world, you learn about the basic mechanics of the game. Like enemies and food, the rain, cycles, karma, and gates.

Nothing comes for free. To understand that, for example, sleeping multiple nights in a row elevates your karma, dying lowers it, and that crossing regions is gated by a physical gate which is unlocked through karma, might take more than a few minutes of gameplay. But they're all fundamental to progression, and so you cannot avoid them.

You interact with characters like 5 pebbles and looks to the moon that are not explained beyond what you can figure out by looking at them. Some spooky unanswered questions to get you hooked.

Then before you realise it, you've advanced to the final stage of the game, and the laws of physics start to break down. You become a little sperm-like creature swimming in this massive void sea, before the game fades to black.

> I'm not quite doing the game justice. It's a masterpiece with glowing reviews, you should play it.

This exercise, of playing the game start to finish, teaches you the rules of the system. The allowable 'moves'. You can move left and right and jump and grab and throw, and chain these together to hunt and eat and sleep. And then you can chain these actions together to construct living and dying and, ultimately, ascending. Which frees you from the endless cycle of death and rebirth, [Samsara](https://en.wikipedia.org/wiki/Sa%E1%B9%83s%C4%81ra).

```mermaid
stateDiagram-v2
    direction TB

    [*] --> Spawn

    Spawn --> Living

    Living --> Death: Die
    Death --> Living: Next cycle

    Living --> Ascension: Reach enlightenment

    Ascension --> [*]
```

I liken it to the famous Feynman analogy of the laws of reality as a great game of chess being played by the Gods. Feynman says, we, the physicists, are insignificant in this great game. Only occasionally allowed to inspect a corner of the board. From this we begin to discern rules, like how pawns advance one square, or that bishops stay on the same colour. Every now and then we find new information which challenges our past beliefs- we might see a bishop on the dark squares after the dark bishop was captured, which leads us to discover the mechanism that enanled this scenario, such as promotion.

{% include embed/youtube.html id='o1dgrvlWML4' %}

Our playthrough of Rain World is merely the low level of moves of chess, not the high level of the checkmate, the tactics of pins and skewers and forks, the strategy of controlling the centre and building strong pawn walls. There is a greater system to acknowledge and reason about rather than just working within.

The larger backdrop of the evolving world, the history of previous civilisations, the ancients, the creation of iterators, terraformation of the world, and mass ascension, is all left to the player to try to infer from scattered clues and educated guesses.

The creators were able to make the 'implicit' worldbuilding more explicit through the creation of more game modes and the DLC '[Downpour](https://rainworld.miraheze.org/wiki/Special:MyLanguage/Rain_World:_Downpour)'. This DLC introduces an array of slugcat variants- whose physics and movements are for the most part identical but who offer different specialisations. Like faster swimming and increased lung capacity for the Rivulet slugcat, or a built-in grappling hook tongue for the Saint slugcat, both at the cost of requiring more food and greater environmental pressures.

There is such a clear separation of these two layers, because the two lores both have timelines that 'run' in parallel. For our slugcat this is improving karma and mapping out the world and making his way to the Subterranean. For the larger world it is the discovery of void fluid, being ravaged by the industrialisation and globalisation of iterators, LTTM dying, and the beginning of a horrific ice age. The timelines never actually combine because of the relatives scale. MC's life, any of the slugcat's lives, which occupy the entire game start to finish, occur during tiny blips in the timescale of the broader lore. From MC's perspective, the world is static, because MC is too myopic to see beyond his own circumstance as dumb animal trying to survive. Each slugcat shows us a snapshot of the world, including the state of the slugcat's evolution, the degree of decay in the iterators, and the hostility of the environment.

As we piece together that the world is not static but instead is changing rapidly (speed is relative), we finally realise that no matter how we play the game, regardless of any choice that any slugcat makes, we cannot "[meddle in the affairs of passing gods](https://rainworld.miraheze.org/wiki/Five_Pebbles/Dialogue/Downpour#:~:text=meddle%20in%20the%20affairs%20of%20passing%20gods)", and we cannot change the ending of the story.


