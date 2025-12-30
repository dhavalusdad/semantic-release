# Semantic Release - Practical Examples

This document provides step-by-step examples for common scenarios when using Semantic Release with development and production environments.

---

## Setup Instructions

### 1. Install Dependencies

```bash
npm install
```

### 2. Initialize Husky (for commit message linting)

```bash
npx husky init
echo "npx --no -- commitlint --edit \$1" > .husky/commit-msg
```

### 3. Create a develop branch

```bash
git checkout -b develop
git push -u origin develop
```

---

## Example Workflows

### Example 1: Creating a Development Release

**Scenario:** You've added a new feature and want to test it in the development environment.

```bash
# 1. Ensure you're on develop branch
git checkout develop

# 2. Make your changes
# ... edit files ...

# 3. Stage your changes
git add .

# 4. Commit with conventional format (this will trigger a MINOR version bump)
git commit -m "feat(dashboard): add user analytics chart

Added a new analytics chart to the dashboard that displays user activity over time."

# 5. Push to trigger release
git push origin develop

# Result: Creates tag like v1.1.0-dev.1
```

### Example 2: Bug Fix in Development

```bash
# 1. On develop branch
git checkout develop

# 2. Fix the bug
# ... edit files ...

# 3. Commit (this will trigger a PATCH version bump)
git commit -m "fix(login): resolve session timeout issue

Fixed bug where users were logged out prematurely due to incorrect session timeout calculation."

# 4. Push
git push origin develop

# Result: Creates tag like v1.1.1-dev.1
```

### Example 3: Promoting to Production

**Scenario:** Development release is tested and ready for production.

```bash
# 1. Switch to main branch
git checkout main

# 2. Merge develop into main
git merge develop

# 3. Push to trigger production release
git push origin main

# Result: Creates stable tag like v1.1.1 (without -dev suffix)
```

### Example 4: Multiple Features Before Release

```bash
# Work on develop branch
git checkout develop

# Feature 1
git commit -m "feat(auth): add two-factor authentication"
git push origin develop
# Creates: v1.1.0-dev.1

# Feature 2
git commit -m "feat(profile): add avatar upload"
git push origin develop
# Creates: v1.2.0-dev.1

# Bug fix
git commit -m "fix(auth): resolve 2FA email delivery issue"
git push origin develop
# Creates: v1.2.1-dev.1

# When ready, merge to main
git checkout main
git merge develop
git push origin main
# Creates: v1.2.1 (production release)
```

### Example 5: Breaking Change (Major Version)

```bash
git checkout develop

# Make breaking change
git commit -m "feat(api)!: redesign authentication endpoints

BREAKING CHANGE: The /api/auth endpoints now use OAuth2 instead of JWT.
Clients must update their authentication flow to use the new OAuth2 endpoints."

git push origin develop
# Creates: v2.0.0-dev.1

# After testing, promote to production
git checkout main
git merge develop
git push origin main
# Creates: v2.0.0
```

### Example 6: Hotfix in Production

**Scenario:** Critical bug found in production that needs immediate fix.

```bash
# 1. Create hotfix branch from main
git checkout main
git checkout -b hotfix/critical-security-fix

# 2. Fix the issue
# ... edit files ...

# 3. Commit the fix
git commit -m "fix(auth): patch critical security vulnerability

Fixed SQL injection vulnerability in login endpoint."

# 4. Merge to main for immediate production release
git checkout main
git merge hotfix/critical-security-fix
git push origin main
# Creates: v1.2.2

# 5. Also merge back to develop to keep it updated
git checkout develop
git merge main
git push origin develop

# 6. Delete hotfix branch
git branch -d hotfix/critical-security-fix
```

### Example 7: Testing Release Without Publishing (Dry Run)

```bash
# Test what would happen without actually creating a release
npm run release:dry

# Output will show:
# - Next version number
# - Generated release notes
# - Files that would be committed
# - Tags that would be created
```

### Example 8: Documentation Update (No Release)

```bash
# Documentation changes don't trigger releases
git commit -m "docs: update API documentation

Added examples for new authentication endpoints."

git push origin develop
# No release created, just commits the changes
```

### Example 9: Refactoring Code

```bash
# Refactoring triggers a PATCH release
git commit -m "refactor(auth): improve authentication service structure

Reorganized authentication service for better maintainability without changing functionality."

git push origin develop
# Creates: v1.2.2-dev.1
```

### Example 10: Performance Improvement

```bash
# Performance improvements trigger a PATCH release
git commit -m "perf(dashboard): optimize chart rendering

Reduced chart rendering time by 50% through data caching."

git push origin develop
# Creates: v1.2.3-dev.1
```

---

## Commit Message Templates

### Feature
```bash
git commit -m "feat(scope): short description

Longer description explaining what was added and why.

Closes #123"
```

### Bug Fix
```bash
git commit -m "fix(scope): short description

Explanation of the bug and how it was fixed.

Fixes #456"
```

### Breaking Change
```bash
git commit -m "feat(scope)!: short description

BREAKING CHANGE: Detailed explanation of what broke and how to migrate.

Migration guide:
1. Update X to Y
2. Change A to B"
```

### Multiple Types in One Commit
```bash
git commit -m "feat(auth): add OAuth2 support

- Added OAuth2 authentication flow
- Updated login UI
- Added migration guide

BREAKING CHANGE: JWT authentication is deprecated.
Users must migrate to OAuth2 by following the migration guide."
```

---

## Version Bump Examples

| Commits | Current Version | Next Version (dev) | Next Version (prod) |
|---------|----------------|-------------------|---------------------|
| `fix: bug` | 1.0.0 | 1.0.1-dev.1 | 1.0.1 |
| `feat: feature` | 1.0.0 | 1.1.0-dev.1 | 1.1.0 |
| `feat!: breaking` | 1.0.0 | 2.0.0-dev.1 | 2.0.0 |
| `docs: update` | 1.0.0 | No release | No release |
| `fix: bug1`<br>`fix: bug2` | 1.0.0 | 1.0.1-dev.1 (first)<br>1.0.2-dev.1 (second) | 1.0.2 |
| `fix: bug`<br>`feat: feature` | 1.0.0 | 1.0.1-dev.1 (first)<br>1.1.0-dev.1 (second) | 1.1.0 |

---

## Checking Release Status

### View All Tags
```bash
git tag -l
```

### View Tags for Specific Version
```bash
git tag -l "v1.*"
git tag -l "*-dev.*"
```

### View Latest Release
```bash
git describe --tags --abbrev=0
```

### View Changelog
```bash
cat docs/CHANGELOG.md
```

### View Releases on GitHub
Visit: `https://github.com/YOUR_USERNAME/YOUR_REPO/releases`

---

## Troubleshooting Examples

### Problem: Commit rejected due to bad format

```bash
# ❌ This will be rejected by commitlint
git commit -m "added new feature"

# Error: type must be one of [feat, fix, docs, ...]

# ✅ Fix: Use conventional format
git commit -m "feat: add new feature"
```

### Problem: No release created

```bash
# Check if commits follow convention
git log --oneline -5

# If commits don't follow convention, amend them
git commit --amend -m "feat: proper commit message"
git push --force-with-lease
```

### Problem: Wrong version number

```bash
# Use dry run to check what would be released
npm run release:dry

# If wrong, check your commit messages
git log --oneline
```

### Problem: Need to delete a tag

```bash
# Delete local tag
git tag -d v1.2.3-dev.1

# Delete remote tag
git push origin :refs/tags/v1.2.3-dev.1

# Or use this shorthand
git push --delete origin v1.2.3-dev.1
```

---

## Best Practices Checklist

- [ ] Always use conventional commit format
- [ ] Test in development before promoting to production
- [ ] Use `npm run release:dry` to preview releases
- [ ] Keep develop and main branches in sync
- [ ] Review CHANGELOG.md after each release
- [ ] Use meaningful commit scopes (auth, dashboard, api, etc.)
- [ ] Write detailed commit bodies for complex changes
- [ ] Reference issue numbers in commits (Closes #123)
- [ ] Use breaking change footer for major versions
- [ ] Merge hotfixes back to develop branch

---

## Quick Command Reference

```bash
# Development workflow
git checkout develop
git add .
git commit -m "feat: add feature"
git push origin develop

# Production workflow
git checkout main
git merge develop
git push origin main

# Dry run
npm run release:dry

# View tags
git tag -l

# View changelog
cat docs/CHANGELOG.md
```
