---
title: The Making of '5 Years of Sotd'
date: 2026-12-12 22:00:00 +1100

categories: [Misc]
tags: [misc]
image:
  path: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ0ZW9n85rh7mjXIfVqmuhZqReA8GrwjzVprIAJD2876o3uiXabPl-Vc22p&s=10"
---

Recently I published an article called '5 Years of Sotd' (link). I wanted to keep the feel of that article trim and flush- focusing on results, and patterns, and deductions. I wanted to hide the technical details and mechanics from you, the reader. The truth is, not only was there a LOT of orchestration involved in producing those results, that journey was itself creative and interesting enough to warrant its own blog post.

## 1. The Background

The realisation that it had been 5 entire years since Sotd began came a few weeks ago (this should give you an idea for how long it takes one of these posts to come together). I remember the fact gradually dawning on me- first that it was November, and that the Sotd anniversary is around this time of year. Was it September or November? One of the two. Then it hit me. It's 2026. It has been 5 years since I was in year 11, 5 years since those final weeks of lockdown! And 5 years is a long time, longer than WWI.

Sotd's place in my life has shifted over time. But it has endured. What better way to commemorate the anniversary can there be than blogging about it?

## 2. The Specification

I knew this was a technical task from the very beginning. As an engineer, I had to start with the specification. I planned to write a detailed spec, and then AI generate a program to meet it.

My approach to the problem was top down. The end goal was to be able to produce a report, with statistics that convey the history and legacy of sotd. The sorts of figures I wanted were pretty fundamental ones. How many Sotd have there been? How many entries have been submitted per person? How many artists have there been?

All this information is available on Discord, in the Sotd channel. This is the source of truth for this entire report; Sotd is and always has been strongly coupled with this channel. To access it, just go the channel and scroll up. There is even a search bar. Unfortunately, neither the scrolling nor the search bar helps with the kind of questions we want answered. This makes sense- what kind of filtering would your average discord user possibly need aside from 'messages more recent than X days ago' and 'messages containing Y string' and the rare 'messages from Z with an attachment'. 

I understood that to be able to query Sotd data in any meaningful way required this data to be accessed, not through discord's search bar, but through a relational database.

## 3. Background: What is a Database Schema

A relational database management system (RDBMS) is an abstract concept. It is a way to store data from a real-world system in an organised fashion. The database is structured as 'entities', or 'objects', that comprise the system, and the relationships between them.

For example, the information generated/captured in an operational hospital can be modelled by an RDBMS 'schema'. This schema will capture entities such as 'staff', 'patients', and 'visits'. These are all classes of objects associated with the hospital. Each of these objects is modelled as a 'table' in the database. Each 'instance' of each object- for example, each doctor- will be a 'row' in the staff table. Each attribute of each class of object is a 'column' in the table. What makes this data most useful to analysts is the ability to form structured relationships between tables. For example, a visit might be identified by an ID. This piece of information stored per visit is known as a 'surrogate key', it does not correspond to the domain the database models but is critical from a technical standpoint to uniquely identify a single visit from any other visit. This Id will be used to refer to any specific visit, like a name for the visit. A visit- from the perspective of the domain- associates a particular staff member with a particular patient. It also has a date and time when it began, and a duration (how long it went for). In the database, each piece of information here is a column. Staff and Patient refer to other entities, so they are 'Foreign Key' columns. Datetime and duration are unconstrained by comparison. The visits table therefore contains all the information for all the visits that have ever happened.

Now in a Structured Query Language (SQL link) we can determine, for example, what time of day the most visits occurred. Or the doctor with the longest average visit time. Or the number of patients seen per doctor per day. All this information from a very basic schema. If we want to be able to query Sotd more intelligently, we first need to put it into a schema that models how it behaves in real life. The more accurate the model, the shorter and simpler the queries will be and the more they will read like natural language.

## ?. The parts -> frontend backend db annotation, this comes here? part 5.

## 4. Modelling the Schema

I spent a few hours modelling a 'Sotd schema'. When eventually it came time to begin processing, I would have to call Discord's API. This a programmatic method to access the data stored in their data centres. This operation is 'dumb'- you can't customise your API requests arbitrarily like you can with a query. But it does the job of getting the data from the cloud to my computer. Discord themselves use an RDBMS (one called Postgres link) to organise a lot of their data. They split their entities up to model the 'texting app' domain with tables for users, servers, channels, roles, etc. The API is structured around this. While my schema would align with Discord's in the places where there aren't difficult design choices to be made (e.g., having an entity for a user and another for channel), the bulk of the designing was concentrated around the Sotd part- how exactly do you describe a Sotd?

I started with some basic entities for real life person and a user on discord that loosely corresponds to a real life person. This distinction allows the program that will eventually populate this database to be agnostic to (?) real life people. I could add the mapping from real life people to discord users later, manually. Message was the critical entity on the discord side, since Sotd entries are primarily identified by message (with some exceptions). On the music side, I had entities for artists and songs.

I revised the schema over 40 times. You can see the history of the schema changes [here](https://github.com/Mukundks2004/sotd-analysis/blame/main/Database/spec.md). Attachments were soon added to account for Sotd that are uploaded directly to discord rather than linked. (TODO CAPITALISE DISCORD). Then emojis, because why not. I abstracted a song away from a sotd entry, and soon after, a url from a song. A song would be something that is reasonably recognised as a unique song- like Shakira's *Waka Waka*. If this song comes from apple or any one of several youtube uploads or spotify, it can be uniquely identified by its url- for processing and caching purposes. So the system recognises the semantic similarities and differences between these entities. And of course, a single url submit once, twice, or even 10 times counts as a new entry every time. So the actual Sotd entry must again be a different table. The final schema as was used for the analysis is the following (insert pic).

## 5. Workflow (this includes running script and annotating and specs for other 3).

Wrote readme

Alongside the database specification, I developed 3 others.

Talk about web api for annotation. Super detailed spec.

Talk about processor program HLD, spec for importer.

https://github.com/Mukundks2004/sotd-analysis/blob/main/Importer/spec.md

Genre vis since genres are important.

Came up with lots of queries

## 6. Implementation (github repo)

wrote detailed backend spec.

C#. and Tests. and Config.

how did we implement? using copilot, but committed all code myself.
it turned schema into entities
wrote the HLD code

low level of how this works

Sharing between computers was hard, esp config


## 6.5 Test

fake discord server

had to use a bot and the api

## 7. First Attempt

Say we ran the first time but it was way too slow because it was doing spotify lookup for discord and bottlenecking.

identified using script

Updated schema

## 8. Second Attempt

Came up with ordered pipeline to make some things parallel but some in series.

Updated schema

Still too slow and got blocked by spotify. So separated into importer and processor.

Go through parts of both separately.

Commented out rest of code.

## 9. Third Attempt

Importer imports. processor processes. Web api annotates.

Importer worked, but not processor. Not recognising using the old pipeline.

Processor fundamentally takes messages and reads the urls. uses heuristic with conservative estimates.

Rewrote spec. Redid schema (e.g. adding all messages and message types)

Added correction system.

## 10. Fourth Attempt

Ran script.

Took about 2 hours for the first part.

Second part stalled. Added heartbeat.

10 4 hours for the second. Got blocked again at 8000 messages.

Reran next day.

## 11. Annotating

Was it easy? did the UI work?