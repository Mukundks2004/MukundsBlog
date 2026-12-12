---
title: The Making of '5 Years of Sotd'
date: 2026-12-12 22:00:00 +1100

categories: [Misc]
tags: [misc]
image:
  path: /assets/img/image.png
---

Recently I published an article called '5 Years of Sotd' (link). I wanted to keep the feel of that article trim and flush- focusing on results, and patterns, and deductions. I wanted to hide the technical details and mechanics from you, the reader. The truth is, not only was there a LOT of orchestration involved in producing those results, that journey was itself creative and interesting enough to warrant its own blog post.

## 1. The Background

The realisation that it had been 5 entire years since Sotd began came a few weeks ago (this should give you an idea for how long it takes one of these posts to come together). I remember the fact gradually dawning on me- first that it was November, and that the Sotd anniversary is around this time of year. Was it September or November? One of the two. Then it hit me. It's 2026. It has been 5 years since I was in year 11, 5 years since those final weeks of lockdown! And 5 years is a long time, longer than WWI.

Sotd's place in my life has shifted over time. But it has endured. What better way to commemorate the anniversary can there be than blogging about it?

## 2. The Specification

I knew this was a technical task from the very beginning. As an engineer, I had to start with the specification.

I planned to write a detailed spec, and then AI generate a program to meet it.

My approach to the problem was top down. My end goal is to be able to produce some kind of data-driven report, with statistics that convey the history and legacy of sotd. The sorts of figures I wanted were pretty fundamental ones. How many Sotd have there been? How many entries have been submitted per person? How many unique artists have their been?

All this information is available on discord, in the Sotd channel. This is the source of truth for this entire report, sotd is and always has been strongly coupled with this channel. But discord's querying feature is limited. This makes sense- what kind of filtering could your average discord user possibly need aside from 'messages more recent than X days ago' and 'messages containing Y string' with the rare 'messages from Z with an attachment'. I understood that to be able to query sotd data in any meaningful way required this data to be accessed, not through discord's search bar, but through a relational database.

A relational database management system (RDBMS) is an abstract concept. It is a way to define a real-world system in terms of the 'entities' that comprise it and the relationships between them.

The spec had 4 parts

