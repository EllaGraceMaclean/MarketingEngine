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
