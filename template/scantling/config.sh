# Scantling hook configuration. Sourced by every hook. Plain sh, no bashisms.

# Which Scantling this repo is running. Set at install, changed only by an
# upgrade. Scantling makes no network call and never checks for updates: this
# is here so that "what am I running" has an answer without one, and so an
# upgrade can tell which migration steps apply. See section 11.
SCANTLING_VERSION=2.2.0

# Branches that reach users. A push here whose range holds critical work
# needs Gate 2 PROCEED in the audit entry, and feature work at standard or
# above needs a Reality-check line.
SCANTLING_PROTECTED_BRANCHES="main"

# Branches the pre-push gate looks at at all.
SCANTLING_AUDITED_BRANCHES="main develop"

# Lowest declared tier, among the commits being pushed, that needs an entry in
# scantling/audits/AUDIT-LOG.md. Below it, the commit messages (Tier,
# Tier-reason, Reality-check) and the checks pre-push runs itself are the
# record. critical = audit entries for critical work and releases only.
# trivial = every push, the 2.1 behaviour.
SCANTLING_AUDIT_MIN_TIER=critical

# Tags matching this (grep -E, on the tag name) are releases. Pushing one needs
# a last audit entry with a "Release: <tag>" line. Empty = no release gate.
SCANTLING_RELEASE_TAG_PATTERN='^v[0-9]'

# 1 = every push to an audited branch must also change scantling/STATE.md, the
# 2.1 behaviour. 0 = STATE.md is rewritten at session close only.
SCANTLING_STATE_ON_PUSH=0

# Files matching this (grep -E) count as code. Code at tier standard or above
# ships with a scenario. Matching this sets the tier floor to standard.
SCANTLING_CODE_PATTERN='^(src|app|lib|components|db|server|packages|api)/'

# Files that are the product, for ratio.sh only: code plus anything else users
# get, such as content/ on a content site. Unset = SCANTLING_CODE_PATTERN.
# SCANTLING_PRODUCT_PATTERN='^(src|app|lib|content)/'

# Paths whose tier floor is critical. A commit may still declare a lower tier,
# but must justify it on the record with a Tier-reason line.
SCANTLING_CRITICAL_PATTERN='^(app/api|lib/auth|db/|server/auth)'

# Tier assumed when a commit declares none and touches no code at all.
SCANTLING_DEFAULT_TIER=trivial

# Lowest tier at which a feature commit needs a Gate 1 PROCEED and an
# EVIDENCE.md. Below it the brief is enough to commit. critical = Gate 1 is a
# gate where being wrong is expensive. standard = the 2.1 behaviour, which in
# practice ran Gate 1 after the code was written, to satisfy the hook.
SCANTLING_GATE1_MIN_TIER=critical

# 1 = a commit may declare a tier below its path-implied floor, with a
# Tier-reason line of 20 characters or more. 0 = the floor is hard.
# Turning this off brings back the 1.0 behaviour: path decides, and trivial
# changes on critical paths pay the full toll.
SCANTLING_ALLOW_TIER_DOWNGRADE=1

# Soft cap on scantling/STATE.md in words: past it, pre-commit warns. Past the
# hard cap it refuses. STATE.md is rewritten, not grown; the hard cap is what
# keeps it from becoming the 600-line handoff Scantling replaced. 0 = off.
SCANTLING_STATE_MAX_WORDS=400
SCANTLING_STATE_HARD_MAX_WORDS=800

# Entries allowed in the live AUDIT-LOG.md before pre-push demands an archive
# into scantling/audits/archive/. Append-only is about integrity, not about one
# file growing forever. 0 = never demand.
SCANTLING_AUDIT_MAX_ENTRIES=20

# Dated archive files: superseded by scantling/, kept for history, never edited.
# The pre-commit hook refuses to stage a change to one. Set this when a file
# is marked "replaced" in scantling/knowledge/SOURCES.md. Empty = nothing archived.
SCANTLING_ARCHIVED_PATTERN=''

# Commands run by pre-push on every branch. Empty string = skip.
# SCANTLING_CHECK_n_PATHS (grep -E) runs that check only when a file it covers
# is in the push. Empty = always run. Include the check's own inputs (lock
# file, test config) in the pattern. If pre-push cannot work out the range, it
# runs everything. SCANTLING_CHECK_ALL=1 git push forces every check; run the
# full set nightly or in CI (ci/scantling-check.yml) so nothing goes stale.
SCANTLING_CHECK_1="{{e.g. npx tsc --noEmit}}"
SCANTLING_CHECK_1_PATHS=''
SCANTLING_CHECK_2=""
SCANTLING_CHECK_2_PATHS=''
SCANTLING_CHECK_3=""
SCANTLING_CHECK_3_PATHS=''

# Forbid the em dash (U+2014) in added lines and commit messages. 1 = on.
SCANTLING_FORBID_EMDASH=1

# Action packs (SCANTLING.md rule 10). Read by scantling/tools/pack-route.sh,
# the Claude Code UserPromptSubmit hook; other agents follow the rule by hand.
# auto   = open-ended asks (design, ideas, features) get a pack, operational
#          asks (push, commit, run the tests) pass as written.
# always = every ask except slash commands and raw: messages.
# off    = never.
SCANTLING_PACK_MODE=auto

# 1 = show the pack and wait for a go. 0 = show it and carry it out.
SCANTLING_PACK_CONFIRM=0

# Optional overrides for the router's word lists (grep -E, matched against the
# lowercased message). Leave unset to use the defaults in pack-route.sh.
# SCANTLING_PACK_TRIGGER_PATTERN='design|redesign|idea|feature|...'
# SCANTLING_PACK_PASS_PATTERN='^(push|commit|run|test|...)([^a-z]|$)'
