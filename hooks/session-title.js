const fs = require('fs')
const os = require('os')
const path = require('path')

let input = ''
process.stdin.on('data', d => (input += d))
process.stdin.on('end', () => {
  try {
    const { cwd = '', session_title: current } = JSON.parse(input)
    if (current) return
    const slug = cwd.replace(/\\/g, '/').match(/\/\.claude\/worktrees\/([^/]+)/)?.[1]
    if (!slug) return

    const jobs = path.join(os.homedir(), '.claude', 'my-jobs')
    for (const job of fs.readdirSync(jobs)) {
      const state = path.join(jobs, job, 'state.md')
      const file = path.join(jobs, job, 'title')
      if (!fs.existsSync(state) || !fs.existsSync(file)) continue
      if (!fs.readFileSync(state, 'utf8').split('\n').some(line => line.trim() === `Name: ${slug}`)) continue
      const title = fs.readFileSync(file, 'utf8').trim()
      if (title) {
        process.stdout.write(JSON.stringify({
          hookSpecificOutput: { hookEventName: 'UserPromptSubmit', sessionTitle: title },
        }))
      }
      return
    }
  } catch {}
})
