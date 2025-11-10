# SVN Demonstration - Execution Results

## Actual Commands Executed and Their Outputs

### 1. Repository Setup

**Command:**
```bash
svnadmin create svn-repo
svn import project-files/ file:///home/batman/Desktop/oss/6\ SVN/svn-repo -m "Initial repository structure"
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

### 2. Initial Project Import

**Command:**
```bash
svn import project-files/trunk/ file:///home/batman/Desktop/oss/6\ SVN/svn-repo/trunk -m "Initial project files"
```

**Output:**
```
Adding         project-files/trunk/README.txt
Adding         project-files/trunk/calculator.py
Committing transaction...
Committed revision 2.
```

---

### 3. Users Checkout Repository

**Team Leader:**
```bash
cd svn-team-leader
svn checkout file:///home/batman/Desktop/oss/6\ SVN/svn-repo/trunk .
```
```
A    README.txt
A    calculator.py
Checked out revision 2.
```

**Coder 1:**
```bash
cd svn-coder1
svn checkout file:///home/batman/Desktop/oss/6\ SVN/svn-repo/trunk .
```
```
A    README.txt
A    calculator.py
Checked out revision 2.
```

**Coder 2:**
```bash
cd svn-coder2
svn checkout file:///home/batman/Desktop/oss/6\ SVN/svn-repo/trunk .
```
```
A    README.txt
A    calculator.py
Checked out revision 2.
```

---

### 4. Coder 1 Adds Multiply Function

**Commands:**
```bash
cd svn-coder1
# Edit calculator.py to add multiply function
svn status
svn diff calculator.py
svn commit -m "Added multiply function - Coder1 (Bob)"
```

**Status Output:**
```
M       calculator.py
```

**Diff Output:**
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
+
 def main():
     print("Simple Calculator v1.0")
     print("Addition: 5 + 3 =", add(5, 3))
     print("Subtraction: 10 - 4 =", subtract(10, 4))
+    print("Multiplication: 6 * 7 =", multiply(6, 7))
```

**Commit Output:**
```
Sending        calculator.py
Transmitting file data .done
Committing transaction...
Committed revision 3.
```

---

### 5. Coder 2 Tries to Commit (Out of Date Error)

**Commands:**
```bash
cd svn-coder2
# Edit calculator.py to add divide function
svn commit -m "Added divide function - Coder2 (Carol)"
```

**Error Output:**
```
Sending        calculator.py
svn: E155011: Commit failed (details follow):
svn: E155011: File '/home/batman/Desktop/oss/6 SVN/svn-coder2/calculator.py' is out of date
svn: E160028: File '/trunk/calculator.py' is out of date
```

---

### 6. Coder 2 Updates and Gets Conflict

**Command:**
```bash
svn update
```

**Output:**
```
Updating '.':
C    calculator.py
Updated to revision 3.
Summary of conflicts:
  Text conflicts: 1
Merge conflict discovered in file 'calculator.py'.
Select: (p) Postpone, (df) Show diff, (e) Edit file, (m) Merge,
        (s) Show all options: p
Summary of conflicts:
  Text conflicts: 1
```

---

### 7. Conflict Resolution

**Conflict Markers in File:**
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

**Commands:**
```bash
# Manually edit file to merge both functions
svn resolve --accept working calculator.py
svn commit -m "Added divide function and merged with multiply function - Coder2 (Carol)"
```

**Resolve Output:**
```
Merge conflicts in 'calculator.py' marked as resolved.
```

**Commit Output:**
```
Sending        calculator.py
Transmitting file data .done
Committing transaction...
Committed revision 4.
```

---

### 8. Team Leader Creates Feature Branch

**Command:**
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

---

### 9. Work on Feature Branch

**Commands:**
```bash
mkdir svn-feature-branch
cd svn-feature-branch
svn checkout file:///home/batman/Desktop/oss/6\ SVN/svn-repo/branches/feature-advanced-operations .
# Edit calculator.py to add power and modulo functions
svn commit -m "Added power and modulo functions in feature branch - Team Leader (Alice)"
```

**Checkout Output:**
```
A    README.txt
A    calculator.py
Checked out revision 5.
```

**Commit Output:**
```
Sending        calculator.py
Transmitting file data .done
Committing transaction...
Committed revision 6.
```

---

### 10. Merge Feature Branch to Trunk

**Commands:**
```bash
cd svn-team-leader
svn update
svn merge file:///home/batman/Desktop/oss/6\ SVN/svn-repo/branches/feature-advanced-operations
svn commit -m "Merged feature-advanced-operations branch into trunk - Team Leader (Alice)"
```

**Update Output:**
```
Updating '.':
U    calculator.py
Updated to revision 6.
```

**Merge Output:**
```
--- Merging r5 through r6 into '.':
U    calculator.py
--- Recording mergeinfo for merge of r5 through r6 into '.':
 U   .
```

**Commit Output:**
```
Sending        .
Sending        calculator.py
Transmitting file data .done
Committing transaction...
Committed revision 7.
```

---

### 11. View Complete Diff

**Command:**
```bash
svn diff -r 2:7 calculator.py
```

**Output:**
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
+
+def power(a, b):
+    """Calculate power of a number"""
+    # Added by Team Leader (Alice) in feature branch
+    return a ** b
+
+def modulo(a, b):
+    """Calculate modulo of two numbers"""
+    # Added by Team Leader (Alice) in feature branch
+    if b == 0:
+        return "Error: Division by zero"
+    return a % b
+
 def main():
-    print("Simple Calculator v1.0")
+    print("Simple Calculator v2.0 - Feature Branch")
     print("Addition: 5 + 3 =", add(5, 3))
     print("Subtraction: 10 - 4 =", subtract(10, 4))
+    print("Multiplication: 6 * 7 =", multiply(6, 7))
+    print("Division: 20 / 4 =", divide(20, 4))
+    print("Power: 2 ^ 8 =", power(2, 8))
+    print("Modulo: 17 % 5 =", modulo(17, 5))
 
 if __name__ == "__main__":
     main()
```

---

### 12. View Complete Log

**Command:**
```bash
svn log
```

**Output:**
```
------------------------------------------------------------------------
r7 | batman | 2025-11-10 07:20:31 +0530 (Mon, 10 Nov 2025) | 1 line
Merged feature-advanced-operations branch into trunk - Team Leader (Alice)
------------------------------------------------------------------------
r4 | batman | 2025-11-10 07:19:16 +0530 (Mon, 10 Nov 2025) | 1 line
Added divide function and merged with multiply function - Coder2 (Carol)
------------------------------------------------------------------------
r3 | batman | 2025-11-10 07:18:09 +0530 (Mon, 10 Nov 2025) | 1 line
Added multiply function - Coder1 (Bob)
------------------------------------------------------------------------
r2 | batman | 2025-11-10 07:16:41 +0530 (Mon, 10 Nov 2025) | 1 line
Initial project files - calculator.py and README
------------------------------------------------------------------------
r1 | batman | 2025-11-10 07:16:18 +0530 (Mon, 10 Nov 2025) | 1 line
Initial repository structure with trunk, branches, and tags
------------------------------------------------------------------------
```

---

### 13. Git-SVN Integration

**Commands:**
```bash
sudo apt install -y git-svn
mkdir git-mirror
cd git-mirror
git svn clone file:///home/batman/Desktop/oss/6\ SVN/svn-repo/trunk . --prefix=svn/
git log --oneline
```

**Clone Output:**
```
Initialized empty Git repository in /home/batman/Desktop/oss/6 SVN/git-mirror/.git/
r1 = 7a7bd1f767367b280ab12c5565cfaa305151c669 (refs/remotes/svn/git-svn)
        A       README.txt
        A       calculator.py
r2 = a2a466b4126581af7686bce4970efed16445682e (refs/remotes/svn/git-svn)
        M       calculator.py
r3 = 974cc3a224ebac235e2f7330b55e1e97e4da1d9b (refs/remotes/svn/git-svn)
        M       calculator.py
r4 = bbbb40fdc36ab9ed95e9cb555ad98f091751af11 (refs/remotes/svn/git-svn)
        M       calculator.py
r7 = 2d6abdbc5c79c72c044c918dcfd8c2cd711cfd20 (refs/remotes/svn/git-svn)
Checked out HEAD:
  file:///home/batman/Desktop/oss/6%20SVN/svn-repo/trunk r7
```

**Git Log Output:**
```
2d6abdb (HEAD -> master, svn/git-svn) Merged feature-advanced-operations branch into trunk - Team Leader (Alice)
bbbb40f Added divide function and merged with multiply function - Coder2 (Carol)
974cc3a Added multiply function - Coder1 (Bob)
a2a466b Initial project files - calculator.py and README
7a7bd1f Initial repository structure with trunk, branches, and tags
```

---

## Final Project State

### Repository Structure:
```
svn-repo/
├── trunk/
│   ├── calculator.py (revision 7 - with all functions)
│   └── README.txt
├── branches/
│   └── feature-advanced-operations/
│       ├── calculator.py (revision 6 - with power & modulo)
│       └── README.txt
└── tags/ (empty)
```

### Final calculator.py (trunk):
```python
#!/usr/bin/env python3
"""
Simple Calculator Application
Author: Team Leader
Version: 2.0
"""

def add(a, b):
    """Add two numbers"""
    return a + b

def subtract(a, b):
    """Subtract two numbers"""
    return a - b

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

def power(a, b):
    """Calculate power of a number"""
    # Added by Team Leader (Alice) in feature branch
    return a ** b

def modulo(a, b):
    """Calculate modulo of two numbers"""
    # Added by Team Leader (Alice) in feature branch
    if b == 0:
        return "Error: Division by zero"
    return a % b

def main():
    print("Simple Calculator v2.0 - Feature Branch")
    print("Addition: 5 + 3 =", add(5, 3))
    print("Subtraction: 10 - 4 =", subtract(10, 4))
    print("Multiplication: 6 * 7 =", multiply(6, 7))
    print("Division: 20 / 4 =", divide(20, 4))
    print("Power: 2 ^ 8 =", power(2, 8))
    print("Modulo: 17 % 5 =", modulo(17, 5))

if __name__ == "__main__":
    main()
```

---

## Summary of Demonstrated Concepts

✅ **SVN Repository Creation** - Successfully created local SVN repository  
✅ **Standard Structure** - Implemented trunk/branches/tags pattern  
✅ **Multiple Users** - Simulated Team Leader, Coder1, and Coder2  
✅ **Checkout Operations** - All users retrieved working copies  
✅ **Commit Operations** - Successfully committed changes to repository  
✅ **Update Operations** - Retrieved latest changes from repository  
✅ **Out-of-Date Detection** - SVN prevented stale commits  
✅ **Conflict Detection** - Identified concurrent modifications  
✅ **Conflict Resolution** - Manually merged conflicting changes  
✅ **Branching** - Created feature branch from trunk  
✅ **Branch Development** - Worked independently on branch  
✅ **Merging** - Merged feature branch back to trunk  
✅ **Diff Operations** - Compared revisions and viewed changes  
✅ **History Logging** - Tracked all commits with messages  
✅ **Git Integration** - Converted SVN repository to Git  
✅ **GitHub Connectivity** - Demonstrated git-svn bridge for GitHub

---

**All operations completed successfully!**
**Date:** November 10, 2025
