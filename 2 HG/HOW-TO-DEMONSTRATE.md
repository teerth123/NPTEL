# 📖 HOW TO DEMONSTRATE THIS EXPERIMENT

## 🎯 What You're Demonstrating

You're showing how **Mercurial (hg)** works as an **offline, distributed version control system** with multiple users on a single machine.

---

## 🎭 The Simulation Concept

**Key Idea:** Even though you're one person, you'll create **separate folders** that represent different users:
- `hub/project-repo` → Central repository (like a server)
- `coder1/` → First developer's workspace
- `coder2/` → Second developer's workspace
- `admin/` → Team leader's workspace

Each time you `cd` into a different folder, you're **simulating a different user**.

---

## 🚀 Two Ways to Demonstrate

### **Option 1: Automated Demo (Fast - 2 minutes)**

1. **Make the script executable:**
   ```bash
   cd ~/Desktop/oss/2\ HG/
   chmod +x demo-script.sh
   ```

2. **Run the complete demo:**
   ```bash
   ./demo-script.sh
   ```

3. **Explain each step** as it executes to your instructor

**Pros:** Fast, no mistakes  
**Cons:** Less interactive, shows you can code but not that you understand every detail

---

### **Option 2: Manual Demo (Slower - 10 minutes)**

Follow the commands in `readme.md` **step by step**. This shows deeper understanding.

**Template for each step:**

1. **Read the step title** out loud
2. **Explain what you're about to do** in your own words
3. **Run the commands** one by one
4. **Show the output** (especially for `cat`, `hg log`, `hg branches`)
5. **Explain what just happened**

Example dialogue:
> "Now I'm going to simulate Coder1 making the initial commit. First, Coder1 clones the central repository..."
> 
> *[runs: `hg clone hub/project-repo coder1`]*
> 
> "As you can see, Coder1 now has a complete copy of the repository. Now they'll add the first Python file..."

---

## 🎬 Demonstration Flow

### **Phase 1: Setup (1 min)**
- Install Mercurial: `sudo apt install mercurial -y`
- Configure identity: `hg config --global ui.username "Your Name <email>"`
- Create workspace

### **Phase 2: Basic Operations (3 min)**
- Team Leader creates central repo
- Coder1 clones → commits → pushes
- Coder2 clones → commits → pushes
- **SHOW:** `cat app.py` in hub to prove changes synced

### **Phase 3: Branching (3 min)**
- Coder1 creates `feature-logout` branch
- Coder2 creates `feature-login-enhanced` branch
- **SHOW:** `hg branches` to list all branches

### **Phase 4: Merging (2 min)**
- Team Leader creates admin workspace
- Merges both feature branches
- **SHOW:** Final `app.py` with all functions

### **Phase 5: Analysis (2 min)**
- Use `hg log --graph` to visualize history
- Use `hg diff` to show differences
- **EXPLAIN:** How this simulates real team workflow

---

## 💡 Key Points to Emphasize

### **1. Offline Capability**
- "Notice I'm not connecting to any server"
- "All operations happen locally"
- "Each user has the complete repository"

### **2. Distributed Nature**
- "Unlike SVN, there's no single point of failure"
- "If hub crashes, coder1 and coder2 still have everything"

### **3. Branching is Lightweight**
- "Creating a branch is instant - just a label"
- "Multiple developers can work in parallel"

### **4. Merging is Smart**
- "Mercurial tracks what's been merged"
- "Automatically resolves simple conflicts"

---

## 🎤 Answer Sheet Comparison (SVN vs Mercurial)

When comparing on your answer sheet, use this structure:

### **Architecture**
- **Mercurial:** Distributed - every clone is a full repo
- **SVN:** Centralized - one server, many clients

### **Offline Work**
- **Mercurial:** Can commit, branch, merge offline
- **SVN:** Requires server connection for most operations

### **Branching**
- **Mercurial:** Fast, cheap, encouraged
- **SVN:** Slow, heavyweight, avoided

### **Merging**
- **Mercurial:** Automatic tracking, easier
- **SVN:** Manual tracking, error-prone

### **Performance**
- **Mercurial:** Fast (local disk I/O)
- **SVN:** Slower (network latency)

### **Use Case**
- **Mercurial:** Modern, distributed teams
- **SVN:** Legacy systems, simple projects

---

## ✅ Success Checklist

Before submitting, verify:

- [ ] All commands executed without errors
- [ ] `app.py` contains all 4 functions in final merge
- [ ] `hg log --graph` shows branching/merging visually
- [ ] You can explain the difference between Mercurial and SVN
- [ ] Screenshots/terminal output saved (if required)
- [ ] Answer sheet has comparison table filled

---

## 🐛 Troubleshooting

### **Problem:** "hg: command not found"
**Solution:** Install Mercurial
```bash
sudo apt install mercurial -y
```

### **Problem:** "abort: no username supplied"
**Solution:** Configure your identity
```bash
hg config --global ui.username "Your Name <email@example.com>"
```

### **Problem:** "abort: push creates new remote branches!"
**Solution:** Use `--new-branch` flag
```bash
hg push --new-branch
```

### **Problem:** Merge conflict
**Solution:** Manually edit file, then:
```bash
hg resolve --mark <filename>
hg commit -m "Merged branches"
```

### **Problem:** Lost track of which directory you're in
**Solution:** Always check with `pwd` and the prompt should show the folder name

---

## 📸 What to Capture for Submission

1. **Terminal output** of key commands:
   - `hg branches`
   - `hg log --graph`
   - Final `cat app.py`

2. **Screenshots** showing:
   - Multi-user workflow
   - Branch visualization
   - Merge completion

3. **Answer sheet** with:
   - Step-by-step explanation
   - SVN vs Mercurial comparison table
   - Conclusion about distributed VCS benefits

---

## 🎓 Pro Tips

1. **Practice once** before the actual demonstration
2. **Keep terminal output clean** - use `clear` between major steps
3. **Explain while you type** - don't just silently execute commands
4. **Show, don't just tell** - use `cat`, `hg log`, `hg branches` often
5. **Prepare for questions** - know why distributed is better than centralized

---

## ⏱️ Time Estimate

- **Automated script:** 2-3 minutes
- **Manual demonstration:** 8-12 minutes
- **With detailed explanation:** 15-20 minutes

**Recommended:** Run automated script first to set up, then navigate folders and explain what happened. This combines speed with understanding.

---

## 🎯 Final Tip

The key to a great demo is **storytelling**:

> "Imagine we have a team of 3 people working on a Python project. The Team Leader sets up a central repository. Coder1 and Coder2 work independently on different features. They can work offline, on a train, without internet. Later, the Team Leader merges their work. This is the power of distributed version control!"

Make it a **narrative**, not just a list of commands. 🚀
