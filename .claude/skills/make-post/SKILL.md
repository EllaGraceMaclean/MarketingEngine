---
name: make-post
description: Write one extra Instagram post from an idea Ella describes in a sentence, in whichever format suits it. Use when Ella has a one-off idea outside the weekly pack or types /make-post.
argument-hint: "[the idea, in a sentence]"
---

# Make one post

1. Read every file in `brand/`, including the examples.
2. If Ella gave no idea, ask for it in one line. If the idea describes a particular child or family, do not write it down; turn it into a general observation ("a child who...") and tell her you have done so.
3. Choose the format that suits the idea and say why in one line:
   - an explanation with steps: carousel;
   - a thought or observation: photo with a line, or text tile;
   - a movement or activity: reel, or a real photo of Ella.
4. Decide which pillar it belongs to.
5. Write it from the matching file in `templates/`, into `instagram/posts/extra/YYYY-MM-DD-short-name.md`, with status `drafted`.
6. Run the `compliance-reviewer` and the `voice-reviewer`. Rewrite and re-check as in `/make-week`. Set `checked` when both pass.
7. Once it passes, design it with the slide kit as `/make-week` step 4 describes, export the images and look at each one. Add a `canva.csv` row beside it for a carousel or text tile.
8. Show Ella the post and its finished images. When she approves it, set `approved` and save it to GitHub.
