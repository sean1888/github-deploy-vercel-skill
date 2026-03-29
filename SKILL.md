---
name: github-deploy-vercel
description: Create a frontend project, push to GitHub, and deploy to Vercel. Use when the user wants a complete workflow from project creation to deployment, or says "create and deploy", "full deployment workflow", or "demo the deployment process".
metadata:
  author: sean1888
  version: "1.0.0"
---

# GitHub + Vercel Deployment Workflow

Complete workflow to create a frontend project, push to GitHub, and deploy to Vercel. This skill handles the entire process from zero to live deployment.

## Prerequisites Check

Before starting, verify all required tools are available:

```bash
# Check Node.js
node --version

# Check npm
npm --version

# Check git
git --version

# Check GitHub CLI
gh --version

# Check Vercel CLI
vercel --version
```

If any tool is missing, install it:
- Node.js: `brew install node` or download from https://nodejs.org
- GitHub CLI: `brew install gh`
- Vercel CLI: `npm install -g vercel`

## Authentication Check

Ensure all services are authenticated:

```bash
# GitHub authentication
gh auth status

# Vercel authentication
vercel whoami
```

If not authenticated, guide the user:
- GitHub: `gh auth login` (choose GitHub.com, HTTPS, browser login)
- Vercel: `vercel login` (recommend GitHub or Google)

## Workflow Steps

### Step 1: Create Frontend Project

Create a Vite React project (fast, modern, works well with Vercel):

```bash
# Ask user for project name and location
# Default: ~/demo-vercel-app

mkdir -p <project-path>
cd <project-path>
npm create vite@latest . -- --template react
npm install
```

Alternative templates available:
- `react-ts` - React with TypeScript
- `vue` - Vue.js
- `vue-ts` - Vue.js with TypeScript
- `svelte` - Svelte
- `vanilla` - Plain JavaScript

### Step 2: Initialize Git and Commit

```bash
cd <project-path>
git init
git add .
git commit -m "Initial commit: Vite React app"
```

### Step 3: Create GitHub Repository and Push

```bash
cd <project-path>
gh repo create <repo-name> --public --source=. --remote=origin --push
```

Options:
- `--public` or `--private` based on user preference
- Repo name defaults to directory name

Output: GitHub repository URL (e.g., https://github.com/user/repo-name)

### Step 4: Deploy to Vercel

Check Vercel teams first:

```bash
vercel teams list --format json
```

If multiple teams, ask user to select one. Use the team slug for `--scope`.

Deploy:

```bash
cd <project-path>
vercel deploy -y --no-wait --scope <team-slug>
```

This automatically:
- Creates a Vercel project
- Links it to the directory
- Uploads and builds the project

### Step 5: Verify Deployment

```bash
vercel inspect <deployment-url>
```

Wait for status "Ready" and return the production URLs to the user.

## Output Format

Always provide a summary at the end:

```
🎉 Deployment Complete!

| Step | Status | Details |
|------|--------|---------|
| Create Project | ✅ | Vite React app at <path> |
| Push to GitHub | ✅ | https://github.com/<user>/<repo> |
| Deploy to Vercel | ✅ | Status: Ready |

## Your Website
Production URL: https://<project>.vercel.app

## Management
- GitHub: https://github.com/<user>/<repo>
- Vercel Dashboard: https://vercel.com/<team>/<project>

## Next Steps
To enable automatic deployments on git push:
1. Go to Vercel project settings
2. Connect the GitHub repository
3. Future pushes will auto-deploy
```

## Troubleshooting

### GitHub CLI not authenticated

```
Please run: gh auth login
Choose: GitHub.com → HTTPS → Login with web browser
```

### Vercel CLI not authenticated

```
Please run: vercel login
Recommended: Use GitHub or Google account
```

### GitHub repo creation fails

Check if repo name already exists or user lacks permissions:
```bash
gh repo list <username>
```

### Vercel deployment fails

Common causes:
- Build errors: Check `package.json` scripts
- Framework not detected: Add `framework` field to `vercel.json`
- Network issues: Retry with `vercel deploy`

### Git connection to Vercel fails

Manual connection steps:
1. Go to https://vercel.com/<team>/<project>/settings
2. Find "Git Repository" section
3. Click "Connect" and select the GitHub repo

## User Preferences

Ask the user before proceeding:
1. Project name/location
2. Public or private GitHub repo
3. Which Vercel team (if multiple)

## Safety Notes

- Never push to git without user approval
- Never deploy to production without explicit request (default to preview)
- Keep `.vercel/` directory in `.gitignore` (auto-added by CLI)