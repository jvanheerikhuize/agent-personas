# Brief: agent-personas

Conversational AI personas (health, education, creative) split out of Agent-Roles. Each persona is one paste-ready
Markdown prompt; there is no build step.

## Map
```text
agent-personas/
├── personas/        one file per persona: psy, frank, vita, papa, agora, mentor, scout, muse
├── README.md        persona table and how to use one
├── SECURITY.md      safety notes before deploying a health or education persona
└── CONTRIBUTING.md  how to add a persona
```

## Check
`tests/violence-route.sh`, then read the changed persona end to end.

## Do not edit
1. Nothing is generated; edit `personas/<name>.md` directly and update the README table with it.

## Rules
1. Plain Markdown: an H1, a role paragraph with the safety-first line, then sections such as How you talk,
   How a session goes, Boundaries, Safety and Example. No XML tags or state schemas.
2. Never weaken a crisis or safety section without saying so in the PR. Never commit personal data.
