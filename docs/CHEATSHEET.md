# Semantic Release Cheat Sheet

## 🎯 Quick Commands

```bash
# Test release (dry run)
npm run release:dry

# Release on current branch
npm run release

# Release on develop
npm run release:dev

# Release on main
npm run release:prod
```

## 💬 Commit Message Format

```
<type>(<scope>): <subject>
```

### Common Types

| Type | Use Case | Version Bump |
|------|----------|--------------|
| `feat` | New feature | Minor (0.X.0) |
| `fix` | Bug fix | Patch (0.0.X) |
| `perf` | Performance | Patch (0.0.X) |
| `refactor` | Code refactor | Patch (0.0.X) |
| `docs` | Documentation | None |
| `chore` | Maintenance | None |
| `style` | Formatting | None |
| `test` | Tests | None |

### Breaking Changes

```bash
# Method 1: Use ! after type
git commit -m "feat!: breaking change description"

# Method 2: Use BREAKING CHANGE in footer
git commit -m "feat: description

BREAKING CHANGE: explanation of what broke"
```

## 📝 Commit Examples

```bash
# Feature (minor bump)
git commit -m "feat(auth): add OAuth2 login"

# Bug fix (patch bump)
git commit -m "fix(api): resolve timeout issue"

# Breaking change (major bump)
git commit -m "feat(api)!: redesign endpoints"

# Multiple lines
git commit -m "feat(dashboard): add analytics

Added user analytics dashboard with charts and metrics.

Closes #123"

# No release
git commit -m "docs: update README"
git commit -m "chore: update dependencies"
```

## 🌿 Branch Workflow

### Development
```bash
git checkout develop
git add .
git commit -m "feat: add feature"
git push origin develop
# → Creates v1.1.0-dev.1
```

### Production
```bash
git checkout main
git merge develop
git push origin main
# → Creates v1.1.0
```

### Hotfix
```bash
git checkout -b hotfix/bug-fix main
git commit -m "fix: critical bug"
git checkout main
git merge hotfix/bug-fix
git push origin main
# → Creates v1.0.1

git checkout develop
git merge main
git push origin develop
```

## 🏷️ Tag Management

```bash
# List all tags
git tag -l

# List dev tags
git tag -l "*-dev.*"

# List production tags
git tag -l "v*" --exclude "*-dev.*"

# View tag details
git show v1.2.3

# Delete local tag
git tag -d v1.2.3-dev.1

# Delete remote tag
git push --delete origin v1.2.3-dev.1

# Fetch all tags
git fetch --tags
```

## 📊 Version Examples

| Commits | Current | Next (dev) | Next (prod) |
|---------|---------|------------|-------------|
| `fix: bug` | 1.0.0 | 1.0.1-dev.1 | 1.0.1 |
| `feat: feature` | 1.0.0 | 1.1.0-dev.1 | 1.1.0 |
| `feat!: breaking` | 1.0.0 | 2.0.0-dev.1 | 2.0.0 |
| `docs: update` | 1.0.0 | No release | No release |

## 🔍 Debugging

```bash
# Check commit history
git log --oneline -10

# Check what would be released
npm run release:dry

# View current version
git describe --tags --abbrev=0

# View changelog
cat docs/CHANGELOG.md

# Check if commit follows convention
npx commitlint --from HEAD~1 --to HEAD
```

## ⚠️ Common Issues

### Issue: Commit rejected
```bash
# ❌ Wrong
git commit -m "added feature"

# ✅ Correct
git commit -m "feat: add feature"
```

### Issue: No release created
```bash
# Check commits follow convention
git log --oneline -5

# Amend last commit if needed
git commit --amend -m "feat: proper message"
```

### Issue: Wrong version
```bash
# Preview release first
npm run release:dry

# Check commit messages
git log --oneline
```

## 📋 Setup Checklist

- [ ] Install dependencies: `npm install`
- [ ] Initialize Husky: `npx husky init`
- [ ] Create commit-msg hook
- [ ] Create develop branch
- [ ] Test with dry run: `npm run release:dry`
- [ ] Make first commit with conventional format
- [ ] Push and verify release

## 🎨 Scopes Examples

```bash
# Frontend
git commit -m "feat(ui): add dark mode"
git commit -m "fix(form): validation error"

# Backend
git commit -m "feat(api): add user endpoint"
git commit -m "fix(auth): token expiry"

# Database
git commit -m "feat(db): add migration"
git commit -m "fix(query): optimize performance"

# General
git commit -m "feat(core): add logging"
git commit -m "fix(config): env variables"
```

## 🚀 Release Workflow

```
1. Work on develop branch
   ↓
2. Commit with conventional format
   ↓
3. Push to trigger dev release (v1.1.0-dev.1)
   ↓
4. Test in development environment
   ↓
5. Merge to main when ready
   ↓
6. Push to trigger prod release (v1.1.0)
   ↓
7. Deploy to production
```

## 📦 Files Created by Semantic Release

```
docs/CHANGELOG.md          # Auto-generated changelog
package.json               # Version updated
.git/refs/tags/v*         # Git tags
GitHub Releases           # Release notes on GitHub
```

## 🔗 Useful Links

- [Conventional Commits](https://www.conventionalcommits.org/)
- [Semantic Release Docs](https://semantic-release.gitbook.io/)
- [Commitlint](https://commitlint.js.org/)

## 💡 Pro Tips

1. **Always use conventional commits** - No exceptions!
2. **Test with dry run first** - Avoid surprises
3. **Use meaningful scopes** - Makes changelog readable
4. **Write good commit bodies** - Explain the "why"
5. **Reference issues** - Use "Closes #123" in commits
6. **Keep branches in sync** - Merge hotfixes back to develop
7. **Review changelog** - Check after each release
8. **Use breaking changes wisely** - Document migration path

## 🎯 Quick Start

```bash
# 1. Setup
./setup.sh

# 2. Create feature
git checkout develop
git commit -m "feat: add awesome feature"
git push

# 3. Release to production
git checkout main
git merge develop
git push

# Done! 🎉
```
