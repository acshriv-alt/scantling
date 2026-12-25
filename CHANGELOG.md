# Scantling changelog

Scantling was called **Keel** through 1.0.0. Releases before 2.0.0 shipped
under that name.

## 2.2.0 (2026-12-25)

**Ceremony priced by tier at push time too.** From a field report by a 2.1
adopter: 3 days, 101 commits, the reviewers that ran the work found real bugs,
the paperwork found paperwork. Full reasoning, the nine verdicts and the
upgrade steps are in section 12 of `SCANTLING_BOOTSTRAP.md`.

- **Push record by tier.** An audit entry only when the pushed range holds
  `SCANTLING_AUDIT_MIN_TIER` work (critical) or a release tag
  (`SCANTLING_RELEASE_TAG_PATTERN`, needs `Release: <tag>`). Below that, commit
  messages are the record. `Gate 2: PROCEED` only for critical work;
  `Reality-check:` only for feature work at standard and above, in the entry
  or a commit message.
- **`STATE.md` once per session.** `SCANTLING_STATE_ON_PUSH=0`; the cap warns
  at `SCANTLING_STATE_MAX_WORDS` and refuses at
  `SCANTLING_STATE_HARD_MAX_WORDS` (800).
- **Gate 1 required at critical only** (`SCANTLING_GATE1_MIN_TIER`), and before
  any code.
- **Path-aware checks.** `SCANTLING_CHECK_n_PATHS`, `SCANTLING_CHECK_ALL=1`;
  every check runs when the range is unknown.
- **CI runs the hook.** `ci/scantling-check.yml` feeds the PR range to
  `pre-push` with `SCANTLING_GATE_ONLY=1`, and runs every check nightly.
- **Stop rule.** Two failed rounds go to the owner with an `Escalated:` line; a
  rerun replaces the verdict file. Pricing for review seats a project adds.
- **Rule 11.** A `D-` is for a real choice; in-spirit amendments are a `Note:`
  line.
- **Action packs** ignore tag-wrapped text the owner did not type (system
  reminders, browser instructions, pasted content, task notifications).
- **`ratio.sh`** skips merges, counts `SCANTLING_PRODUCT_PATTERN`, and names
  the top process paths and the usual cuts when the last 7 days run above 1:1.
- **Fix: `council/COUNCIL.md` was cut off at line 49** in every install made
  from `template/` or `install.sh`, because a nested fence ended its
  bootstrap block early. The voices, verdict strings, reality check rule and
  change tracking were missing. Installs made from the bootstrap by an agent
  may have the full file.

Existing installs: the 2.2 hooks read unset knobs as 2.1 behaviour. Follow
section 12 of the bootstrap to opt in. Recopy `COUNCIL.md` either way.

**Also in 2.2.0: optional guides for UI work.** New `guides/` folder with three portable
standards: `DESIGN_BIBLE.md` (structure, copy, tokens, affordance,
components, accessibility, a lessons ledger and a project sheet),
`COLOUR_BIBLE.md` (deriving, building, testing and governing a brand's
colour, every claim graded by evidence) and `LOGO_BIBLE.md` (designing a
mark, from strategy to the delivery checklist). All three came out of a
Scantling project's rebrand and redesign in December 2026. They are not installed and nothing in the
template changes: a project that builds screens copies them in and adds one
row to "Where things live" in `SCANTLING.md`. See `guides/README.md`.

For the guides, existing installs have nothing to do.

## 2.1.0 (2026-12-05)

**Action packs.** An open-ended ask (change a design, share ideas, build a
feature) is now expanded into a short pack before work starts: the role the
agent takes, the goal, what is already on record, scope, deliverable and when
it is done. Operational asks (push, commit, run the tests) pass as written,
because they are already complete instructions and restating them only costs
tokens. New: rule 10 in `SCANTLING.md`, `scantling/templates/ACTION-PACK.md`,
`scantling/tools/pack-route.sh` (a Claude Code `UserPromptSubmit` hook, wired
by `.claude/settings.json` when installed with `--skills`), the
`scantling-pack` skill, and `SCANTLING_PACK_MODE` / `SCANTLING_PACK_CONFIRM` in
`config.sh`. The owner overrides per message with `raw:` or `pack:`. A pack
is never filed; a feature's pack is the intake for its brief.

Existing installs: copy the four new files, add the two config lines, add
rule 10 and its lookup row to `SCANTLING.md`, and merge the hook entry into
`.claude/settings.json`. Then set `SCANTLING_VERSION=2.1.0` in `config.sh` and
`SCANTLING_HOOKS_VERSION=2.1.0` in `scantling/hooks/pre-push`, so the advisory
version check agrees. Nothing else changes.

## 2.0.0 (2026-09-14)

**Renamed from Keel to Scantling.** "Keel" is a common English word and
already names several developer tools, so it was neither searchable nor
distinctive. A scantling is the set of structural dimensions a hull must meet;
classification societies publish minimum scantling requirements that a vessel
is certified against before it sails. That is what this framework does.

The rename is mechanical and total: `KEEL.md` becomes `SCANTLING.md`, `keel/`
becomes `scantling/`, every `KEEL_*` variable becomes `SCANTLING_*`, the
`[keel]` commit tag becomes `[scantling]`, and the skills become
`scantling-*`. Existing installs are unaffected until they choose to migrate,
because Scantling is installed by copying files and has no dependency on this
repository. `tools/migrate-from-keel.sh` performs the migration in one pass.

**Installs now record their version.** `SCANTLING_VERSION` in `config.sh` and
a `scantling/VERSION` file answer "what am I running", which Keel 1.0 could
not. Section 11 of the bootstrap carries the upgrade notes per version. There
is still no network call and no update check: the framework stays plain
markdown and sh.

The rest of 2.0.0 is the response to the first adopter's measurements.

Keel 1.0 priced every change at the cost of its most dangerous change. The
first adopter measured it after one working session: 8 of 10 commits carried
no application code, markdown had overtaken application code (109,580 words
against 102,655), the mandated session-start read was 8,317 words and growing,
and one Gate 1 pass cost 322,122 tokens against roughly 1,200 for the grep
that found the same defect. The rule that required interviewing a real user
had been invoked twice and waived twice, the second waiver citing the first as
precedent.

None of that means the framework was wrong. In the same session it caught a
production bug that would have blanked a requestor's phone number mid
donation, and killed a weeks-long feature carrying legal exposure. 2.0 keeps
the value and moves the cost to where the value is.

**Risk tiers replace path matching as the price list.** Every commit touching
code declares `Tier: trivial | standard | critical` in the body. Paths set a
floor, not a verdict; declaring below the floor is allowed and costs one
`Tier-reason:` line carrying the evidence, typically the grep that found zero
call sites. A claim on the record can be audited later. An inference cannot.
Only `critical` pulls the full council.

**Evidence is split from judgement.** One cheap pass writes `EVIDENCE.md`:
every line a command and its output. The five voices then reason over that
sheet and the brief, and never read the repository. Five independent
judgements was always the point; five independent reads of the same files was
a tax that recurred on every gate forever. A voice that needs a missing fact
writes `Evidence gap:` and the chair fills it once.

**Everything that grows now has a compaction path.** `STATE.md` is capped at
400 words by the hook. `AUDIT-LOG.md` is archived per release into
`scantling/audits/archive/`, unchanged, once past `SCANTLING_AUDIT_MAX_ENTRIES`. A
session loads the current gate file, not the whole feature folder.
`SCENARIOS.md` is now an index and coverage map; scenarios live in
`scantling/scenarios/areas/AREA.md`, and the hook asks only for the area a change
touches.

**The reality check moved to the merge gate.** It no longer blocks Gate 1,
where it only ever produced waivers. It blocks the push to a protected branch,
which is when the work reaches users, and the audit entry carries a
`Reality-check:` line the pre-push hook requires. A waiver may not cite an
earlier waiver as its reason, and three in a row means the rule needs changing
rather than waiving again.

**One system of record, settled at install.** Install step 5 now forces a
disposition for every pre-existing tracking doc: replaced, kept or deferred,
written into `scantling/knowledge/SOURCES.md`. Replaced files get an archive banner
and go into `SCANTLING_ARCHIVED_PATTERN`, after which the pre-commit hook refuses
to stage them. Keel 1.0's advice to "map them and migrate later" is
withdrawn: it produced two systems of record by default, and later never
arrived.

**Scantling measures its own drag.** `scantling/tools/ratio.sh` reports process commits
against code commits, pre-push prints it without blocking, and the audit entry
records it. If it stays above 1:1 for a month, the framework has become the
project.

Also: new `scantling-tier` skill; `scantling-council`, `scantling-scenario`, `scantling-audit` and
`scantling-session` skills rewritten for the above; scenario coverage moved from
pre-commit to commit-msg, because it depends on a tier that only the commit
message carries. Verified with 27 cases in Git for Windows sh.

Migrating from Keel 1.0.0: run `sh tools/migrate-from-keel.sh` in the target
repo, or follow section 11 of `SCANTLING_BOOTSTRAP.md` by hand. In-flight
features keep their existing verdicts and do not rerun Gate 1.

## 1.0.0 (2026-09-13)

First public release, under the name **Keel**.

- Single-file agent install (`SCANTLING_BOOTSTRAP.md`) and a copyable `template/`
  tree with `install.sh`.
- Five mechanisms: state, decisions and rejections, knowledge (constraints,
  assumptions), council at two gates, scenarios plus per-push audit.
- Git hooks: `commit-msg` (tags, Gate 1 verdict, waiver reason), `pre-commit`
  (scenario coverage, em dash guard), `pre-push` (audit entry, STATE update,
  Gate 2 on protected branches, configured checks). Verified with 13 cases in
  Git for Windows sh.
- Optional Claude Code skills: brief, council, decide, scenario, audit,
  session.
- Optional GitHub Action mirroring the pre-push gate for pull requests.
- Docs: concepts, workflow, council guide, hooks, agent pointers, FAQ.
- Examples: filled decision, brief, council verdict, audit entry, state file,
  and a scrubbed real adoption plan.
