---
name: make-guide
description: Write the free one-page guide, the sign-up form wording and the three follow-up emails. Use once to create the first guide, again when Ella wants a new one, or when she types /make-guide.
argument-hint: "[guide topic, optional]"
---

# Make the free guide

## 1. Prepare

- Read every file in `brand/`, and section 7 of `marketing-workflow-plan.md`.
- Confirm the topic with Ella. The first choice is "Before homework: five ways to help a body settle".
- Ask Ella which five activities she would give for this topic, or propose five and ask her to correct them. **The clinical content is hers.** Do not finalise an activity she has not confirmed.

## 2. Write, in `guide/short-name/`

- `guide.md`, the text for one A4 page:
  - a small label and a title;
  - two or three sentences on why the body comes first;
  - five activities, each with: what to do, how long, what it is for;
  - "General information only, not individual advice.";
  - the area and how to book, from `offer-and-audience.md`.
  - Everything must fit one page: about 300 words.
- `layout.md`: how to build it in Canva with the colours and fonts in `brand-guide.md`, and which activities need a real photo of Ella.
- `form.md`: the sign-up page wording: a heading, one sentence on what they will receive and how often they will hear from Ella, the fields (first name, email, suburb), and the consent line.
- `email-1.md`, `email-2.md`, `email-3.md`, from `templates/email.md`:
  1. on sign-up: the guide;
  2. about four days later: one explainer from the "Underneath the behaviour" pillar;
  3. about ten days later: how a Comprehensive Developmental Profile works and how to book.

## 3. Review and hand over

- Run the `compliance-reviewer` and the `voice-reviewer` on every file; rewrite and re-check.
- Write `README.md` with numbered steps for Ella: build the page in Canva, export as PDF, set up the form and the three emails in her email tool, and link the form from the Instagram bio and the Skills Hub page.
- Remind her that the website privacy policy should mention the email list.
- When she approves, set `approved` and save to GitHub.
