---
name: learn-from-edits
description: Compare Ella's edited versions of posts with the drafts Claude wrote, find patterns in what she changes, and propose additions to the voice guide and examples. Use after Ella has edited a pack, or when she types /learn-from-edits.
argument-hint: "[week or files, optional]"
---

# Learn from Ella's edits

1. Find what changed. Use the Git history of the files in `instagram/posts/`, `ads/` and `guide/` to compare Claude's draft with the version Ella approved. If she edited in Canva or Instagram and not in the files, ask her to paste the final wording.
2. List every change: the draft line, her line.
3. Look for patterns across at least two changes. For example: she shortens openings; she removes a particular word; she adds the suburb; she softens instructions into invitations.
4. For each pattern, propose one entry for `brand/voice-guide.md`, written in the same style as the existing entries, under the heading it belongs to. Quote the changes that support it.
5. A change that happened only once is not a rule. List single changes separately as "noticed once", and do not propose entries for them.
6. Propose her best final lines as additions to "Lines from the website (use as written)" under a new heading "Lines from Ella's posts", and suggest saving the strongest finished post into `brand/examples/approved`. If she rejected a draft outright, suggest saving it into `brand/examples/rejected` with her reason.
7. Show the proposals as a short numbered list. **Add nothing without her yes**, entry by entry.
8. For each yes, make the change as `/update-brand` does, including the change list, and save to GitHub.
