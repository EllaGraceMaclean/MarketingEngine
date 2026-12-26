---
name: make-ads
description: Write Google Search ads (keywords, headlines, descriptions) and Facebook and Instagram ad copy variants for Ella to paste into the ad platforms. Use monthly, when an offer changes, or when Ella types /make-ads.
argument-hint: "[google, meta or both; and the offer, optional]"
---

# Make the ads

## 1. Prepare

- Read every file in `brand/`. Read `marketing-workflow-plan.md` sections 2 and 10 for the budget and the ad approach.
- Read the latest file in `reports/` and `data/results/`, if any.
- Read what already exists in `ads/google/` and `ads/meta/`.
- Ask Ella which offer this is for if it is not clear: ongoing bookings, an intensive, starting school, or the free guide.

## 2. Google Search

One file per ad group in `ads/google/`, from `templates/google-ad.md`. The standing ad groups:

| Ad group | Landing page |
|---|---|
| Children's OT nearby | `/book` |
| Home and school visits | `/services` |
| Handwriting and fine motor | `/approach` |
| Regulation and big emotions | `/approach` |
| School readiness | `/approach` |
| NDIS early access | `/ndis` |

- Keywords are what a local parent would type. Phrase or exact match only.
- Count characters and write the count beside every headline (30 or fewer) and description (90 or fewer). Rewrite any that are over.
- At least two headlines per group name the area.
- Location is the postcode list in `offer-and-audience.md`, set to people in the area.
- Do not add an ad group or widen the area without asking Ella.

## 3. Facebook and Instagram

One file per ad in `ads/meta/`, from `templates/meta-ad.md`.

- Promote an existing approved post where possible; give its file path. Prefer posts that the monthly review showed doing well.
- Three copy variants that differ in approach, not just wording: one explaining, one about how Ella works, one practical.
- None may ask about or assume anything about the viewer's child. Rewrite "Does your child..." as "Why some children...".
- Audience and objective exactly as the template says.

## 4. Review and hand over

- Run the `compliance-reviewer` and the `voice-reviewer` on every file. Rewrite and re-check; set `checked` when both pass.
- Write `ads/README.md`: what is new, the suggested monthly budget for each, and numbered steps for where to paste each part in Google Ads and Meta Ads Manager.
- Ella sets up and pays for the ads herself. When she says which are approved, set `approved` and save to GitHub. When she says they are live, set `published` and note the start date.
