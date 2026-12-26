---
name: make-week
description: Write the full content pack for one week of Instagram posts from the approved monthly calendar, run both reviewers, and produce the Canva spreadsheet. Use when Ella asks for next week's posts or types /make-week.
argument-hint: "[week starting date, optional]"
---

# Make the week's pack

## 1. Prepare

- Read every file in `brand/`, including `brand/examples/approved` and `brand/examples/rejected`.
- Work out the week: the date Ella gave, otherwise the next Monday.
- Open that month's file in `instagram/calendar/`. If the week is not planned there, or the calendar is not marked approved, stop and suggest `/plan-month` first. If Ella wants a week without a calendar, choose topics from `brand/content-pillars.md` that keep the month's mix on track and tell her what you chose.
- Read the last two weeks in `instagram/posts/` so nothing is repeated.

## 2. Write

Create `instagram/posts/YYYY-MM-DD/` (the Monday's date). The week holds:

| File | Template | Notes |
|---|---|---|
| `1-carousel.md` | `templates/carousel.md` | Illustrated unless it shows an activity to copy |
| `2-photo.md` | `templates/photo-post.md` | Photo with a line across the top |
| `3-reel.md` | `templates/reel.md` | Ella to camera or demonstrating |
| `4-flex.md` | reel, photo-post or carousel | A second reel in a filming week; otherwise a text tile or photo post |
| `stories.md` | `templates/story.md` | Two or three casual ideas |

- Fill every section of the template. Take prices, suburbs, dates and service names from `brand/offer-and-audience.md` only.
- If Ella has said there is no time to film this week, replace reels with a carousel or text tile and say so.
- Set `clinical_content`: `none` if the piece suggests no activity and makes no new clinical explanation; `confirmed` if the activities come from the rule files, an approved example or Ella's own words; otherwise `not confirmed`.
- Count the spoken words of each reel script against its length, at about two words a second.
- Set each file's status to `drafted`.

## 3. Review

- Run the `compliance-reviewer` and the `voice-reviewer` on each post file, at the same time.
- Rewrite anything either reviewer fails, then run that reviewer again. Two rounds at most; if a piece still fails, leave it `drafted` and list the open problem in the summary for Ella.
- Record the result in each file's `checks` line, and set passed files to `checked`.
- Apply "Could be better" suggestions where they clearly help.

## 4. Package

- `canva.csv`: one row per carousel or text tile, with columns `post`, then `slide1_label`, `slide1_headline`, `slide1_body`, and so on for each slide. This is the file Ella loads into Canva Bulk Create.
- `README.md`, the page Ella reads first:
  - a table of the week: day, format, pillar, working title, status;
  - **To film:** each reel with its length and what is needed;
  - **To photograph:** each photo, described in one line;
  - **To generate in Canva:** how many images, and where the prompts are;
  - **For Ella to confirm:** every piece with `clinical_content: not confirmed`, with the activities listed, so she can confirm or replace them. These stay `drafted` until she does;
  - anything a reviewer flagged as unsure, and any open problem;
  - roughly how long the week's making should take her.

## 5. Hand over

- Tell Ella the pack is ready, in three or four lines, with a link to the `README.md`.
- Wait. When she says which pieces are approved, set those to `approved` and save the week to GitHub with a short description.
- If she edits the wording herself, suggest `/learn-from-edits` afterwards.
