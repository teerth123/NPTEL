# 🧩 Experiment 4: Version Control System using Mercurial (hg)

### 👤 Author: Teerth Kulkarni  
**College:** Walchand College of Engineering, Sangli  
**Subject:** Open Source Software Lab  
**Experiment:** Demonstrate Version Control using Mercurial (Offline Multi-user)

---

## 🎯 Objective

Demonstrate the use of **Mercurial (hg)** as a Version Control System on a local machine with multiple users:
- Simulate **Team Leader** and **Coder** roles
- Show **code merge, branching (fork), and diff operations**
- Compare Mercurial with **SVN**

---

## ⚙️ Prerequisites & Setup

### Install Mercurial
```bash
sudo apt install mercurial -y
```

### Configure User Identity
```bash
hg config --global ui.username "Teerth Kulkarni <teerth.kulkarni@walchandsangli.ac.in>"
```

### Create Working Directory
```bash
mkdir -p ~/Desktop/oss/2/hg_demo
cd ~/Desktop/oss/2/hg_demo
```

---

## 🧑‍💼 Step 1: Team Leader Creates Central Repository

The Team Leader initializes a central repository that will act as the shared hub.

```bash
mkdir hub
cd hub
hg init project-repo
cd ..
```

**Explanation:** This creates an empty Mercurial repository that simulates a central server.

---

## 👩‍💻 Step 2: Coder1 - Initial Commit

Coder1 clones the repository, adds initial code, and pushes it.

```bash
# Clone the central repository
hg clone hub/project-repo coder1
cd coder1

# Create initial Python file
echo "print('Hi, I am Teerth')" > app.py

# Add and commit the file
hg add app.py
hg commit -m "Coder1: Initial commit with app.py"

# Push changes to central repository
hg push

cd ..
```

**Explanation:** Coder1 creates the first version of the project.

---

## 👨‍💻 Step 3: Coder2 - Adding Features

Coder2 clones the repository independently and adds a login function.

```bash
# Clone from central repository
hg clone hub/project-repo coder2
cd coder2

# Pull latest changes
hg pull
hg update

# Add login function
echo "def login(): pass" >> app.py

# Commit and push
hg add app.py
hg commit -m "Coder2: Added login function"
hg push

cd ..
```

**Explanation:** Coder2 works independently and contributes new functionality.

---

## 🧑‍💼 Step 4: Team Leader Reviews Changes

The Team Leader pulls all changes to review the current state.

```bash
cd hub/project-repo

# Pull all changes
hg pull

# Update working directory
hg update

# View the current code
cat app.py

cd ../..
```

**Explanation:** Team Leader can see all committed changes from both coders.

---

## 🌿 Step 5: Coder1 Creates Feature Branch

Coder1 creates a branch for logout functionality.

```bash
cd coder1

# Pull latest changes first
hg pull
hg update

# Create and switch to new branch
hg branch feature-logout

# Add logout functionality
echo "def logout(): pass" >> app.py

# Commit to branch
hg commit -m "Coder1: Added logout function in feature-logout branch"

# Push the branch
hg push --new-branch

cd ..
```

**Explanation:** Branching allows parallel development without affecting the main code.

---

## 🌿 Step 6: Coder2 Creates Another Feature Branch

Coder2 creates a separate branch for enhanced login.
    
```bash
cd coder2

# Pull and update
hg pull
hg update

# Create new branch
hg branch feature-login-enhanced

# Enhance login function
echo "def validate_user(): pass" >> app.py

# Commit to branch
hg commit -m "Coder2: Enhanced login with validation in feature-login-enhanced branch"

# Push the branch
hg push --new-branch

cd ..
```

**Explanation:** Multiple developers can work on different features simultaneously.

---

## 🔀 Step 7: Team Leader Merges Branches

The Team Leader creates an admin workspace to merge all features.

```bash
# Clone fresh copy for admin
hg clone hub/project-repo admin
cd admin

# Pull all branches
hg pull

# View all available branches
echo "Available branches:"
hg branches

# Update to first feature branch
hg update feature-logout

# Merge with second feature branch
hg merge feature-login-enhanced
```

**If merge conflict occurs:**
```bash
# Edit app.py manually to resolve conflicts
# Keep all functions

# Mark conflict as resolved
hg resolve --mark app.py

# Commit the merge
hg commit -m "Team Leader: Merged feature-logout and feature-login-enhanced"
```

**If no conflict:**
```bash
hg commit -m "Team Leader: Merged feature-logout and feature-login-enhanced"
```

```bash
# Push merged changes
hg push

cd ..
```

**Explanation:** Team Leader integrates work from multiple developers.

---

## 🔍 Step 8: Demonstrate Code Differences

Show how to compare different versions and branches.

```bash
cd admin

# Show difference between branches
echo "=== Diff between branches ==="
hg diff -r feature-logout -r feature-login-enhanced

# Show commit history with graph
echo "=== Commit history graph ==="
hg log --graph --template "{node|short} - {branch} - {desc|firstline}\n"

# Show all commits
echo "=== Detailed commit log ==="
hg log

# Show current file content
echo "=== Final merged code ==="
cat app.py

cd ..
```

**Explanation:** These commands help track changes and understand project history.

---

## ✅ Step 9: Verify Final State

Check that all changes are properly merged.

```bash
cd admin
cat app.py
```

**Expected output:**
```python
print('Hi, I am Teerth')
def login(): pass
def logout(): pass
def validate_user(): pass
```

---

## 🆚 Step 10: Comparison - Mercurial vs SVN

| Feature | **Mercurial (hg)** | **SVN (Subversion)** |
|---------|-------------------|---------------------|
| **Architecture** | Distributed | Centralized |
| **Repository** | Each user has complete copy | Single central repository |
| **Offline Work** | Full support - commit locally | Limited - requires server connection |
| **Branching** | Fast, lightweight, branch = label | Slower, copies directory structure |
| **Merging** | Automatic tracking, easier merges | Manual tracking, conflict-prone |
| **Performance** | Fast (local operations) | Slower (network dependent) |
| **Learning Curve** | Moderate | Easier for beginners |
| **Backup** | Automatic (every clone is backup) | Depends on central server |
| **Commit Before Push** | Yes - separate operations | No - commit = push |
| **History Rewriting** | Possible (with extensions) | Not supported |
| **Popular Platforms** | Bitbucket | Apache Subversion servers |

### **Key Advantages of Mercurial over SVN:**

1. **Offline Capability**: Work without network connection
2. **Better Branching**: Create and merge branches effortlessly
3. **Distributed Backup**: Every clone is a full backup
4. **Faster Operations**: Most operations are local
5. **Flexible Workflow**: Push/pull model vs commit-only

### **When to Use SVN:**
- Simple projects with linear development
- Team needs centralized control
- Legacy systems already using SVN

---

## 🧠 Key Mercurial Commands Reference

```bash
# Initialize repository
hg init

# Clone repository
hg clone <source> <destination>

# Check status
hg status

# Add files
hg add <file>

# Commit changes
hg commit -m "message"

# Push to remote
hg push

# Pull from remote
hg pull

# Update working directory
hg update

# Create branch
hg branch <branch-name>

# List branches
hg branches

# Merge branches
hg merge <branch-name>

# View differences
hg diff

# View history
hg log
hg log --graph

# Resolve conflicts
hg resolve --mark <file>
```

---

## 🎓 Learning Outcomes

After completing this experiment, you will understand:

✅ How distributed version control systems work  
✅ Multi-user collaboration in offline mode  
✅ Branching and merging strategies  
✅ Conflict resolution techniques  
✅ Difference between distributed (Mercurial) and centralized (SVN) VCS  
✅ Practical team workflow simulation  

---

## 🏁 Conclusion

Mercurial provides a **robust, distributed version control system** that enables:
- **Offline collaboration** between multiple developers
- **Efficient branching and merging** for parallel feature development
- **Complete project history** in every clone
- **Better performance** compared to centralized systems like SVN

This experiment successfully demonstrated how Mercurial facilitates modern development workflows with multiple users, even in offline scenarios. The distributed nature of Mercurial makes it superior to SVN for most modern software development needs.

---

## 📚 Additional Resources

- Official Mercurial Documentation: https://www.mercurial-scm.org/
- Mercurial Tutorial: https://www.mercurial-scm.org/wiki/Tutorial
- Mercurial vs Git: https://www.mercurial-scm.org/wiki/GitConcepts
- TortoiseHg (GUI for Mercurial): https://tortoisehg.bitbucket.io/

---

**Date of Submission:** November 10, 2025  
**Submitted By:** Teerth Kulkarni  
**Lab Instructor:** [Your Instructor Name]
