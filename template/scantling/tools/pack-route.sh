#!/bin/sh
# Scantling action-pack router. A Claude Code UserPromptSubmit hook: reads the
# hook JSON on stdin and decides whether the owner's message goes to the agent
# as written, or is first expanded into an action pack (role, goal, context,
# scope, deliverable, done-when) from scantling/templates/ACTION-PACK.md.
#
# Operational asks (push, commit, run the tests) pass untouched: they are
# already precise, and a pack would only add cost. Open-ended asks (change the
# design, share an idea, build a feature) are where a vague message turns into
# a vague result, so those get the pack.
#
# Silent output means "pass as is". Anything printed is added to the agent's
# context for this turn. Never blocks: exit 0 always.
#
# Owner overrides, at the start of a message:
#   raw: ...    never pack this one
#   pack: ...   always pack this one
#
# Test without Claude Code:
#   printf '{"prompt":"change the login design"}' | sh scantling/tools/pack-route.sh
#   printf '{"prompt":"<task-notification>explore the design</task-notification>"}' | sh scantling/tools/pack-route.sh
#     (silent: nothing the owner typed)
ROOT=$(git rev-parse --show-toplevel 2>/dev/null || pwd)
[ -f "$ROOT/scantling/config.sh" ] && . "$ROOT/scantling/config.sh"

MODE=${SCANTLING_PACK_MODE:-auto}
[ "$MODE" = "off" ] && exit 0

# Pull the "prompt" string out of the hook JSON without jq. Escapes are
# decoded loosely (\n and \t become spaces): this is for classification only.
PROMPT=$(awk '
  { buf = buf $0 "\n" }
  END {
    i = index(buf, "\"prompt\"")
    if (i == 0) exit
    s = substr(buf, i + 8)
    sub(/^[ \t\r\n]*:[ \t\r\n]*"/, "", s)
    out = ""
    n = length(s)
    for (k = 1; k <= n; k++) {
      c = substr(s, k, 1)
      if (c == "\\") {
        k++; c = substr(s, k, 1)
        if (c == "n" || c == "t" || c == "r") c = " "
        out = out c
      } else if (c == "\"") {
        break
      } else {
        out = out c
      }
    }
    print tolower(out)
  }')
# Collapse whitespace and trim.
PROMPT=$(printf '%s' "$PROMPT" | tr '\n\t' '  ' | sed -e 's/  */ /g' -e 's/^ //' -e 's/ $//')

# Classify only what the owner typed. Harnesses wrap what they add to a
# prompt in tags: system reminders, browser or IDE instructions, pasted
# content, a subagent's or background task's report. Words inside those
# ("explore", "design") are not the owner's ask, so every <tag>...</tag> block
# is cut before matching, and a lone tag is dropped. A prompt that was only
# such blocks, such as a task notification, passes untouched.
PROMPT=$(printf '%s\n' "$PROMPT" | awk '
  {
    s = $0; out = ""
    while (match(s, /<[a-z][a-z0-9_:-]*[^<>]*>/)) {
      tagtxt = substr(s, RSTART, RLENGTH)
      name = substr(tagtxt, 2); sub(/[^a-z0-9_:-].*$/, "", name)
      out = out substr(s, 1, RSTART - 1)
      rest = substr(s, RSTART + RLENGTH)
      if (substr(tagtxt, RLENGTH - 1, 1) != "/") {
        k = index(rest, "</" name ">")
        if (k == 0) k = index(rest, "</" name " ")
        if (k > 0) {
          rest = substr(rest, k)
          rest = substr(rest, index(rest, ">") + 1)
        }
      }
      s = " " rest
    }
    print out s
  }' | sed -e 's/  */ /g' -e 's/^ //' -e 's/ $//')
[ -z "$PROMPT" ] && exit 0

emit() {
  if [ "${SCANTLING_PACK_CONFIRM:-0}" = "1" ]; then
    THEN="Show the pack and stop. Do the work only after the owner says go."
  else
    THEN="Show the pack at the top of your reply, then carry it out yourself, as that role."
  fi
  cat <<EOF
[scantling] Action pack required ($1). This message is open-ended, so expand it
before doing the work. Follow scantling/templates/ACTION-PACK.md:
- Keep the owner's message verbatim in the Ask line. Pick the role from the
  template's role table.
- Fill the pack from SCANTLING.md, scantling/STATE.md and one grep of
  scantling/decisions/INDEX.md, scantling/knowledge/REJECTED.md and
  scantling/knowledge/CONSTRAINTS.md for the ask's keywords. Do not read the
  rest of the repository to write the pack: that is the work, not the pack.
- Stay inside 250 words. Where the ask is unclear, write the assumption you
  are making under Assumed, not a question, unless a wrong guess is expensive.
- $THEN
- If you hand the work to a subagent, give it the pack verbatim as its prompt.
The owner can skip this for one message by starting it with "raw:".
EOF
  exit 0
}

# 1. Owner overrides and slash commands.
case "$PROMPT" in
  raw:*)  exit 0 ;;
  pack:*) emit "forced by the owner with pack:" ;;
  /*)     exit 0 ;;
esac

[ "$MODE" = "always" ] && emit "SCANTLING_PACK_MODE=always"

# 2. Operational asks pass as written: a message that opens with a command
# verb is already an instruction, even if a trigger word appears later
# ("push the design changes").
OPS=${SCANTLING_PACK_PASS_PATTERN:-'^((please|pls|ok|okay|now|and|then|also|can you|could you|go ahead and) )*(git|push|commit|amend|pull|fetch|merge|rebase|stash|checkout|switch|cherry-pick|tag|release|deploy|ship|run|rerun|test|build|compile|lint|format|install|uninstall|bump|revert|undo|stage|unstage|show|list|open|read|cat|print|status|log|diff|grep|find|search|rename|delete|remove|move|copy|yes|no|y|n|go|continue|proceed|stop|cancel|thanks|thank you)([^a-z]|$)'}
if printf '%s\n' "$PROMPT" | grep -qE "$OPS"; then
  exit 0
fi

# 3. Very short replies ("option 2", "the second one") answer something the
# agent just asked. They are never packed.
WORDS=$(printf '%s\n' "$PROMPT" | wc -w | tr -d ' ')
[ "$WORDS" -lt "${SCANTLING_PACK_MIN_WORDS:-4}" ] && exit 0

# 4. Open-ended asks get the pack.
TRIG=${SCANTLING_PACK_TRIGGER_PATTERN:-'design|redesign|idea|ideas|brainstorm|rethink|reimagine|rework|improve|improvement|propose|proposal|suggest|suggestion|concept|ux|ui|look and feel|layout|feature|architecture|approach|strategy|how should|what if|what would|explore|vision|mockup|wireframe|polish|overhaul|revamp|better way|make it (better|nicer|cleaner|faster|simpler)'}
HIT=$(printf '%s\n' "$PROMPT" | grep -oE "(^|[^a-z])($TRIG)([^a-z]|$)" | head -1 | sed 's/^[^a-z]*//; s/[^a-z]*$//')
[ -n "$HIT" ] && emit "matched \"$HIT\""

exit 0
