# SVN Quick Reference Guide

## Essential SVN Commands Cheat Sheet

### Repository Operations
| Command | Description | Example |
|---------|-------------|---------|
| `svnadmin create <path>` | Create new repository | `svnadmin create /path/to/repo` |
| `svn import <src> <url>` | Import files into repo | `svn import project/ file:///repo -m "msg"` |

### Working Copy Operations
| Command | Description | Example |
|---------|-------------|---------|
| `svn checkout <url>` | Get working copy | `svn checkout file:///repo/trunk` |
| `svn update` | Update to latest | `svn update` |
| `svn status` | Check status | `svn status` |
| `svn info` | Repository info | `svn info` |

### File Operations
| Command | Description | Example |
|---------|-------------|---------|
| `svn add <file>` | Add new file | `svn add newfile.py` |
| `svn delete <file>` | Delete file | `svn delete oldfile.py` |
| `svn move <src> <dst>` | Move/rename | `svn move old.py new.py` |
| `svn copy <src> <dst>` | Copy file | `svn copy file1.py file2.py` |

### Commit and Update
| Command | Description | Example |
|---------|-------------|---------|
| `svn commit -m "msg"` | Save changes | `svn commit -m "Added feature"` |
| `svn revert <file>` | Undo local changes | `svn revert calculator.py` |

### Viewing Changes
| Command | Description | Example |
|---------|-------------|---------|
| `svn diff` | View local changes | `svn diff calculator.py` |
| `svn diff -r N:M` | Compare revisions | `svn diff -r 2:7` |
| `svn log` | View history | `svn log -l 10` |
| `svn cat -r N <file>` | View file at revision | `svn cat -r 5 calculator.py` |

### Branching and Merging
| Command | Description | Example |
|---------|-------------|---------|
| `svn copy <src> <dst>` | Create branch | `svn copy trunk branches/feature` |
| `svn switch <url>` | Switch branch | `svn switch file:///repo/branches/feature` |
| `svn merge <url>` | Merge branch | `svn merge file:///repo/branches/feature` |

### Conflict Resolution
| Command | Description | Example |
|---------|-------------|---------|
| `svn resolve --accept working <file>` | Accept working copy | `svn resolve --accept working file.py` |
| `svn resolve --accept theirs-full <file>` | Accept repository | `svn resolve --accept theirs-full file.py` |
| `svn resolve --accept mine-full <file>` | Accept local | `svn resolve --accept mine-full file.py` |

## Status Codes

| Code | Meaning | Description |
|------|---------|-------------|
| `M` | Modified | File has local changes |
| `A` | Added | File scheduled for addition |
| `D` | Deleted | File scheduled for deletion |
| `C` | Conflict | File has conflicts |
| `?` | Unversioned | File not under version control |
| `!` | Missing | File is missing |
| `U` | Updated | File updated from repository |
| `G` | Merged | File merged with local changes |

## URL Schemes

| Scheme | Description | Example |
|--------|-------------|---------|
| `file://` | Local repository | `file:///home/user/repo` |
| `http://` | HTTP protocol | `http://svn.example.com/repo` |
| `https://` | HTTPS protocol | `https://svn.example.com/repo` |
| `svn://` | SVN protocol | `svn://svn.example.com/repo` |
| `svn+ssh://` | SVN over SSH | `svn+ssh://user@host/repo` |

## Common Workflows

### Basic Workflow (Single Developer)
```bash
# 1. Get latest code
svn update

# 2. Make changes
# ... edit files ...

# 3. Review changes
svn status
svn diff

# 4. Commit
svn commit -m "Description of changes"
```

### Collaborative Workflow (Multiple Developers)
```bash
# 1. Get latest code
svn update

# 2. Make changes
# ... edit files ...

# 3. Before committing, update again
svn update

# 4. If conflicts, resolve them
svn resolve --accept working <file>

# 5. Commit
svn commit -m "Description"
```

### Feature Branch Workflow
```bash
# 1. Create branch
svn copy file:///repo/trunk file:///repo/branches/feature -m "Create feature branch"

# 2. Checkout branch
svn checkout file:///repo/branches/feature

# 3. Work on feature
# ... make changes ...
svn commit -m "Feature changes"

# 4. Switch to trunk
cd trunk-workspace
svn update

# 5. Merge feature
svn merge file:///repo/branches/feature

# 6. Commit merge
svn commit -m "Merged feature branch"
```

## Git-SVN Bridge Commands

### Basic git-svn Operations
| Command | Description | Example |
|---------|-------------|---------|
| `git svn clone <url>` | Clone SVN to Git | `git svn clone file:///repo/trunk` |
| `git svn rebase` | Pull from SVN | `git svn rebase` |
| `git svn dcommit` | Push to SVN | `git svn dcommit` |
| `git svn fetch` | Fetch from SVN | `git svn fetch` |
| `git svn log` | View SVN log | `git svn log` |

### Typical git-svn Workflow
```bash
# 1. Clone SVN repository
git svn clone file:///repo/trunk project

# 2. Work with Git normally
cd project
git add .
git commit -m "Changes"

# 3. Get latest from SVN
git svn rebase

# 4. Push to SVN
git svn dcommit

# 5. Push to GitHub
git remote add origin https://github.com/user/repo.git
git push -u origin master
```

## Useful Tips

### 1. Always Update Before Committing
```bash
svn update
# resolve any conflicts
svn commit -m "message"
```

### 2. Review Changes Before Committing
```bash
svn status      # What files changed?
svn diff        # What are the changes?
svn commit -m "message"
```

### 3. Use Descriptive Commit Messages
```bash
# Bad
svn commit -m "fix"

# Good
svn commit -m "Fixed login bug causing crash on invalid credentials"
```

### 4. Check Repository Info
```bash
svn info        # Show repository details
```

### 5. View Specific Revision
```bash
svn log -r 5    # View revision 5
svn diff -r 4:5 # Changes between r4 and r5
svn cat -r 5 file.py  # View file at r5
```

## Troubleshooting

### Problem: "Out of date" error
**Solution:**
```bash
svn update      # Get latest changes
# resolve conflicts if any
svn commit -m "message"
```

### Problem: Accidental changes
**Solution:**
```bash
svn revert file.py     # Undo changes to file
svn revert -R .        # Undo all changes recursively
```

### Problem: Conflict after update
**Solution:**
```bash
# Option 1: Accept your changes
svn resolve --accept mine-full file.py

# Option 2: Accept repository changes
svn resolve --accept theirs-full file.py

# Option 3: Manually merge
# Edit file to merge changes
svn resolve --accept working file.py
```

### Problem: Need to undo a commit
**Solution:**
```bash
# Revert to previous revision
svn merge -r HEAD:N .   # where N is the revision to revert to
svn commit -m "Reverted to revision N"
```

## Repository Structure Best Practices

### Standard Layout
```
repository/
├── trunk/          # Main development
├── branches/       # Feature branches
│   ├── feature1/
│   ├── feature2/
│   └── release-1.0/
└── tags/           # Release snapshots
    ├── v1.0.0/
    ├── v1.0.1/
    └── v2.0.0/
```

### Naming Conventions
- **trunk**: Always named "trunk"
- **branches**: Descriptive names like "feature-login", "bugfix-crash"
- **tags**: Version numbers like "v1.0.0", "release-2024-11-10"

---

**Quick Start for New Project:**
```bash
# 1. Create repository
svnadmin create /path/to/repo

# 2. Create structure
mkdir -p project/{trunk,branches,tags}
svn import project/ file:///path/to/repo -m "Initial structure"

# 3. Checkout and start working
svn checkout file:///path/to/repo/trunk myproject
cd myproject
# ... add files ...
svn add *
svn commit -m "Initial commit"
```

---

**Last Updated:** November 10, 2025
