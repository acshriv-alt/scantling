---
name: scantling-audit
description: Prepare a push the Scantling way. Works out what record the push needs from its highest tier, runs the checks it covers, writes an A- entry in scantling/audits/AUDIT-LOG.md only for critical work or a release, then stops and asks for push approval. Use for /scantling-audit, "prepare push", "ready to push", "audit this", "release".
---
Read scantling/config.sh for the target branch rules. Determine the push range (remote branch tip to HEAD).
Collect the declared Tier of every commit in the range. If the highest is below SCANTLING_AUDIT_MIN_TIER and this is not a release, no audit entry and no extra commit are needed: check that feature work at standard or above bound for a protected branch has a Reality-check line in a commit message (if not, it goes in the next commit body, or amend the tip before pushing), list the commits with their tiers, say which checks pre-push will run for the changed paths, then go straight to the push question below.
Otherwise write an entry. Run the SCANTLING_CHECK_n that cover the changed paths and any build command the project uses. Capture the actual output lines that matter (error counts, bundle sizes). The entry records the highest tier, and quotes any Tier-reason verbatim: a downgrade is exactly what a later reader needs to see. For a release add "Release: <tag>".
List scenarios touched in the range and their current Status lines.
For protected branches confirm COUNCIL-2.md exists with a PROCEED verdict; otherwise say so and stop.
For protected branches write the Reality-check line. If the feature was estimated over two days, it needs a real person quoted, or an explicit waiver plus a new AS- entry. Check scantling/audits/ for the two previous entries: if both waived, say so out loud, because three in a row means the rule needs changing rather than waiving again. A waiver may never cite an earlier waiver as its reason.
Run sh scantling/tools/ratio.sh and put the output in the Process ratio line.
If AUDIT-LOG.md is over SCANTLING_AUDIT_MAX_ENTRIES, move the shipped entries unchanged into scantling/audits/archive/AUDIT-LOG-<version>.md and leave a pointer line, before appending.
Do not rewrite scantling/STATE.md here unless SCANTLING_STATE_ON_PUSH=1; that is session close's job. Append the audit entry from scantling/templates/AUDIT.md with the real evidence. Commit with "[scantling] audit A-xxxx for <feature>" and a Tier line.
Show the entry. Ask: "Push to <branch>? (yes/no)". Do not push without a yes in this conversation for this push.
