# Sub-jobs

A sub-job is a job within a job, with its own folder, session and decisions. Make one when part of the work is a job of its own, using `<skill-dir>/scripts/new-job.sh`, with `Session: none` until a session picks it up.

## Linking

The link lines sit after `Changes:` in the head of `state.md`:

- the sub-job has `Parent: <folder name>`;
- the parent has `Sub-jobs: <folder name>, <folder name>`.

## Working across the two

- A job's work is done in that job. A session given work that belongs to another job names that job and its session, and does none of it.
- Read the `state.md` and `decisions.md` of the other job whenever you rely on them, in place of copying them. Read each open sub-job before you report the status of the parent.
- The decisions of the user in the parent bind a sub-job where they cover its work, unless its own supersede them.
- A sub-job names in its `state.md` the facts of the parent that it relies on. The parent keeps those facts while the sub-job is open.
- Write into the folder of the other job what it would otherwise get wrong or do again: a decision, a status, a fact, a defect, the outcome. Read the file again just before you write, and change only the lines concerned, never the `Session:` line. Before you rewrite your own `state.md`, read it again and keep what the other job wrote.
- A question is put to the user once, by the job that owns the decision. The other job has an open item with `waits on <JOB-n>`.
