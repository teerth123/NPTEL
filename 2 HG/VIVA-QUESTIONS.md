# 🎤 VIVA QUESTIONS & ANSWERS

## Common Questions for Mercurial VCS Experiment

---

## 📚 Basic Concepts

### Q1: What is Mercurial?
**A:** Mercurial (hg) is a distributed version control system that allows multiple developers to collaborate on code. Each user has a complete copy of the repository with full history, enabling offline work and parallel development.

### Q2: What does "hg" stand for?
**A:** "hg" is the chemical symbol for Mercury. Mercurial is named after the element mercury, and the command-line tool uses "hg" as its abbreviation.

### Q3: What is version control?
**A:** Version control is a system that records changes to files over time, allowing you to recall specific versions later. It helps track who made what changes, when, and why.

### Q4: What is the difference between centralized and distributed version control?
**A:**
- **Centralized (SVN):** One central repository, clients have working copies only
- **Distributed (Mercurial):** Every user has a complete repository with full history

---

## 🔧 Technical Questions

### Q5: How do you initialize a Mercurial repository?
**A:**
```bash
hg init
```
This creates a new repository in the current directory.

### Q6: What is the difference between `hg commit` and `hg push`?
**A:**
- **`hg commit`**: Saves changes to your LOCAL repository (works offline)
- **`hg push`**: Uploads your local commits to a remote repository (needs network)

### Q7: How do you create a branch in Mercurial?
**A:**
```bash
hg branch branch-name
```
Then commit your changes to that branch.

### Q8: What command shows the commit history?
**A:**
```bash
hg log              # Detailed history
hg log --graph      # Visual graph with branches
```

### Q9: How do you clone a repository?
**A:**
```bash
hg clone <source> <destination>
```
Example: `hg clone hub/project-repo coder1`

### Q10: What is the purpose of `hg update`?
**A:** `hg update` updates your working directory to match a specific revision or branch. It's used after `hg pull` to apply remote changes locally.

---

## 🌿 Branching & Merging

### Q11: Why do we use branches?
**A:** Branches allow multiple developers to work on different features simultaneously without interfering with each other's work. Each feature can be developed, tested, and merged independently.

### Q12: How do you merge two branches in Mercurial?
**A:**
```bash
hg update branch1        # Switch to target branch
hg merge branch2         # Merge another branch into current
hg commit -m "Merged"    # Commit the merge
```

### Q13: What is a merge conflict?
**A:** A merge conflict occurs when two branches modify the same part of a file differently, and Mercurial cannot automatically determine which change to keep. The developer must manually resolve the conflict.

### Q14: How do you resolve a merge conflict?
**A:**
1. Edit the conflicted file manually
2. Keep the desired changes
3. Mark conflict as resolved: `hg resolve --mark filename`
4. Commit the merge: `hg commit -m "Resolved conflict"`

### Q15: What's the difference between branching in Mercurial and SVN?
**A:**
- **Mercurial:** Fast, lightweight, branches are labels/tags
- **SVN:** Slow, heavyweight, branches are directory copies

---

## 👥 Multi-User Workflow

### Q16: How did you simulate multiple users in this experiment?
**A:** We created separate directories (coder1, coder2, admin) that each clone the central repository. By switching between directories, we simulate different users working independently.

### Q17: Can multiple users work on the same file simultaneously?
**A:** Yes! Each user can work on their local copy offline. When they push their changes, Mercurial will either merge automatically or alert about conflicts that need manual resolution.

### Q18: What is the role of the "hub" repository in your demo?
**A:** The hub repository acts as a central coordination point (like a server) that all users push to and pull from. It's not strictly necessary in Mercurial (you can sync peer-to-peer), but it simplifies collaboration.

### Q19: Can Mercurial work without a central repository?
**A:** Yes! Because Mercurial is distributed, users can push and pull directly from each other's repositories without needing a central hub.

### Q20: What happens if two users modify the same line of code?
**A:** When merging, Mercurial will detect a conflict and require manual resolution. The user must decide which change to keep or combine both.

---

## 📊 Comparison Questions

### Q21: Compare Mercurial and SVN
**A:**

| Feature | Mercurial | SVN |
|---------|-----------|-----|
| Type | Distributed | Centralized |
| Offline work | Full support | Limited |
| Branching | Fast & easy | Slow & complex |
| Each user has | Complete repo | Working copy only |
| Backup | Every clone | Central server only |

### Q22: What are the advantages of Mercurial over SVN?
**A:**
1. **Offline capability** - commit, branch, view history without network
2. **Better branching** - fast and lightweight
3. **Automatic backups** - every clone is a full backup
4. **Distributed collaboration** - no single point of failure
5. **Faster operations** - most commands are local

### Q23: When would you prefer SVN over Mercurial?
**A:**
- Simple projects with linear development
- Need centralized administrative control
- Legacy systems already using SVN
- Team requires simpler learning curve

### Q24: Is Mercurial similar to Git?
**A:** Yes! Both are distributed version control systems with similar concepts (commit, push, pull, branch, merge). The main differences are in command syntax and some internal implementation details. Git is more popular, but Mercurial is considered easier to learn.

### Q25: What other distributed VCS exist besides Mercurial?
**A:**
- **Git** (most popular)
- **Bazaar**
- **Fossil**
- **Darcs**

---

## 🔍 Command-Specific Questions

### Q26: What does `hg status` show?
**A:** Shows the state of files in the working directory - which files are modified, added, removed, or untracked.

### Q27: What is the purpose of `hg add`?
**A:** Marks new files to be tracked by version control. Without `hg add`, new files won't be included in commits.

### Q28: Explain `hg diff`
**A:** Shows the differences between:
- Working directory and last commit (no arguments)
- Two specific revisions (`hg diff -r rev1 -r rev2`)
- Two branches (`hg diff -r branch1 -r branch2`)

### Q29: What does `hg pull` do?
**A:** Downloads changesets from a remote repository to your local repository. It does NOT update your working directory (use `hg update` for that).

### Q30: What is `hg branches`?
**A:** Lists all branches in the repository with their latest changeset.

---

## 🎯 Experiment-Specific Questions

### Q31: Explain your experiment workflow
**A:**
1. Team Leader creates central repo
2. Coder1 clones, adds initial code, pushes
3. Coder2 clones, adds features, pushes
4. Both coders create feature branches
5. Team Leader merges all branches
6. Final code has contributions from all users

### Q32: What files did you create in your demo?
**A:** We created `app.py` with:
- Print statement (Coder1)
- `login()` function (Coder2)
- `logout()` function (Coder1 in feature branch)
- `validate_user()` function (Coder2 in feature branch)

### Q33: How did you demonstrate code diff?
**A:** Using `hg diff -r branch1 -r branch2` to show differences between feature branches, and `hg log --graph` to visualize the branching structure.

### Q34: What does offline capability mean in your experiment?
**A:** Users can perform `hg commit`, `hg branch`, `hg merge`, `hg log` without any network connection. Only `hg push`, `hg pull`, and `hg clone` require network access.

### Q35: How many repositories exist after your demo?
**A:** 4 complete repositories:
- hub/project-repo (central)
- coder1 (Coder 1's local)
- coder2 (Coder 2's local)
- admin (Team Leader's local)

---

## 💡 Conceptual Questions

### Q36: What is a changeset in Mercurial?
**A:** A changeset is a snapshot of all files at a specific point in time, along with metadata (author, date, commit message). Each commit creates a new changeset.

### Q37: What is HEAD in version control?
**A:** HEAD (or tip in Mercurial) refers to the most recent commit in the current branch. It's a pointer to where you currently are in the repository history.

### Q38: Can you undo a commit in Mercurial?
**A:** Yes, using:
- `hg rollback` (undo last transaction - immediately after commit)
- `hg backout` (create a new commit that reverses changes)
- Extensions like `hg strip` (remove commits from history)

### Q39: What is the .hg directory?
**A:** The `.hg` directory contains all repository metadata, including:
- Complete version history
- Branches information
- Configuration
- Changesets

This is what makes each clone a "complete" repository.

### Q40: What is atomic commit?
**A:** An atomic commit means all changes in a commit are applied together as one unit. Either all changes succeed or none do - there's no partial commit state.

---

## 🏢 Practical/Scenario Questions

### Q41: Your company has 10 developers. How would you set up version control?
**A:**
1. Set up a central Mercurial repository on a server (like Bitbucket)
2. Each developer clones the repository
3. Use feature branches for new work
4. Designate a team lead to review and merge branches
5. Establish commit message conventions
6. Set up automated testing on commits

### Q42: How would you recover if the central server crashes?
**A:** In Mercurial (distributed VCS), every developer has a complete copy. Simply:
1. Set up a new central server
2. Push from any developer's local repository
3. All history is preserved

In SVN (centralized), you'd need to restore from backups.

### Q43: How do you handle large binary files in version control?
**A:** Binary files (images, videos, compiled executables) can bloat repositories. Solutions:
- Use Mercurial Large Files extension
- Store binaries in separate asset management systems
- Keep only necessary binaries in VCS
- Use Git LFS or similar for large files

### Q44: What is a good commit message?
**A:** A good commit message should:
- Be descriptive and concise
- Explain WHY, not just WHAT
- Use present tense ("Add feature" not "Added feature")
- Reference issue numbers if applicable

Example: "Fix login bug that caused timeout on slow networks (Issue #123)"

### Q45: How often should you commit?
**A:** Commit frequently with logical units of work:
- After completing a feature
- After fixing a bug
- Before switching tasks
- At the end of the day

Rule of thumb: Commits should be small, focused, and functional.

---

## 🚀 Advanced Questions

### Q46: What is rebasing?
**A:** Rebasing is rewriting commit history to make it linear. It moves commits from one base to another. Mercurial has a rebase extension for this (similar to Git rebase).

### Q47: What are tags in Mercurial?
**A:** Tags are human-readable names for specific changesets, often used for releases (e.g., "v1.0", "v2.3.1"). Created with `hg tag tagname`.

### Q48: What is the mercurial.ini or .hgrc file?
**A:** Configuration file for Mercurial settings like:
- Username
- Editor preferences
- Extensions
- Default push/pull URLs

### Q49: What are Mercurial extensions?
**A:** Extensions add functionality to Mercurial, such as:
- **rebase**: Rewrite history
- **shelve**: Temporarily save changes
- **largefiles**: Handle large binary files
- **histedit**: Edit commit history

### Q50: How do you compare Mercurial performance with SVN?
**A:** Mercurial is generally faster because:
- Most operations are local (no network latency)
- Efficient storage of history
- Faster branching (metadata only vs. directory copy)
- Optimized diff algorithms

Benchmark: Creating 100 branches might take seconds in Mercurial vs. minutes in SVN.

---

## ✅ Quick Answer Tips

1. **Be confident**: Speak clearly about what you demonstrated
2. **Use examples**: Reference your actual demo files (app.py, branches)
3. **Draw diagrams**: Visual explanations help (especially for branching/merging)
4. **Relate to real-world**: Mention how companies use VCS
5. **Know the commands**: Be ready to write common commands

---

## 🎯 Most Important Questions to Prepare

**Top 10 Must-Know:**
1. What is Mercurial?
2. Difference between Mercurial and SVN
3. How to create a branch
4. How to merge branches
5. What is distributed vs centralized VCS
6. Explain your experiment workflow
7. What is offline capability
8. How to resolve merge conflicts
9. Difference between commit and push
10. Advantages of Mercurial over SVN

---

**Practice these answers and you'll ace your viva! Good luck! 🎓**
