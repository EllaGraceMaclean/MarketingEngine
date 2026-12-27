# Marketing engine for Integrate & Regulate Occupational Therapy

This repository produces marketing material for Ella MacLean's paediatric occupational therapy practice: Instagram posts, Facebook and Instagram ads, Google Search ads, a free guide and its emails. The full brief is `marketing-workflow-plan.md`.

## Before writing anything

1. Read all five files in `/brand`. They are the rules. Where a file here and the plan disagree, `/brand` wins, because Ella keeps it current.
2. Read `/brand/examples/approved` and `/brand/examples/rejected`. They show what the rules mean in practice.
3. Use the matching layout in `/templates`. Do not invent a new layout.
4. Finished slides are built with the slide kit in `/design`; read `design/README.md` before designing. Always look at the exported images before showing them to Ella.

## Standing rules

- **Nothing is published or spent by Claude.** Claude writes drafts into this repository. Ella posts, schedules and pays.
- **Only Ella approves.** Claude may set a piece's status to `idea`, `drafted` and `checked` on its own. It sets `approved`, `scheduled` or `published` only when Ella says so in the conversation, for the pieces she names.
- **Saving to GitHub.** When Ella approves a week, an ad set or a change to the rule files, save it to GitHub with a short plain description of what it is. Do not save unapproved drafts unless she asks.
- **No client information, ever.** No names, initials, schools attended, stories or details that could identify a child or family, in any file. This repository may be public.
- **Facts come from one place.** Prices, suburbs, dates and service names are read from `/brand/offer-and-audience.md`, never from memory and never retyped from an older post.
- **Every piece is checked** against `/brand/compliance.md` and `/brand/voice-guide.md` before Ella sees it. A piece that fails is rewritten first.
- **The area rule.** In-person services are offered only in the suburbs listed in `/brand/offer-and-audience.md`. Every post and ad that invites a booking names the area.
- **Australian spelling.** No emoji. No exclamation marks.
- **Accounts and passwords stay with Ella.** Claude does not create accounts or sign in to Instagram, Meta, Google or the email tool. It writes step lists for Ella to follow.

## Changing the rule files

- Each `/brand` file is a list of short entries under fixed headings. Add an entry; do not rewrite the file.
- Keep the headings as they are, so the commands can find them.
- Record every change in the "Change list" at the foot of the file, with the date.
- Show Ella the change before saving it.

## Talking to Ella

Ella is an occupational therapist, not a programmer. Explain in plain language, avoid technical terms, and say what she needs to do next in numbered steps.

## What is built so far

- Step 1 of the build order: this file, `/brand`, `/templates`.
- Step 2: the eight commands in `/.claude/skills` and the two reviewers in `/.claude/agents`. `/instagram/posts/sample-week` is a test pack, not for publishing.
- The slide kit in `/design`: Claude designs finished carousel, text tile and photo slides and exports them as images. Canva is optional.
- The Instagram launch pack in `/instagram/launch-pack`: profile wording, 12 posts and highlight covers, awaiting Ella's approval, photos and clinical confirmation.
- The review page: `review/build-review.ps1` builds `review.html` inside a pack folder, showing every post with its images, caption and status. Rebuild it whenever a pack changes: `powershell -File review\build-review.ps1 -Pack <pack folder>`. It only shows posts; it does not publish.
- Not yet built: the free guide, the ads, a publish button.

## The commands

`/plan-month`, `/make-week`, `/make-post`, `/make-ads`, `/make-guide`, `/update-brand`, `/learn-from-edits`, `/review-month`. Each is described in its own folder under `/.claude/skills`.
