# 2027 Planner

A calm, all-in-one planner for 2027, in a single HTML file. The landscape on the dashboard starts each day in pale mist, and every habit, task and journal line brings back some of its colour.

![The dashboard: a spring landscape above habits, today's hours, tasks and the month](docs/dashboard.jpg)

## What is in it

- **Dashboard** with cards you can move, widen and hide
- **Calendar, Tasks, Goals, Birthdays, Bills and Content**, each as a table, board, calendar or gallery
- **Habits, Health, Money and Journal**, and a year in dots that shows how your days went
- **Vision board** for photos, notes, words and stickers
- **Your own pages**, with text, to-dos, folding lines and lists, blank or from a template
- **Night mode**, with a night version of each of the eight landscapes

![The calendar at night](docs/calendar-night.jpg)

## Open it

Open `index.html` in a browser. It starts with a filled-in example, which is never saved. Press **Example. Start mine** for your own.

### As an app on Linux

You need Chrome, Chromium, Brave or Edge, and Python 3.

```bash
./app/install.sh
```

This adds **2027 Planner** to your app menu, with its own window and icon. Run it again if you move this folder. To take it out of the menu and keep your data:

```bash
./app/install.sh --remove
```

## Quick typing

| Where | Type | What you get |
| --- | --- | --- |
| Tasks | `call mum fri 18:30 #friends every week` | A repeating task with a date, time and tag |
| Money | `12 lunch` | A cost of 12, filed under Food |
| Bills | `18 phone` | A bill to pay |
| Birthdays | `Ana 3 May` | A birthday |
| An empty line on a page | `/` | Everything a page can hold |
| Anywhere | `Ctrl K` | Search |

The planner guesses the kind of each cost. If it is wrong, click the cost's icon on the Money page and pick another: it remembers your choice the next time you type the same thing.

## Where your data is

Every change saves itself, and nothing you write is ever in this repository.

- **Opened as a file or as the app:** in that browser, on that computer. The Linux app keeps its data in `~/.local/share/space-planner`.
- **Opened as a Claude artifact:** privately in your Claude account, with a copy in the browser. If two devices change the same page at once, both changes are kept.

These copies do not sync with each other. To move your planner, use **Settings → Backup and restore**. Clearing a browser's data also clears the planner saved in it, so make a backup now and then.

## Changing it

Everything is in `index.html`: plain HTML, CSS and JavaScript, with no libraries and no build step. Edit it and reload. Only the fonts come from the web (Google Fonts); without a connection, the planner uses your system's.

| Path | What it is |
| --- | --- |
| `index.html` | The planner |
| `app/` | The Linux launcher and its icon |
| `docs/` | The pictures on this page |

## Credit

Made from the guide [SPACE: The All-in-One 2027 Planner](https://app.notion.com/p/SPACE-The-All-in-One-2027-Planner-4455efaf0ec181888686c67311f56108), which also supplied the code that draws the landscapes. Built with [Claude Code](https://claude.com/claude-code).
