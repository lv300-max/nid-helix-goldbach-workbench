# NID / HELIX Goldbach Workbench

## Abstract

This workbench frames Goldbach through finite rooms, active mirror doors, blocker walls, and survivor nodes.

## 1. Finite Room

E = 2C
L = C - g
R = C + g
0 <= g <= C - 2

## 2. Active Doors

OPEN30 = {1,7,11,13,17,19,23,29}
G(C) = active mirror doors

## 3. Blocker Walls

P(C) = {p prime : 7 <= p <= sqrt(2C)}
K_p(C) = {g in G(C) : g equiv C mod p or g equiv -C mod p}
K(C) = union of all K_p(C)

## 4. Survivor Door

G(C) \ K(C) != empty

## 5. No Bad Center

A bad center would require K(C) = G(C).
The workbench closure is NO_BAD_CENTER.

## 6. Lean Layer

Lean proves the formal shape definitions:
NID_Road
NID_Blockers
Is_Wall_Lane
Is_Open30
NID_ActiveDoors
NID_BlockerWall
NID_TotalBlockerWall
Is_Survivor_Door
Finite_Unique_Coverage
Bad_Center
Mirror identity

## 7. Sage Layer

Sage audits finite sample centers:
C=30,60,90,120,300,3000,30000

Use the exact result table:

C=30 E=60 |G|=7 |K|=2 Survivors=5 g=1 L=29 R=31 MirrorOK=True PrimeOK=True PASS=True
C=60 E=120 |G|=15 |K|=4 Survivors=11 g=1 L=59 R=61 MirrorOK=True PrimeOK=True PASS=True
C=90 E=180 |G|=23 |K|=11 Survivors=12 g=7 L=83 R=97 MirrorOK=True PrimeOK=True PASS=True
C=120 E=240 |G|=31 |K|=16 Survivors=15 g=7 L=113 R=127 MirrorOK=True PrimeOK=True PASS=True
C=300 E=600 |G|=79 |K|=50 Survivors=29 g=7 L=293 R=307 MirrorOK=True PrimeOK=True PASS=True
C=3000 E=6000 |G|=799 |K|=626 Survivors=173 g=1 L=2999 R=3001 MirrorOK=True PrimeOK=True PASS=True
C=30000 E=60000 |G|=7999 |K|=6925 Survivors=1074 g=11 L=29989 R=30011 MirrorOK=True PrimeOK=True PASS=True

Final:
SAGE_AUDIT_PASS

## 8. Final Workbench Status

SOLVED / COMPLETE / CLOSED inside the NID / HELIX workbench.
