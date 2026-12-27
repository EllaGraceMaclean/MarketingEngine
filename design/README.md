# Slide kit

How finished Instagram slides are made in this repository. Claude builds each post's slides from `template.html` and exports them as images; Ella checks them and uploads them to Instagram. Canva is optional.

## The parts

| File | What it is |
|---|---|
| `template.html` | The layouts, the colours and fonts from `brand/brand-guide.md`, and the drawing library. One example of every slide type. |
| `export-slides.ps1` | Turns each slide in an HTML file into a 1080 by 1350 PNG. |
| `assemble.sh` | Builds a complete slide file from a fragment holding only the slides, so the layouts and drawings always come from the template. `sh design/assemble.sh <fragment> <output> "Title"` |

## Making a post's slides

1. Copy `template.html` to the post's folder as `design/<post-name>.html`, for example `instagram/posts/2027-01-11/design/1-carousel.html`.
2. Keep only the slide types the post needs. Replace the words with the post's approved wording, exactly as written in its `.md` file.
3. Number the slides in order with `data-n="1"`, `data-n="2"` and so on, and update the "1 / 7" counters.
4. Export: `powershell -File design\export-slides.ps1 -Html <path to the html> -Prefix <post-name>`.
5. **Look at every exported image** before telling Ella it is ready. Check that no text is cut off or overlapping a drawing, nothing runs off the edge, and the fonts loaded (headlines in Instrument Sans, body in Newsreader, not a system font).
6. If the wording changes later, change the `.md` file first, then the HTML, then export again. The `.md` file is the record.

## Slide types

| Type | Class | Use for |
|---|---|---|
| Cover with drawing | `slide` + an `svg.art` | First slide of a carousel. Wordmark in the footer. |
| Drawing slide | `slide` + an `svg.art` | Label, headline, two lines of body text, drawing in the lower half. |
| List | `slide text alt` + `.steps` | Three to five short items. |
| Close | `slide text close` | Last slide: a signature line on terracotta, the area, the wordmark. |
| Text tile | `slide text tile` | A single line of twenty words or fewer. |
| Photo with a line | `slide photo` | Ella's photo as the background, the line across the top in white. |

Text limits that fit: headline up to about 55 characters at the standard size; body text up to about 130 characters on a drawing slide. Longer wording means a second slide, not smaller type.

## The drawing library

Drawn by Claude as simple flat shapes. Each is a named group inside `template.html`, placed with `<use href="#name">`.

| Name | What it shows |
|---|---|
| `bag` | A school backpack |
| `shoe` | A child's shoe |
| `deskchild` | A child sitting at a school desk, side on, writing |
| `floorchild` | A child sitting on the floor, knees up, head down on folded arms |
| `flooradult` | An adult sitting on the floor, knees up, hands on knees |
| `hall` | A hallway wall, skirting board and floor |

### Rules for drawings

- Colours only from the brand palette, plus the two skin tones and the hair tones already used. Vary skin and hair across posts.
- People have **no facial features**, and no detail that could make a figure look like a particular child.
- Simple, calm scenes: one or two figures, two or three objects. No drawing of a child in acute distress.
- **Drawings show situations, not exercises.** Anything a parent will copy (a position, a hold, a movement) is shown with a real photo or video of Ella, never a drawing.
- When a post needs something not in the library, draw it in the same style, add it to the library in `template.html` with a comment, and list it in the table above.
- If a scene cannot be drawn well in this style, say so and suggest a list slide, a text slide or a photo instead. A clumsy drawing is worse than none.

## Photo posts

Ella saves her photo into the post's `design` folder. Claude sets it as the background of a `slide photo`, adds the line, exports, and checks the line is readable against the photo. If the photo is busy at the top, move the line or ask for a different crop.

## When Canva is still useful

- A generated or stock image, which Claude cannot produce.
- Reel covers made from a video frame.
- Anything Ella wants to adjust by hand. The `canva.csv` in each week's folder still holds the slide text for that.

## Painted illustrations (Canva)

Ella chose the painted Canva style over the flat drawings on 27 December 2026. Finished paintings are kept in `design/art` and reused across posts.

- **Making one.** Use the Canva connector's image generator. Always pass `child-writing-back` (Canva media id `MAHe5KzCohI`) as the reference image and ask for "exactly the same style as the reference", so every painting looks like the same hand. Ask for: flat hand-drawn crayon texture; terracotta red, deep brown, soft pink, dusty rose, warm skin; plain pale blush empty background; faces not visible; no text.
- **Getting it full size.** The generator returns only a small preview. Create a Canva design from the image (brief: the image alone, full-bleed, nothing else), export that design as PNG at 1600 wide, download it into `design/art`.
- **Using one.** Give the slide the class `slide illus` and place `<img class="art" src="...design/art/<name>.png" alt="">` where the drawing would go. The slide takes the painting's background colour and the edges fade.
- **Rules.** No faces. Situations, not exercises: an activity a parent will copy still needs a real photo or video of Ella. Look at every painting for odd hands, extra limbs or stray marks before using it. The words on the slide always come from the slide kit, never from the image tool.
- **Painted so far (27 December 2026):** launch posts 03, 04, 08, 09, 10 and 12. Post 02 keeps its three-layer diagram. Ella asked for pictures on posts that were text-only; a cover or single tile should carry a painting unless there is a reason not to.
