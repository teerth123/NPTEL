# 🚀 QUICK START GUIDE - Mercurial Demo

## ⚡ Get Started in 60 Seconds

### Step 1: Install Mercurial (if not installed)
```bash
sudo apt install mercurial -y
```

### Step 2: Configure Your Identity
```bash
hg config --global ui.username "Teerth Kulkarni <teerth@example.com>"
```

### Step 3: Run the Automated Demo
```bash
cd ~/Desktop/oss/2\ HG/
chmod +x demo-script.sh
./demo-script.sh
```

### Step 4: Explore the Results
```bash
cd ~/Desktop/oss/2/hg_demo/admin
hg log --graph
cat app.py
```

---

## 📁 Files in This Project

1. **`readme.md`** - Complete experiment documentation with all steps
2. **`HOW-TO-DEMONSTRATE.md`** - Guide on how to present this experiment
3. **`COMPARISON-TABLE.md`** - Detailed Mercurial vs SVN comparison for answer sheet
4. **`demo-script.sh`** - Automated bash script to run entire demo
5. **`QUICK-START.md`** - This file (quick reference)

---

## 🎯 What Gets Demonstrated

✅ **Team Leader** creates central repository  
✅ **Coder1** makes initial commit  
✅ **Coder2** adds features  
✅ **Branching**: Two feature branches created  
✅ **Merging**: Team leader merges both branches  
✅ **Code Diff**: Shows differences between versions  
✅ **History**: Visual graph of commits and merges  

---

## 📋 For Your Answer Sheet

### Short Answer Format

**Q: Demonstrate Mercurial with multiple users**

**Answer structure:**
1. Setup: Install hg, configure user
2. Team Leader: Create central repo
3. Coder1: Clone → Edit → Commit → Push
4. Coder2: Clone → Edit → Commit → Push
5. Branching: Each coder creates feature branch
6. Merging: Team leader merges all changes
7. Analysis: Use hg log, hg diff to show history
8. Comparison: Mercurial vs SVN table

### Comparison Table (copy from COMPARISON-TABLE.md)

| Feature | Mercurial | SVN |
|---------|-----------|-----|
| Architecture | Distributed | Centralized |
| Offline Work | Full Support | Limited |
| Branching | Fast | Slow |
| Merging | Automatic | Manual |

---

## 🎤 Presentation Tips

1. **Start with motivation**: "Why do we need version control?"
2. **Show the concept**: "Multiple users, one project, offline work"
3. **Run the demo**: Execute commands or run script
4. **Highlight key moments**:
   - "See how coder1 and coder2 work independently?"
   - "Notice the branches here?"
   - "This is the merged result with both features!"
5. **End with comparison**: "This is why Mercurial is better than SVN for modern teams"

---

## ⚡ Quick Commands Reference

```bash
# Check Mercurial version
hg version

# View workspace structure after demo
tree ~/Desktop/oss/2/hg_demo

# See all branches
cd ~/Desktop/oss/2/hg_demo/admin
hg branches

# Visual history
hg log --graph

# View final code
cat app.py

# Compare two branches
hg diff -r feature-logout -r feature-login-enhanced
```

---

## 🐛 Common Issues

**Issue:** Permission denied on script  
**Fix:** `chmod +x demo-script.sh`

**Issue:** hg command not found  
**Fix:** `sudo apt install mercurial -y`

**Issue:** No username configured  
**Fix:** `hg config --global ui.username "Name <email>"`

---

## ⏱️ Time Breakdown

- **Automated demo**: 2 minutes
- **Manual step-by-step**: 10 minutes
- **With explanation**: 15-20 minutes

---

## ✅ Pre-Submission Checklist

- [ ] Ran demo successfully
- [ ] All 4 functions appear in final app.py
- [ ] Can explain each step
- [ ] Comparison table completed
- [ ] Screenshots captured (if needed)
- [ ] Answer sheet filled

---

## 🎯 Success Criteria

Your demo is successful if:

1. ✅ Central repo is created
2. ✅ Two coders make separate commits
3. ✅ Two feature branches are created
4. ✅ Branches are merged successfully
5. ✅ `hg log --graph` shows branching structure
6. ✅ Final `app.py` has all functions:
   - `print('Hi, I am Teerth')`
   - `def login(): pass`
   - `def logout(): pass`
   - `def validate_user(): pass`

---

## 📞 Need Help?

1. Read **HOW-TO-DEMONSTRATE.md** for detailed guidance
2. Read **COMPARISON-TABLE.md** for answer sheet content
3. Check **readme.md** for command-by-command explanation
4. Run `./demo-script.sh` to see working example

---

**Good luck with your experiment! 🚀**
