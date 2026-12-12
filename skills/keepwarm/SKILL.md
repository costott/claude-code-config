---
name: keepwarm
description: Keep the prompt cache from expiring while waiting on something. Use when a session or subagent is about to wait on background work, a long command or the user.
---

# Keepwarm

Every model request restarts the cache's lifetime: one hour for the main session, five minutes for a subagent. While waiting, keep the gap between requests shorter than that.

## Main session

Applies when waiting on me (a question, plan approval, a stop condition) or on background work. Not after a final report.

1. Keep exactly one timer pending. Get the time 55 minutes ahead with `date -d '+55 minutes' '+%M %H %d %m *'`, then `CronCreate` with that expression, `recurring: false` and the prompt `keepwarm <n>/10`, starting at 1. (Ten is provisional: about nine hours.)
2. When it fires and the wait continues, arm the next one and reply in one line. Do nothing else: no status checks, file reads, notifications or roadmap.
3. Don't arm an eleventh; let the cache expire.
4. When the wait ends, `CronDelete` any pending timer.

A timer can't fire during a foreground call, so run anything that could take an hour in the background.

## Subagent

Never make one tool call that blocks for more than 270 seconds, and don't end your turn while waiting.

1. Start anything that could run longer in the background, recording its exit status when it ends:
   `<command> > <dir>/run.log 2>&1; echo $? > <dir>/run.exit`
2. Wait in the foreground, with a tool timeout of 300000 ms:
   `timeout 270 bash -c 'until [ -f "$0" ]; do sleep 5; done' <dir>/run.exit; cat <dir>/run.exit 2>/dev/null || echo waiting`
3. On `waiting`, run step 2 again.

For something other than your own command (CI, a remote job), loop the same way on a command that checks it.
