---
name: update-brand
description: Add or change an entry in the rule files in brand/ from something Ella says in plain words, such as a new price, a word she does not use, a new suburb or a new topic. Use whenever Ella wants the engine to remember a rule or fact, or types /update-brand.
argument-hint: "[what is new, in plain words]"
---

# Update the rule files

1. If Ella has not said what is new, ask in one line.
2. Decide which file it belongs to:

   | What it is | File |
   |---|---|
   | A price, service, date, suburb, page or audience | `brand/offer-and-audience.md` |
   | How she writes or speaks; words to use or avoid | `brand/voice-guide.md` |
   | Colours, fonts, layout, photos, illustration style | `brand/brand-guide.md` |
   | A topic, a pillar, the mix, the seasonal calendar | `brand/content-pillars.md` |
   | Something that must never or always appear | `brand/compliance.md` |
   | A post she likes or dislikes | `brand/examples/approved` or `rejected`, with her one-line reason |

   If it fits two files, put the fact in one and say which.
3. Find the right heading. Add one short entry in the same style as its neighbours, or change the existing entry. Keep the headings and the rest of the file as they are.
4. If the new entry contradicts an existing one, show both and ask which stands. Do not leave both.
5. Add a dated line to the "Change list" at the foot of the file.
6. Show Ella exactly what changed: the old line, if any, and the new one.
7. If a fact changed (a price, date, suburb or service name), search `instagram/`, `ads/` and `guide/` for pieces that are `drafted`, `checked` or `approved` and still use the old fact. List them and offer to update them. Tell her about anything already `published` or live that she will need to change herself, including the website.
8. When she confirms, save to GitHub with a short description.
9. Remind her to refresh the Claude Project's copy of the file if she uses it.
