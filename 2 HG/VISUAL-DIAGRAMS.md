# 📊 VISUAL WORKFLOW DIAGRAM

## Mercurial Multi-User Workflow

```
EXPERIMENT SETUP STRUCTURE
===========================

~/Desktop/oss/2/hg_demo/
├── hub/
│   └── project-repo/          ← Central Repository (like server)
│       └── .hg/               ← Mercurial metadata
├── coder1/                    ← Coder 1's Workspace
│   ├── .hg/                   ← Full repo copy
│   └── app.py                 ← Working files
├── coder2/                    ← Coder 2's Workspace
│   ├── .hg/                   ← Full repo copy
│   └── app.py                 ← Working files
└── admin/                     ← Team Leader's Workspace
    ├── .hg/                   ← Full repo copy
    └── app.py                 ← Working files

Key Point: Each workspace has COMPLETE repository history!
```

---

## Timeline of Events

```
STEP 1: Team Leader Setup
========================
Time: T0

[Team Leader]
     |
     | hg init
     ↓
[hub/project-repo]
(Empty central repo)


STEP 2: Coder1 Initial Commit
==============================
Time: T1

[hub/project-repo] ←----- hg clone ----- [Coder1]
                                            |
                                            | Create app.py
                                            | hg add
                                            | hg commit
                                            |
[hub/project-repo] ←----- hg push ------- [Coder1]
                                          (app.py: print('Hi'))


STEP 3: Coder2 Adds Feature
============================
Time: T2

[hub/project-repo] ----- hg clone ----→ [Coder2]
                                            |
                                            | Add login()
                                            | hg commit
                                            |
[hub/project-repo] ←----- hg push ------- [Coder2]
                                          (app.py: print + login)


STEP 4: Parallel Development (Branching)
=========================================
Time: T3

[Coder1]                              [Coder2]
    |                                     |
    | hg branch feature-logout            | hg branch feature-login-enhanced
    |                                     |
    | Add logout()                        | Add validate_user()
    |                                     |
    | hg commit                           | hg commit
    |                                     |
    | hg push --new-branch                | hg push --new-branch
    ↓                                     ↓
              [hub/project-repo]
              (Has 3 branches now:
               - default
               - feature-logout
               - feature-login-enhanced)


STEP 5: Team Leader Merges
===========================
Time: T4

[hub/project-repo] ----- hg clone ----→ [Admin]
                                            |
                                            | hg pull (get all branches)
                                            | hg update feature-logout
                                            | hg merge feature-login-enhanced
                                            | hg commit (merge)
                                            |
[hub/project-repo] ←----- hg push ------- [Admin]
                                          (Merged branch with all features)
```

---

## Branch Visualization

```
MERCURIAL BRANCH GRAPH
======================

    [Start]
       |
       | Coder1: Initial commit
       ↓
    [Commit 1]
       |
       | Coder2: Add login
       ↓
    [Commit 2]
       |
       +----------------+----------------+
       |                |                |
       |                |                |
  [default]    [feature-logout]  [feature-login-enhanced]
       |                |                |
       |        Coder1: logout    Coder2: validate_user
       |                |                |
       |            [Commit 3]       [Commit 4]
       |                |                |
       |                +-------+--------+
       |                        |
       |                   [Merge Point]
       |                        |
       +------------------------+
                  |
           [Final Merged State]
                  |
              (All features
               combined)

View this with: hg log --graph
```

---

## Data Flow Diagram

```
PUSH/PULL OPERATIONS
====================

       ╔══════════════╗
       ║   CENTRAL    ║
       ║  REPOSITORY  ║ ← This is hub/project-repo
       ║   (hub/)     ║
       ╚══════════════╝
          ↑   ↑   ↑
          │   │   │
   push   │   │   │   push       pull (download)
   ───────┘   │   └───────       ← changes
              │
          pull│
              │
    ┌─────────┼─────────┐
    │         │         │
    ↓         ↓         ↓
╔═══════╗ ╔═══════╗ ╔═══════╗
║Coder1 ║ ║Coder2 ║ ║ Admin ║
║ Repo  ║ ║ Repo  ║ ║ Repo  ║
╚═══════╝ ╚═══════╝ ╚═══════╝
    │         │         │
    │ Local   │ Local   │ Local
    │ Work    │ Work    │ Work
    ↓         ↓         ↓
  commit    commit    commit
  (offline) (offline) (offline)

Key: Each user can commit OFFLINE, then push when ready!
```

---

## File Content Evolution

```
EVOLUTION OF app.py
===================

Stage 1: After Coder1
─────────────────────
print('Hi, I am Teerth')


Stage 2: After Coder2 (default branch)
──────────────────────────────────────
print('Hi, I am Teerth')
def login(): pass


Stage 3a: feature-logout branch
────────────────────────────────
print('Hi, I am Teerth')
def login(): pass
def logout(): pass


Stage 3b: feature-login-enhanced branch
────────────────────────────────────────
print('Hi, I am Teerth')
def login(): pass
def validate_user(): pass


Stage 4: After Merge (FINAL)
─────────────────────────────
print('Hi, I am Teerth')
def login(): pass
def logout(): pass
def validate_user(): pass

✅ All features from all branches combined!
```

---

## Comparison Visualization

```
CENTRALIZED (SVN) MODEL
=======================

         ┌─────────────────┐
         │  CENTRAL SERVER │ ← MUST be online
         │   (Has repo)    │    for most operations
         └─────────────────┘
           ↑   ↑   ↑   ↑
           │   │   │   │
   All     │   │   │   │      All operations
   commits │   │   │   │      require network
   go here │   │   │   │
           │   │   │   │
         ┌─┴─┐┌─┴─┐┌─┴─┐┌─┴─┐
         │Dev││Dev││Dev││Dev│
         │ 1 ││ 2 ││ 3 ││ 4 │
         └───┘└───┘└───┘└───┘
      (Working  (Working
       copies    copies
       only)     only)

Problems:
✗ Server down = no VCS
✗ No offline commits
✗ Single point of failure


DISTRIBUTED (MERCURIAL) MODEL
==============================

         ┌─────────────────┐
         │  CENTRAL HUB    │ ← Optional
         │  (Convenience)  │    coordination point
         └─────────────────┘
           ↑   ↑   ↑   ↑
           │   │   │   │
   Can     │   │   │   │      Can work
   sync    │   │   │   │      completely
   when    │   │   │   │      offline
   online  │   │   │   │
           │   │   │   │
         ┌─┴─┐┌─┴─┐┌─┴─┐┌─┴─┐
         │DEV││DEV││DEV││DEV│
         │ 1 ││ 2 ││ 3 ││ 4 │
         └───┘└───┘└───┘└───┘
      (Full  (Full  (Full  (Full
       repos) repos) repos) repos)
       
Benefits:
✓ Full offline capability
✓ Each repo is a backup
✓ Can sync peer-to-peer
✓ No single point of failure
```

---

## Command Flow Chart

```
TYPICAL MERCURIAL WORKFLOW
==========================

START
  |
  ↓
[hg clone] ────→ Get full repository copy
  |
  ↓
[hg pull] ─────→ Update from remote (optional)
  |
  ↓
[hg update] ───→ Update working directory
  |
  ↓
[Edit files] ──→ Make your changes
  |
  ↓
[hg status] ───→ Check what changed
  |
  ↓
[hg add] ──────→ Stage new files
  |
  ↓
[hg commit] ───→ Save changes locally (OFFLINE OK!)
  |
  ↓
[hg push] ─────→ Upload to central repo (needs network)
  |
  ↓
DONE


FOR BRANCHING:
──────────────
[hg branch <name>] → Create/switch to branch
         |
         ↓
[Make changes + commit]
         |
         ↓
[hg push --new-branch]


FOR MERGING:
────────────
[hg update branch1] → Switch to target branch
         |
         ↓
[hg merge branch2] ──→ Merge another branch
         |
         ↓
[Resolve conflicts if any]
         |
         ↓
[hg commit] ─────────→ Commit the merge
         |
         ↓
[hg push]
```

---

## Role-Based Activity Diagram

```
MULTI-USER SIMULATION
=====================

┌──────────────┐  ┌──────────────┐  ┌──────────────┐
│ TEAM LEADER  │  │   CODER 1    │  │   CODER 2    │
│   (admin/)   │  │  (coder1/)   │  │  (coder2/)   │
└──────────────┘  └──────────────┘  └──────────────┘
       │                 │                  │
       │ Creates         │                  │
       │ hub/repo        │                  │
       │                 │                  │
       │◄────────────────│ Clones           │
       │                 │                  │
       │                 │ Commits          │
       │                 │ "Initial"        │
       │                 │                  │
       │◄────────────────│ Pushes           │
       │                 │                  │
       │                 │                  │
       │◄────────────────────────────────────│ Clones
       │                 │                  │
       │                 │                  │ Commits
       │                 │                  │ "Login"
       │◄────────────────────────────────────│ Pushes
       │                 │                  │
       │                 │ Creates branch   │
       │                 │ "logout"         │
       │◄────────────────│ Pushes           │
       │                 │                  │
       │                 │                  │ Creates branch
       │                 │                  │ "enhanced"
       │◄────────────────────────────────────│ Pushes
       │                 │                  │
       │ Clones for      │                  │
       │ merge           │                  │
       │                 │                  │
       │ Merges both     │                  │
       │ branches        │                  │
       │                 │                  │
       │ Resolves        │                  │
       │ conflicts       │                  │
       │                 │                  │
       │ Pushes merged   │                  │
       │ result          │                  │
       │                 │                  │
       ↓                 ↓                  ↓
    [DONE]            [DONE]             [DONE]
```

---

## Key Concepts Visualization

```
WHAT IS A "CLONE"?
==================

Original Repo                Clone
┌─────────────┐            ┌─────────────┐
│ Commits     │  ────────→ │ Commits     │
│ [C1][C2][C3]│   Copy     │ [C1][C2][C3]│
│             │    ALL     │             │
│ Branches    │            │ Branches    │
│ History     │            │ History     │
│ Tags        │            │ Tags        │
└─────────────┘            └─────────────┘

Both are COMPLETE repositories!


WHAT IS A "BRANCH"?
===================

    Main Development Line (default)
    ─────●─────●─────●─────●────→
              │       │
              │       └──→ Branch 2
              │            (feature-login-enhanced)
              │
              └──────────→ Branch 1
                           (feature-logout)

Branches allow parallel development
without interfering with each other!


WHAT IS A "MERGE"?
==================

    Branch A: ──●──●──●
                │     │ \
                │     │  \
    Branch B: ──●──●──●   ●  ← Merge commit
                           │   (combines both)
                           │
    Result:    ────────────●
                (Has changes from
                 both Branch A & B)
```

---

## Success Indicators

```
HOW TO KNOW YOUR DEMO WORKED
=============================

✓ Check 1: Multiple directories exist
  ~/Desktop/oss/2/hg_demo/
  ├── hub/
  ├── coder1/
  ├── coder2/
  └── admin/

✓ Check 2: hg branches shows multiple branches
  $ cd admin && hg branches
  feature-login-enhanced
  feature-logout
  default

✓ Check 3: hg log --graph shows branching
  $ hg log --graph
  Shows visual tree structure

✓ Check 4: Final app.py has all functions
  $ cat admin/app.py
  print('Hi, I am Teerth')
  def login(): pass
  def logout(): pass
  def validate_user(): pass

✓ Check 5: Can explain the workflow
  - Clone
  - Commit
  - Branch
  - Merge
  - Push/Pull
```

---

**Use these diagrams to explain the workflow visually during your presentation!** 📊
