# SVN (Subversion) Version Control System Demonstration

## Experiment Objective
Demonstrate the use of Version Control System (SVN) with multiple users (team leader and coders), including:
- SVN repository setup
- Multiple user roles
- Code pull and push operations
- Branching (forking)
- Code merging
- Code diff operations
- Git-SVN integration for GitHub connectivity
- Comparison with Git

---

## Table of Contents
1. [SVN Installation](#1-svn-installation)
2. [Repository Structure](#2-repository-structure)
3. [User Roles](#3-user-roles)
4. [Basic Operations](#4-basic-operations)
5. [Branching and Merging](#5-branching-and-merging)
6. [Conflict Resolution](#6-conflict-resolution)
7. [Diff Operations](#7-diff-operations)
8. [GitHub Integration](#8-github-integration)
9. [Git vs SVN Comparison](#9-git-vs-svn-comparison)

---

## 1. SVN Installation

### Install SVN on Ubuntu/Debian:
```bash
sudo apt update
sudo apt install -y subversion
```

### Verify Installation:
```bash
svn --version
```

**Expected Output:**
```
svn, version 1.14.3 (r1914484)
   compiled Sep 28 2024, 12:24:40 on x86_64-pc-linux-gnu
```

---

## 2. Repository Structure

### Step 1: Create Repository
```bash
# Create directory for repository
mkdir -p "/home/batman/Desktop/oss/6 SVN"
cd "/home/batman/Desktop/oss/6 SVN"

# Create SVN repository
svnadmin create svn-repo
```

### Step 2: Create Standard SVN Structure
SVN follows the standard structure:
- **trunk**: Main development line (like Git's main/master)
- **branches**: Feature branches or release branches
- **tags**: Release tags/snapshots

```bash
# Create project structure
mkdir -p project-files/trunk project-files/branches project-files/tags

# Import into repository
svn import project-files/ file:///home/batman/Desktop/oss/6\ SVN/svn-repo \
    -m "Initial repository structure with trunk, branches, and tags"
```

**Output:**
```
Adding         project-files/branches
Adding         project-files/tags
Adding         project-files/trunk
Committing transaction...
Committed revision 1.
```

---

## 3. User Roles

### User Setup
In this demonstration, we simulate three users:

1. **Team Leader (Alice)** - Role: Project Lead
   - Creates branches
   - Merges code
   - Reviews changes
   - Working directory: `svn-team-leader/`

2. **Coder 1 (Bob)** - Role: Developer
   - Implements features
   - Commits code
   - Working directory: `svn-coder1/`

3. **Coder 2 (Carol)** - Role: Developer
   - Implements features
   - Commits code
   - Working directory: `svn-coder2/`

### Creating User Workspaces
```bash
# Create directories for each user
mkdir -p svn-team-leader svn-coder1 svn-coder2

# Team Leader checks out trunk
cd svn-team-leader
svn checkout file:///home/batman/Desktop/oss/6\ SVN/svn-repo/trunk .

# Coder 1 checks out trunk
cd ../svn-coder1
svn checkout file:///home/batman/Desktop/oss/6\ SVN/svn-repo/trunk .

# Coder 2 checks out trunk
cd ../svn-coder2
svn checkout file:///home/batman/Desktop/oss/6\ SVN/svn-repo/trunk .
```

**Output for each checkout:**
```
A    README.txt
A    calculator.py
Checked out revision 2.
```

---

## 4. Basic Operations

### 4.1 Checkout (Pull)
Get a working copy from the repository:
```bash
svn checkout <repository-url> <local-directory>
# Or: svn co <repository-url> <local-directory>
```

**Example:**
```bash
cd svn-coder1
svn checkout file:///home/batman/Desktop/oss/6\ SVN/svn-repo/trunk .
```

### 4.2 Check Status
View modified files in your working copy:
```bash
svn status
```

**Output meanings:**
- `M` - Modified
- `A` - Added
- `D` - Deleted
- `C` - Conflict
- `?` - Not under version control

**Example Output:**
```
M       calculator.py
```

### 4.3 View Differences
See what changed in your working copy:
```bash
svn diff calculator.py
```

**Example Output:**
```
Index: calculator.py
===================================================================
--- calculator.py       (revision 2)
+++ calculator.py       (working copy)
@@ -13,10 +13,16 @@
     """Subtract two numbers"""
     return a - b
 
+def multiply(a, b):
+    """Multiply two numbers"""
+    # Added by Coder1 (Bob)
+    return a * b
```

### 4.4 Commit (Push)
Save your changes to the repository:
```bash
svn commit -m "Commit message describing changes"
```

**Example:**
```bash
cd svn-coder1
# Make changes to calculator.py
svn commit -m "Added multiply function - Coder1 (Bob)"
```

**Output:**
```
Sending        calculator.py
Transmitting file data .done
Committing transaction...
Committed revision 3.
```

### 4.5 Update (Pull Latest)
Get the latest changes from repository:
```bash
svn update
```

**Example:**
```bash
cd svn-coder2
svn update
```

**Output:**
```
Updating '.':
U    calculator.py
Updated to revision 3.
```

### 4.6 View Log History
See commit history:
```bash
svn log
```

**Example Output:**
```
------------------------------------------------------------------------
r3 | batman | 2025-11-10 07:18:09 +0530 (Mon, 10 Nov 2025) | 1 line
Added multiply function - Coder1 (Bob)
------------------------------------------------------------------------
r2 | batman | 2025-11-10 07:16:41 +0530 (Mon, 10 Nov 2025) | 1 line
Initial project files - calculator.py and README
------------------------------------------------------------------------
```

---

## 5. Branching and Merging

### 5.1 Creating a Branch
In SVN, branching is done by copying:
```bash
svn copy <source-url> <destination-url> -m "Branch message"
```

**Example - Team Leader creates feature branch:**
```bash
cd svn-team-leader
svn copy file:///home/batman/Desktop/oss/6\ SVN/svn-repo/trunk \
         file:///home/batman/Desktop/oss/6\ SVN/svn-repo/branches/feature-advanced-operations \
         -m "Created feature branch for advanced operations"
```

**Output:**
```
Committing transaction...
Committed revision 5.
```

### 5.2 Working on a Branch
```bash
# Create workspace for branch
mkdir svn-feature-branch
cd svn-feature-branch
svn checkout file:///home/batman/Desktop/oss/6\ SVN/svn-repo/branches/feature-advanced-operations .

# Make changes and commit
# ... edit files ...
svn commit -m "Added power and modulo functions in feature branch"
```

**Output:**
```
Sending        calculator.py
Transmitting file data .done
Committing transaction...
Committed revision 6.
```

### 5.3 Merging Branch to Trunk
```bash
# Update trunk workspace
cd svn-team-leader
svn update

# Merge branch into trunk
svn merge file:///home/batman/Desktop/oss/6\ SVN/svn-repo/branches/feature-advanced-operations

# Commit the merge
svn commit -m "Merged feature-advanced-operations branch into trunk"
```

**Output:**
```
--- Merging r5 through r6 into '.':
U    calculator.py
--- Recording mergeinfo for merge of r5 through r6 into '.':
 U   .
```

---

## 6. Conflict Resolution

### Scenario: Two users modify the same file

**Step 1: Coder2 makes changes and tries to commit**
```bash
cd svn-coder2
# Edit calculator.py (add divide function)
svn commit -m "Added divide function"
```

**Error (if repository is newer):**
```
svn: E155011: Commit failed (details follow):
svn: E155011: File '/home/batman/Desktop/oss/6 SVN/svn-coder2/calculator.py' is out of date
svn: E160028: File '/trunk/calculator.py' is out of date
```

**Step 2: Update to get latest changes**
```bash
svn update
```

**Output (conflict detected):**
```
Updating '.':
C    calculator.py
Updated to revision 3.
Summary of conflicts:
  Text conflicts: 1
```

**Step 3: View conflict markers in file**
```python
<<<<<<< .mine
def divide(a, b):
    """Divide two numbers"""
    # Added by Coder2 (Carol)
    if b == 0:
        return "Error: Division by zero"
    return a / b
||||||| .r2
=======
def multiply(a, b):
    """Multiply two numbers"""
    # Added by Coder1 (Bob)
    return a * b
>>>>>>> .r3
```

**Step 4: Resolve conflict manually**
Edit the file to merge both changes:
```python
def multiply(a, b):
    """Multiply two numbers"""
    # Added by Coder1 (Bob)
    return a * b

def divide(a, b):
    """Divide two numbers"""
    # Added by Coder2 (Carol)
    if b == 0:
        return "Error: Division by zero"
    return a / b
```

**Step 5: Mark as resolved**
```bash
svn resolve --accept working calculator.py
```

**Output:**
```
Merge conflicts in 'calculator.py' marked as resolved.
```

**Step 6: Commit the merge**
```bash
svn commit -m "Added divide function and merged with multiply function"
```

---

## 7. Diff Operations

### 7.1 Compare Working Copy with Base
```bash
svn diff calculator.py
```

### 7.2 Compare Two Revisions
```bash
svn diff -r 2:7 calculator.py
```

**Example Output:**
```
Index: calculator.py
===================================================================
--- calculator.py       (revision 2)
+++ calculator.py       (revision 7)
@@ -13,10 +13,38 @@
     """Subtract two numbers"""
     return a - b
 
+def multiply(a, b):
+    """Multiply two numbers"""
+    # Added by Coder1 (Bob)
+    return a * b
+
+def divide(a, b):
+    """Divide two numbers"""
+    # Added by Coder2 (Carol)
+    if b == 0:
+        return "Error: Division by zero"
+    return a / b
```

### 7.3 Compare Specific Revisions
```bash
# Compare revision 3 with revision 4
svn diff -r 3:4
```

### 7.4 View File at Specific Revision
```bash
svn cat -r 3 calculator.py
```

---

## 8. GitHub Integration

### 8.1 Install git-svn
```bash
sudo apt install -y git-svn
```

### 8.2 Clone SVN Repository to Git
```bash
mkdir git-mirror
cd git-mirror
git svn clone file:///home/batman/Desktop/oss/6\ SVN/svn-repo/trunk . --prefix=svn/
```

**Output:**
```
Initialized empty Git repository in /home/batman/Desktop/oss/6 SVN/git-mirror/.git/
r1 = 7a7bd1f767367b280ab12c5565cfaa305151c669 (refs/remotes/svn/git-svn)
        A       README.txt
        A       calculator.py
r2 = a2a466b4126581af7686bce4970efed16445682e (refs/remotes/svn/git-svn)
...
Checked out HEAD:
  file:///home/batman/Desktop/oss/6%20SVN/svn-repo/trunk r7
```

### 8.3 View Git Log (showing SVN revisions)
```bash
git log --oneline
```

**Output:**
```
2d6abdb (HEAD -> master, svn/git-svn) Merged feature-advanced-operations branch into trunk - Team Leader (Alice)
bbbb40f Added divide function and merged with multiply function - Coder2 (Carol)
974cc3a Added multiply function - Coder1 (Bob)
a2a466b Initial project files - calculator.py and README
7a7bd1f Initial repository structure with trunk, branches, and tags
```

### 8.4 Push to GitHub
Once you have a Git repository, you can push to GitHub:
```bash
# Add GitHub remote
git remote add origin https://github.com/username/repository.git

# Push to GitHub
git push -u origin master
```

### 8.5 Sync Changes Back to SVN
```bash
# Pull from SVN
git svn rebase

# Push to SVN
git svn dcommit
```

---

## 9. Git vs SVN Comparison

| Feature | Git | SVN |
|---------|-----|-----|
| **Architecture** | Distributed - Every user has full repository copy | Centralized - Single central repository |
| **Network Dependency** | Can work offline, commit locally | Requires network for most operations |
| **Repository Storage** | `.git` folder in project root | `.svn` folder in each directory |
| **Branching** | Lightweight, fast, pointer-based | Copies entire directory structure |
| **Merging** | Three-way merge, automatic | Two-way merge, more manual |
| **Commit Model** | Two-step: commit locally, then push | Direct commit to central repository |
| **Speed** | Generally faster (local operations) | Slower (network operations) |
| **Learning Curve** | Steeper (more complex concepts) | Gentler (simpler model) |
| **Storage** | Efficient (compression, delta) | Less efficient (full copies) |
| **Authentication** | SSH keys, HTTPS, tokens | Username/password, SSL certificates |

### Command Comparison

| Operation | Git | SVN |
|-----------|-----|-----|
| Get repository | `git clone <url>` | `svn checkout <url>` |
| Check status | `git status` | `svn status` |
| See changes | `git diff` | `svn diff` |
| Stage changes | `git add <file>` | (automatic) |
| Commit | `git commit -m "msg"` | `svn commit -m "msg"` |
| Update | `git pull` | `svn update` |
| Create branch | `git branch <name>` | `svn copy <src> <dst>` |
| Switch branch | `git checkout <branch>` | `svn switch <url>` |
| Merge | `git merge <branch>` | `svn merge <url>` |
| View history | `git log` | `svn log` |
| Undo changes | `git checkout -- <file>` | `svn revert <file>` |

### Key Differences Explained

#### 1. **Distributed vs Centralized**
- **Git**: Each developer has complete repository history. Can commit, branch, and merge offline.
- **SVN**: Single source of truth. Must connect to server for most operations.

#### 2. **Branching Philosophy**
- **Git**: Branches are cheap and encouraged. Branch for every feature.
- **SVN**: Branches are directory copies. Less common, used for major features.

#### 3. **Commit Process**
- **Git**: 
  ```bash
  git add file.txt       # Stage
  git commit -m "msg"    # Commit locally
  git push               # Push to remote
  ```
- **SVN**:
  ```bash
  svn commit -m "msg"    # Commit directly to server
  ```

#### 4. **Revision Numbers**
- **Git**: SHA-1 hashes (e.g., `2d6abdb`)
- **SVN**: Sequential integers (r1, r2, r3, ...)

#### 5. **Merging**
- **Git**: Tracks common ancestor, sophisticated merge algorithms
- **SVN**: Manual tracking, simpler merge (improved in recent versions)

### When to Use Git
- Open source projects
- Projects requiring offline work
- Teams comfortable with complexity
- Need for experimental branching
- Integration with GitHub/GitLab

### When to Use SVN
- Legacy systems already using SVN
- Teams needing simpler workflow
- Binary file management
- Need for fine-grained access control
- Partial checkouts of large repositories

---

## Summary of Demonstration

### What We Demonstrated

1. ✅ **SVN Installation and Setup**
   - Installed Subversion
   - Created repository with standard structure

2. ✅ **Multiple User Roles**
   - Team Leader (Alice) - Project management
   - Coder 1 (Bob) - Feature implementation
   - Coder 2 (Carol) - Feature implementation

3. ✅ **Basic Operations**
   - Checkout (pull) from repository
   - Commit (push) changes
   - Update working copy
   - View status and logs

4. ✅ **Branching (Forking)**
   - Created feature branch
   - Worked on separate branch
   - Maintained isolation from trunk

5. ✅ **Merging**
   - Merged feature branch back to trunk
   - Preserved change history

6. ✅ **Conflict Resolution**
   - Simulated concurrent modifications
   - Detected conflicts
   - Manually resolved conflicts
   - Committed merged result

7. ✅ **Diff Operations**
   - Compared working copy with repository
   - Compared different revisions
   - Viewed change history

8. ✅ **GitHub Integration**
   - Installed git-svn bridge
   - Cloned SVN repository to Git
   - Enabled GitHub connectivity

---

## File Structure After Demonstration

```
6 SVN/
├── README.md                    # This documentation
├── svn-repo/                    # SVN Repository
│   ├── conf/
│   ├── db/
│   ├── format
│   ├── hooks/
│   └── locks/
├── svn-team-leader/             # Team Leader workspace
│   ├── calculator.py
│   └── README.txt
├── svn-coder1/                  # Coder 1 workspace
│   ├── calculator.py
│   └── README.txt
├── svn-coder2/                  # Coder 2 workspace
│   ├── calculator.py
│   └── README.txt
├── svn-feature-branch/          # Feature branch workspace
│   ├── calculator.py
│   └── README.txt
└── git-mirror/                  # Git mirror of SVN repo
    ├── .git/
    ├── calculator.py
    └── README.txt
```

---

## Useful SVN Commands Reference

### Basic Commands
```bash
svn checkout <url>              # Get working copy
svn update                      # Get latest changes
svn commit -m "message"         # Save changes
svn status                      # Check status
svn diff                        # View changes
svn log                         # View history
svn info                        # Repository info
```

### Advanced Commands
```bash
svn add <file>                  # Add new file
svn delete <file>               # Delete file
svn move <src> <dst>            # Move/rename
svn revert <file>               # Undo local changes
svn resolve --accept <option>   # Resolve conflicts
svn merge <url>                 # Merge branch
svn copy <src> <dst>            # Create branch/tag
svn switch <url>                # Switch branch
svn lock <file>                 # Lock file
svn unlock <file>               # Unlock file
```

### Repository Administration
```bash
svnadmin create <path>          # Create repository
svnadmin dump <path>            # Backup repository
svnadmin load <path>            # Restore repository
svnadmin verify <path>          # Check repository
```

---

## Conclusion

This demonstration successfully showed:
- Complete SVN workflow with multiple users
- Team collaboration patterns
- Conflict resolution strategies
- Branch management
- Integration possibilities with Git/GitHub
- Practical comparison between Git and SVN

Both Git and SVN are powerful version control systems. The choice between them depends on:
- Team size and distribution
- Project requirements
- Existing infrastructure
- Team expertise
- Workflow preferences

---

**Prepared by:** Batman  
**Date:** November 10, 2025  
**Course:** Operating System Practical - Experiment 6
