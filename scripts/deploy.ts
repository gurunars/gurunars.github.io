// Publishes dist/ as the whole of the branch that GitHub Pages serves. The CI workflow runs it after the build.
//
// Takes from its environment: GITHUB_ACTOR and GITHUB_TOKEN.
import { execFileSync } from 'node:child_process'

const site = new URL('../dist/', import.meta.url)

const git = (...args: readonly string[]): void => {
  execFileSync('git', args, { cwd: site, stdio: 'inherit' })
}

const { GITHUB_ACTOR, GITHUB_TOKEN } = process.env
if (!GITHUB_ACTOR || !GITHUB_TOKEN) {
  throw new Error('GITHUB_ACTOR and GITHUB_TOKEN are needed')
}

git('init')
git('config', 'user.email', 'gurunars@gmail.com')
git('config', 'user.name', 'Anton Berezin')
git('add', '.')
git('commit', '--message', 'init')
git(
  'push',
  '--force',
  `https://${GITHUB_ACTOR}:${GITHUB_TOKEN}@github.com/gurunars/gurunars.github.io.git`,
  'HEAD:master',
)
