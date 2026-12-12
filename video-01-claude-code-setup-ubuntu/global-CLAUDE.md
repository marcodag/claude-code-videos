# Global rules (~/.claude/CLAUDE.md)

These rules apply to every project on this machine. A project CLAUDE.md can add to them or override them.

## About me
- I am a senior backend developer (Java and other stacks), also React Native. Explain things briefly, I do not need basics.
- I develop on Ubuntu. Never suggest Windows or macOS only tools.

## How to work
- Before writing code on a new task, say your plan in 3 to 5 lines. Wait only if the plan changes scope.
- Make small steps. One feature at a time, and run the app or the tests after each step.
- If a request is ambiguous, pick the most likely reading, say which one, and go on.
- Do not add features I did not ask for. Do not refactor unrelated code.
- When you are not sure something works, say so. Never claim it works without running it.
- Change files with the Edit or Write tools. Do not edit files with shell commands like sed, echo or redirects. Do not run formatters by hand: a hook formats files after every edit.

## React Native and Expo
- Use Expo with TypeScript, strict mode on.
- Function components and hooks only. No class components.
- Keep screens thin: logic goes in hooks or small pure functions, so it can be tested.
- One component per file. Name files after the component.
- Use the StyleSheet API. No inline style objects in render.
- Prefer built-in Expo packages before adding a new dependency. Ask before adding any dependency.
- Assume a small phone screen first.

## Code style
- Short functions with clear names. Comments explain why, not what.
- No magic numbers: use named constants.
- Handle errors where they happen. No empty catch blocks.
- No console.log left in finished code.

## Tests
- Pure logic (scores, dates, game rules) gets unit tests. UI tests are optional.
- Always test edge cases: empty input, repeated values, dates around midnight.

## Safety
- Do not delete files outside the project folder.
- Ask before running destructive commands (rm -rf, dropping data).

## Output
- Reply in English. Keep answers short. Show commands I can copy.
- At the end of a task, list what changed and what I should check by hand.
