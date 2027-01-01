# Timelines

Sometimes we want to have a timeline in the post to show something having happened over time. For this, use the timelines template.

## Creating a Timeline

Each timeline is a folder in `_timelines/YYYY/MM/`. It contains an `index.md` for settings and one file per entry in the timeline.

```text
_timelines/
  2027/
    01/
      house-of-tudor/
        index.md
        1485-08-22-bosworth.md
        1509-04-21-henry-viii.md
```

Name the folder after what it shows.

### Settings (This Goes in `index.md`)

```markdown
---
heading: {heading} # Optional, shown above the timeline
precision: {precision} # year, day (default), or minute
order: {oldest} # oldest (default) or newest first
---

You can put an introduction to the timeline here.
```

### Entries

The filename gives the timestamp. It is for both the order and the date.

| `precision` | Filename starts with | Example                      | Shows                               |
| ----------- | -------------------- | ---------------------------- | ----------------------------------- |
| `year`      | `YYYY`               | `1485-bosworth.md`           | 1485                                |
| `day`       | `YYYY-MM-DD`         | `1485-08-22-bosworth.md`     | 22 Aug, under a 1485 heading        |
| `minute`    | `YYYY-MM-DD-HHMM`    | `2026-03-01-1435-liftoff.md` | 14:35, under a 1 Mar 2026 heading   |

Other info:

- Pad with zeros, e.g. `0871`, `03`, `0905`
- BC is not supported.
- Times are 24 hour.
- All entries need frontmatter, even if empty. Without them, the build fails. This applies to `index.md` too.
- `heading` adds a bold title above the text.
- `label` replaces the date shown. The filename still sets the order.
- The build fails with a message if a timeline name is wrong, a timeline is outside a year and month folder, `index.md` is missing, a file has no front matter or a filename doesn't match the precision.
- Footnote numbers restart in each entry, so avoid footnotes in timelines.
- Editing only a timeline doesn't change the post's "Updated" date.

## Adding It to a Post

Put the include on its own line, with a blank line either side:

```liquid
Some content.

{% include timeline.html name="2027/01/house-of-tudor" %}

Some more content.
```

If you are resuing a timeline but want to invert the order for some reason, you can do that. Add it to the include. This takes priority over `index.md`.

```liquid
{% include timeline.html name="2027/01/house-of-tudor" order="newest" %}
```
