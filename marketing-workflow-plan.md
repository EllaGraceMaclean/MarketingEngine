# Integrate & Regulate OT: marketing workflow plan

Draft 2, 26 December 2026. Written to be given to Claude (a Claude Project, and Claude Code with a GitHub repository) as the brief for building the workflow.

## 1. Goal

- Hold a caseload of about **25 clients**, delivering about **25 sessions a week** (5 a day).
- 12 places are filled. **Win at least 15 new clients**, which allows for some existing clients finishing or leaving.
- Entry point for every family: the Comprehensive Developmental Profile ($485), booked at `/book`.
- Once the caseload is full, marketing switches from "fill" to "hold": a short waitlist, steady school relationships, and ad spend turned down.

Not a goal: a large national following, or selling digital products.

### The area rule

After-school traffic makes travel between suburbs slow, so **every new in-person client must be inside the service area**:

Watsons Bay, Vaucluse, Dover Heights, Rose Bay, Bellevue Hill, North Bondi, Bondi, Double Bay, Darling Point. (Clovelly is excluded, although the website booking page still lists it.)

How the workflow enforces it:

- Ads are shown only to people in these nine suburbs. No surrounding suburbs, no "nearby" expansion.
- Every post and ad names the area, so people outside it rule themselves out.
- The booking and enquiry step asks for suburb and school. Enquiries from outside the area are offered telehealth or parent coaching, not home visits.
- **Schools are the best way to cluster.** Several clients at one school means back-to-back sessions with no driving. The plan favours content and outreach aimed at schools and preschools inside the area.
- The repository keeps a simple count of filled and open session slots by suburb and by school (numbers only, never client names). When open slots are concentrated in one part of the area, that month's ads lean towards it.

## 2. Budget

Planning estimates only, to be replaced with real numbers after the first month.

- One family that does the assessment plus a term of weekly sessions is worth about $3,085 ($485 + 10 x $260). Many stay longer.
- Paying up to about $200 to $300 in advertising to win one family is comfortable at that value. For 15 clients that is about $3,000 to $4,500 in total.
- **Recommended: $1,000 a month for the first three months** ($3,000 in total), then review.
  - Google Search: about $650 a month.
  - Facebook and Instagram ads: about $350 a month.
- The area is small, so Google may not be able to spend the full $650. Unspent budget is fine; do not widen the area to spend it.
- At about 22 clients, drop to about $200 a month. At 25, pause paid ads, keep posting, and hold a short waitlist.
- Ask existing families and their schools how they found the practice. With 12 clients already, word of mouth and school referrals may supply several of the 15 at no cost.

Free and likely worth more than the ads: a Google Business Profile (so the practice appears in Google Maps and local results) and direct relationships with schools and preschools in the area.

## 3. What each channel is for

| Channel | Job | Who it reaches |
|---|---|---|
| Google Search ads | Catch parents already searching for a children's OT nearby | High intent, ready to book |
| Google Business Profile | Appear in local and map results at no cost | Same |
| Instagram account (unpaid) | Let parents and educators get to know Ella before they book | Parents who were referred or saw an ad and are checking |
| Facebook and Instagram ads | Put the best posts in front of local parents | Parents in the nine suburbs who are not yet searching |
| Free guide and email list | Stay in touch with parents who are not ready to book | Interested local parents |

## 4. The engine (what is being built in Claude Code)

### In one paragraph

A private GitHub repository that holds the practice's marketing rules, a set of named commands that Claude Code runs to turn those rules into finished content packs, and two automatic reviewers that check every piece before Ella sees it. Ella types a command, Claude writes the work into the repository, Ella approves or edits, and the approved pack goes to Canva and the scheduling tools. The engine never posts, spends money, logs in to an account or holds client information.

### The five parts

**1. The rule files (`/brand`).** Everything Claude needs to know about the practice. Section 5 describes how they are built to be added to.

**2. The templates (`/templates`).** One fixed layout per kind of output, so every pack looks the same and nothing is forgotten:

| Template | Contains |
|---|---|
| `reel.md` | First line to camera, text on screen, shot list, equipment, length, caption, cover text |
| `carousel.md` | Slide by slide: headline, body text, image description or image prompt; caption |
| `photo-post.md` | Which photo to take or use, the line of text across the top, caption |
| `story.md` | Two or three casual story ideas for the week |
| `google-ad.md` | Keywords, headlines, descriptions, landing page, negative keywords |
| `meta-ad.md` | Which post to promote, three copy variants, audience, budget |
| `email.md` | Subject line, body, link |

**3. The commands (`/.claude/skills`).** Each is a Claude Code skill: a written procedure Claude follows when Ella types its name.

| Command | When | What it does |
|---|---|---|
| `/plan-month` | Last week of each month | Reads the pillars, last month's results and the open-slot counts; proposes a calendar for approval |
| `/make-week` | Each Friday | Writes the following week's full pack from the approved calendar, runs both reviewers, and produces the Canva spreadsheet |
| `/make-post` | Any time | One extra post from an idea Ella describes in a sentence |
| `/make-ads` | Monthly, or when an offer changes | Google ad text and keywords; Meta copy variants |
| `/make-guide` | Once now; again for a new guide | Guide text, sign-up form wording, three follow-up emails |
| `/update-brand` | Any time | Files something new into the right rule file (section 5) |
| `/learn-from-edits` | After Ella edits a pack | Compares her edits with the drafts and proposes additions to the voice guide |
| `/review-month` | First week of each month | Takes the pasted numbers; reports what to keep, stop and test; updates the open-slot counts |

**4. The reviewers (`/.claude/agents`).** Two Claude Code subagents, each a separate reader with one job, run automatically by the commands above:

- `compliance-reviewer` reads only `compliance.md` and the draft. It returns pass, or the exact lines to change and which rule they break.
- `voice-reviewer` reads only `voice-guide.md`, the approved examples and the draft. It flags anything that does not sound like Ella.

A draft that fails goes back for a rewrite before Ella sees it.

**5. The record.** Every piece carries a status at the top of its file: `idea`, `drafted`, `checked`, `approved`, `scheduled`, `published`. Only Ella moves a piece to `approved`. Claude saves each approved week to GitHub with a short description, so the repository history is the record of what was published and why.

### Repository layout

```
CLAUDE.md                 standing rules for every session (read /brand first; never
                          publish; never store client names; Australian spelling)
/brand                    the rule files (section 5)
  /examples/approved      posts and lines Ella likes, hers or others'
  /examples/rejected      drafts she turned down, each with one line on why
/templates                the seven layouts above
/instagram
  /launch-pack            handle, bio, highlights, first 12 posts
  /calendar               one file per month
  /posts                  one folder per week
/guide                    the free guide, form wording, follow-up emails
/ads
  /google
  /meta
/data
  slots.md                filled and open session slots by suburb and school (counts only)
  results/                one file per month of pasted numbers
/reports                  monthly reviews and decisions
/.claude/skills           the eight commands
/.claude/agents           the two reviewers
```

### What leaves the engine

- A weekly pack to read and approve.
- Finished slides as images, at Instagram size, for carousels, text tiles and photo posts, designed by Claude with the slide kit in `/design`.
- A spreadsheet file of the slide text, in case Ella wants to rebuild a slide by hand in Canva.
- Ad text to paste into Google Ads and Meta Ads Manager.
- Email text to paste into the email tool.

### The Claude Project

The Claude Project on claude.ai holds the same `/brand` files as its knowledge, connected to the GitHub repository where that option is available, otherwise re-uploaded when they change. It is for quick work away from the computer: reworking a caption, replying to a comment, capturing an idea. Anything worth keeping goes back into the repository through `/update-brand` or `/make-post`.

## 5. Foundation files, built to be added to

Five files in `/brand`: `brand-guide.md`, `voice-guide.md`, `offer-and-audience.md`, `content-pillars.md`, `compliance.md`.

How they stay easy to change:

- **Same shape every time.** Each file is a list of short, separate entries under fixed headings, not long paragraphs. Adding something means adding one entry, not rewriting a page.
- **One place per fact.** Prices, suburbs and dates live only in `offer-and-audience.md`. Every command reads them from there, so a price change is one edit.
- **Add in plain words.** Ella types `/update-brand` and says what is new, for example "add: I never use the word 'meltdown' in a headline" or "the intensive is now $1,250". Claude puts it under the right heading in the right file, shows the change, and saves it.
- **Examples teach faster than rules.** Saving a post she likes into `/brand/examples/approved`, or a draft she disliked into `/rejected` with a line on why, changes what Claude writes next without touching the guides.
- **The guides learn from her edits.** `/learn-from-edits` notices patterns in her corrections and proposes entries; nothing is added without her yes.
- **A dated change list** at the foot of each file records what was added and when, so anything can be undone.

### What goes in them at the start

**Brand guide** (from the website)
- Colours: terracotta `#C0392B` (headlines, buttons); deep brown `#3A1A12`; charcoal `#352F2D` (body text); blush backgrounds `#FFF6F4`, `#F0E3DF`, `#E2CDC7`; white.
- Fonts: Instrument Sans for headings and labels; Newsreader (serif) for body text and italic asides.
- Layout: generous white space; small spaced capitals as a label above each headline; one idea per slide; no emoji.
- Photos: Ella, equipment, hands, spaces. No identifiable children without written consent.
- Illustration style for generated images: one consistent style, described once here and reused in every image prompt (see section 8).

**Voice guide** (from the website)
- First person singular. Calm and considered. Australian spelling. No exclamation marks, no emoji, no hype.
- The explaining pattern: what you see, what is underneath, where the work begins.
- Signature lines: "Capable, but not showing it." "Underneath the behaviour." "Curiosity for the behaviour. Compassion for the child." "The answer often lies in the body."
- Never: fear, urgency, blame of parents, promises of results, "fix".
- Borrow the inspiration accounts' formats, not their tone.

**Offer and audience**
- Services and prices as on the website. January intensives start 11 January 2027.
- The nine suburbs and the area rule.
- Primary audience: parents of children aged two to nine in the area, usually without a diagnosis, often prompted by a school or preschool.
- Secondary: educators and learning support staff at schools, preschools and early learning centres in the area.
- Third: families exploring the NDIS.

**Content pillars**

| Pillar | Share | Example |
|---|---|---|
| Underneath the behaviour (explainers) | 35% | Why a child slides off their chair at mat time |
| Try this at home (activities) | 30% | Three ways to give deep pressure before homework |
| School and school readiness | 15% | What "ready for Kindergarten" means in the body |
| How I work, and who I am | 15% | What happens in a Developmental Profile; Ella's own ADHD diagnosis |
| Practical (availability, intensives, NDIS) | 5% | Holiday intensive dates |

**Compliance**: section 11.

## 6. Instagram launch pack

Claude produces; Ella creates the account herself (accounts and passwords stay with Ella).

- Three to five handle options, checked by Ella for availability.
- Name field, bio (three lines, no emoji, names the area), link.
- Five highlight covers: Start here, How I help, At home, Schools, Booking.
- First 12 posts, ready before the account goes public: 3 pinned (who I am, how I help, how to begin) and 9 across the pillars, using all four formats in section 8.
- Cover templates so the grid looks consistent.

## 7. Free guide (sign-up offer)

A one-page PDF a parent receives in exchange for their email address, for parents who are interested but not ready to book. It also starts the list that the Skills Hub will later open to.

- **Topic (first choice):** "Before homework: five ways to help a body settle." Alternatives: "After school: why it falls apart at home, and what helps"; "Ready for Kindergarten: what to look for in the body".
- **Format:** one A4 page in the brand fonts and colours, built in Canva from text Claude writes. Five activities, each with what to do, how long, and what it is for. A line that it is general information, not individual advice. Booking link at the foot.
- **Delivery:** a sign-up form linked from the Instagram bio and the website's Skills Hub page, which emails the PDF automatically. Ella chooses and sets up the email tool; Claude provides the step list.
- **Follow-up emails (three, over two weeks):** the guide; one explainer; how a Developmental Profile works and how to book. After that, only occasional updates.
- **Rules:** the form says plainly what people are signing up for; every email has an unsubscribe link and the practice's details (Spam Act); the website privacy policy mentions the list.
- **Where it is used:** bio link, a pinned post, the last slide of carousels, and as the softer option in Facebook and Instagram ads.

## 8. Post formats

Four formats, so the week does not depend on filming.

| Format | What it is | Best for | Ella's effort |
|---|---|---|---|
| **Illustrated carousel** | 5 to 8 slides pairing a short line with a drawing: what you see, what is underneath, what helps | Explaining a behaviour and what supports it | Very low: Claude designs the finished slides; Ella checks and uploads |
| **Photo with a line** | One photo with a short first-person line across the top, like a note or status update | Quick thoughts, observations from the week, availability | Very low: Ella saves one photo into the folder; Claude adds the line |
| **Reel** | Ella talking to camera or demonstrating an activity, with text on screen | Trust, activities where the movement matters | Medium: filming and trimming |
| **Text tile** | A single signature line or definition on a brand background | Reinforcing the core ideas; filling gaps | None beyond approval |

### Illustrations: how and where

- **Claude draws them.** Finished slides are built with the slide kit in `/design` and exported as images. Claude cannot generate photographic or painterly images; it draws simple flat figures and objects in the brand colours.
- **No faces.** Figures have no facial features, so none could be taken for a real child.
- **Situations are drawn; exercises are demonstrated.** Where a body position matters (an activity a parent will copy), use a real photo or reel of Ella.
- **Canva is optional**, for a generated image Ella particularly wants or for adjusting a slide by hand.
- Ella looks at every finished slide before it is used.

## 9. Weekly rhythm (5 hours)

Four posts a week plus casual stories: **one illustrated carousel, one photo with a line, one reel, and one flexible slot** (a second reel in a filming week, otherwise a text tile or second photo post).

| When | Time | What Ella does |
|---|---|---|
| Monday | 30 min | Read the week's pack; approve or ask for changes |
| One fixed slot | 45 min | Film the reel (two at once in alternate weeks) and take the week's photos |
| Same day | 30 min | Look through the finished slides, save the week's photo into the folder for Claude to finish, trim the reel |
| Same day | 30 min | Schedule everything in Meta Business Suite |
| Through the week | 60 min | Reply to comments and messages; post one or two stories |
| Friday | 30 min | Glance at the ad numbers; run `/make-week` for the following week |

That is about four and a quarter hours; the time saved from Canva is spare. A week with no time to film still works: the reel slot becomes a carousel or text tile, and Claude adjusts the pack.

## 10. Paid ads

### Google Search

- Location: people in postcodes 2030, 2029, 2023, 2026, 2028, 2027 (verify each against the suburb list; Clovelly, 2031, is left out). Set to people **in** the area, not people interested in it.
- Ad groups: children's OT near me; home and school visits; handwriting and fine motor; regulation and big emotions; school readiness; NDIS early access.
- Each ad group sends people to the matching page on the website.
- Negative keywords from day one: jobs, salary, course, degree, adult, aged care, hand therapy, workers compensation.
- Needs setting up once: tracking that records a completed booking and a tap on the phone number or email.

### Facebook and Instagram

- Location: the nine suburbs only. Age 28 to 50. No interest targeting needed at this size.
- Creative: the best performing unpaid posts in any format. Start with a reel of Ella and an illustrated carousel, and compare.
- The audience is small, so aim the ads at visits to the booking page or reach, not at "conversions".
- First campaign: January intensive, if the accounts are live in the first week of January. Otherwise: starting school, for Term 1.
- Three copy variants per ad, tested against each other each month.

## 11. Compliance checklist (applied to every piece)

AHPRA advertising rules:
- No testimonials or client stories, including reposted reviews and comments.
- No promise or implication of a result. Say what the work addresses, not what it will achieve.
- "Evidence based" only where acceptable evidence exists. Take particular care with claims about primitive reflex integration, where the research is limited.
- Nothing that encourages therapy a child may not need.
- Fees shown accurately when shown.

Meta ad rules:
- Do not imply knowledge of the viewer's or their child's condition. "Does your child struggle with..." becomes "Why some children find mat time hard".

General:
- No identifiable children without written consent. No client names or details anywhere in the repository.
- Generated images are illustrated, never presented as real children or real sessions.
- Activity content carries a short line that it is general information, not individual advice.

## 12. What we measure

Monthly: guide sign-ups, enquiries, Developmental Profiles booked, families who continue, clients who finish or leave, suburb and school of each new client, where each family heard about the practice, ad spend, cost per booked assessment, caseload against 25, new clients against 15.

Instagram follower count is not a target.

## 13. Build order

1. Create the private repository, `CLAUDE.md`, the five rule files and the templates. Ella reads and corrects the voice guide.
2. Build the commands and the two reviewers; test them on one sample week.
3. Instagram launch pack, designed with the slide kit. Ella creates the account. The free guide, its form and emails are ready before the account goes public.
4. Ella sets up Google Business Profile, an email tool, a Meta Business account and a Google Ads account (Claude provides step lists).
5. First month's calendar and first two weeks of content.
6. Account goes public. Google Search ads start.
7. After two weeks of posting, start Meta ads using the strongest posts.
8. First monthly review; adjust budget, pillars and format mix.

## 14. Still to decide

- Instagram handle.
- Which email tool to use for the free guide, and which guide topic to lead with.
- Which booking tracking is possible with the current booking system.
- Whether the booking form can ask for suburb and school.
- Remove Clovelly from the website booking page.
