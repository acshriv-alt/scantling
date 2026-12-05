---
name: scantling-pack
description: Expand an open-ended ask into a Scantling action pack (role, goal, context, scope, deliverable, done-when) before doing the work. Use when the scantling pack hook asks for one, when the owner asks to change a design, share ideas, propose an approach or build a feature, or on /scantling-pack.
---
Read scantling/templates/ACTION-PACK.md. Take the ask from the argument, or from the owner's last message.
If the ask is operational (push, commit, run, test, a precise edit), say no pack is needed and do it as written.
Otherwise: read SCANTLING.md and scantling/STATE.md, and grep scantling/decisions/INDEX.md, scantling/knowledge/REJECTED.md and scantling/knowledge/CONSTRAINTS.md for the ask's keywords. Do not read other files to write the pack.
Pick the kind and role from the template's role table. Fill every line of the format inside 250 words, the ask verbatim. Put guesses under Assumed rather than asking, unless a wrong guess touches live data, money, auth or anything a revert does not undo.
Show the pack. If SCANTLING_PACK_CONFIRM in scantling/config.sh is 1, stop and wait for a go. Otherwise carry it out as that role. If you delegate, the subagent's prompt is the pack verbatim.
Kind feature: the next step is /scantling-brief with the pack as its input, not code.
