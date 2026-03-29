# github-deploy-vercel Skill

A Claude Code skill that demonstrates the complete workflow: create a frontend project → push to GitHub → deploy to Vercel.

## What This Skill Does

When you say to Claude Code:
- "Create a frontend project and deploy it"
- "Demo the full deployment workflow"
- "Help me set up a project from scratch to production"

Claude will:
1. Create a Vite React project
2. Initialize git and commit
3. Create a GitHub repository and push
4. Deploy to Vercel
5. Return you the live URL

## Installation

### Option 1: Install via skills CLI

```bash
npx skills add sean1888/github-deploy-vercel-skill --global
```

### Option 2: Manual installation

```bash
git clone https://github.com/sean1888/github-deploy-vercel-skill.git
npx skills add ./github-deploy-vercel-skill --global
```

## Prerequisites

Before using this skill, ensure you have:

1. **Node.js** - `brew install node`
2. **GitHub CLI** - `brew install gh` + `gh auth login`
3. **Vercel CLI** - `npm install -g vercel` + `vercel login`

## Usage

After installation, just tell Claude Code:

```
Create a frontend project and deploy it to Vercel
```

Or with more details:

```
Create a Vue project named "my-app", push to GitHub as private repo, and deploy to Vercel
```

## Skill Structure

```
github-deploy-vercel-skill/
├── SKILL.md          # Main skill instructions for Claude
├── README.md         # This file
└── scripts/
    └── check-env.sh  # Optional: Environment check script
```

## License

MIT

## Author

sean1888