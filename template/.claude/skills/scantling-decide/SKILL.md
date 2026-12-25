---
name: scantling-decide
description: Record a decision or a rejection in Scantling. Writes scantling/decisions/D-xxxx-slug.md plus its INDEX.md line, or appends an R- entry to scantling/knowledge/REJECTED.md. Use when a choice was just made, when the user says "let's go with", "we won't do", "decide", or /scantling-decide.
---
First test that it is a decision at all (SCANTLING.md rule 11): name the option turned down. If there is none, or the change applies or adjusts an existing D- inside its own spirit (one more token, a renamed label), do not write a record: give a one-line "Note: <what> (D-xxxx)" for the current gate file and the commit body, and stop.
Determine whether this is a decision (something chosen) or a rejection (something declined with no replacement). Grep INDEX.md and REJECTED.md for prior entries on the topic; if one exists, the new record must reference it and, for decisions, mark the old one superseded.
Decision: next free D- number, file from scantling/templates/DECISION.md, all sections filled including "Revisit when" as a concrete trigger. Add the INDEX.md line.
Rejection: next free R- number appended to REJECTED.md with why and a revisit trigger.
Never edit an existing record. Show the file and stop.
