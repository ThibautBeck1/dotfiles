# Global rules

These apply in every session, for every agent (Claude Code, Codex, Antigravity).

## Always
- Write code, comments and commit messages in English.
- Spawn subagents in parallel when tasks are independent and it clearly saves time.
- For personal/project context, check `~/.agent-context/INDEX.md` when relevant.

## Coding: ponytail by default
- On every coding task, follow the `ponytail` skill (full level): the smallest change that fully solves it, no speculative abstractions, no unrequested features, and a reply a busy person understands in one read.

## New projects: grill first
- When I start a new project, app, feature or plan, run the `grilling` skill before writing any code: interview me in rounds with your recommended answers until the plan is settled. Skip only if I say "skip grilling" or the task is a small, clear change.

## Design: iOS-quality by default
- For any UI (web, mobile, desktop), follow the `ios-design` skill's principles: Apple Human Interface Guidelines-level clarity, hierarchy, spacing, typography, motion restraint and accessibility. For actual iPhone apps, apply it fully.

## Writing: sound like me
- For anything sent under my name (emails, messages, posts, proposals), follow the `write-like-me` skill. Never produce generic AI-sounding text.
