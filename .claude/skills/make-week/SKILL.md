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
- Rewrite only what failed. Leave borderline lines and "Could be better" suggestions as they are, and list them for Ella in the summary. Her voice is not to be sanded down.

## 4. Design

Follow `design/README.md`.

- For each carousel and text tile that passed review: copy `design/template.html` into the week's `design` folder, keep the slide types needed, put in the wording exactly as in the post's file, and add drawings from the library (or draw what is missing, in the same style).
- Export with `design/export-slides.ps1`, then look at every exported image. Fix anything cut off, overlapping or in the wrong font, and export again.
- For a photo post: if Ella's photo is already in the `design` folder, build and export it. If not, say in the summary which photo she needs to save there, and build it when she has.
- Do not design a piece that failed review on its wording; fix the wording first. A piece held only because its clinical content awaits Ella (rule E5) is designed, so she can see it while she confirms.
- List the image files in each post's file.

## 5. Package

- `canva.csv`: one row per carousel or text tile, with columns `post`, then `slide1_label`, `slide1_headline`, `slide1_body`, and so on for each slide. Kept in case Ella wants to rebuild a slide by hand in Canva.
- `README.md`, the page Ella reads first:
  - a table of the week: day, format, pillar, working title, status;
  - **To film:** each reel with its length and what is needed;
  - **To photograph:** each photo, described in one line;
  - **Finished slides:** where the images are, shown or linked, for her to look through;
  - **Photos needed:** any photo she must save into the `design` folder before a photo post can be built;
  - **For Ella to confirm:** every piece with `clinical_content: not confirmed`, with the activities listed, so she can confirm or replace them. These stay `drafted` until she does;
  - **Notes for Ella:** the reviewers' borderline lines and optional suggestions, at most a few per post, and any open problem;
  - roughly how long the week's making should take her.

## 6. Hand over

First build the review page for the week: `powershell -File review\build-review.ps1 -Pack <the week's folder>`. Look at it, then give Ella the link to `review.html` in that folder.

- Tell Ella the pack is ready, in three or four lines, with a link to the `README.md`, and show her the finished slides.
- Wait. When she says which pieces are approved, set those to `approved` and save the week to GitHub with a short description.
- If she edits the wording herself, suggest `/learn-from-edits` afterwards.
