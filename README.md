# Semantic Release Setup

This project uses [Semantic Release](https://semantic-release.gitbook.io/) to automate versioning and package releases based on conventional commits.

## 🚀 Quick Start

### 1. Install Dependencies
```bash
npm install
```

### 2. Initialize Husky (Commit Message Linting)
```bash
npx husky init
echo "npx --no -- commitlint --edit \$1" > .husky/commit-msg
```

### 3. Create Development Branch
```bash
git checkout -b develop
git push -u origin develop
```

## 📋 How It Works

Semantic Release automatically:
- ✅ Analyzes commit messages
- ✅ Determines version bumps (major, minor, patch)
- ✅ Generates release notes
- ✅ Creates Git tags
- ✅ Updates CHANGELOG
- ✅ Creates GitHub releases

## 🌿 Branch Strategy

| Branch | Environment | Tag Format | Example |
|--------|-------------|------------|---------|
| `develop` | Development | `vX.Y.Z-dev.N` | `v1.2.3-dev.1` |
| `main` | Production | `vX.Y.Z` | `v1.2.3` |

## 💬 Commit Message Format

Use [Conventional Commits](https://www.conventionalcommits.org/):

```
<type>(<scope>): <subject>

<body>

<footer>
```

### Types and Version Bumps

| Type | Version Bump | Example |
|------|--------------|---------|
| `fix:` | Patch (0.0.X) | `fix(auth): resolve login bug` |
| `feat:` | Minor (0.X.0) | `feat(dashboard): add analytics` |
| `feat!:` or `BREAKING CHANGE:` | Major (X.0.0) | `feat!: redesign API` |
| `docs:`, `chore:`, `style:` | No release | `docs: update README` |

### Examples

```bash
# Feature (minor version bump)
git commit -m "feat(auth): add OAuth2 authentication"

# Bug fix (patch version bump)
git commit -m "fix(login): resolve session timeout issue"

# Breaking change (major version bump)
git commit -m "feat(api)!: redesign user endpoints

BREAKING CHANGE: User API endpoints now use different response format."

# No release
git commit -m "docs: update installation guide"
```

## 🔄 Workflows

### Development Release
```bash
git checkout develop
git add .
git commit -m "feat: add new feature"
git push origin develop
# Creates: v1.1.0-dev.1
```

### Production Release
```bash
git checkout main
git merge develop
git push origin main
# Creates: v1.1.0
```

### Test Release (Dry Run)
```bash
npm run release:dry
```

## 📜 Available Scripts

```bash
npm run release          # Run semantic release on current branch
npm run release:dry      # Test release without publishing
npm run release:dev      # Release on develop branch
npm run release:prod     # Release on main branch
```

## 📚 Documentation

- [Complete Guide](./docs/SEMANTIC-RELEASE-GUIDE.md) - Comprehensive setup and usage guide
- [Examples](./docs/EXAMPLES.md) - Practical examples and workflows
- [Changelog](./docs/CHANGELOG.md) - Auto-generated changelog

## 🔧 Configuration Files

- `.releaserc.json` - Semantic Release configuration
- `commitlint.config.js` - Commit message linting rules
- `.github/workflows/release.yml` - GitHub Actions workflow

## 🎯 Quick Reference

```bash
# View all tags
git tag -l

# View development tags
git tag -l "*-dev.*"

# View changelog
cat docs/CHANGELOG.md

# Delete a tag
git tag -d v1.2.3-dev.1
git push --delete origin v1.2.3-dev.1
```

## ⚠️ Important Notes

> **Always use conventional commit format!** Without it, Semantic Release won't create releases.

> **Test with dry run first:** Use `npm run release:dry` to preview what would be released.

> **Keep branches in sync:** Always merge hotfixes back to develop branch.

## 🆘 Troubleshooting

### Commit rejected
```bash
# ❌ Wrong
git commit -m "added feature"

# ✅ Correct
git commit -m "feat: add feature"
```

### No release created
Check if your commits follow the conventional format:
```bash
git log --oneline -5
```

### Wrong version number
Preview the release first:
```bash
npm run release:dry
```

## 📖 Learn More

- [Conventional Commits](https://www.conventionalcommits.org/)
- [Semantic Release](https://semantic-release.gitbook.io/)
- [Commitlint](https://commitlint.js.org/)
