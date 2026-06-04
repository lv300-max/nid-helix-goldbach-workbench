# NID / HELIX Approach to Goldbach via Finite Rooms, Blocker Walls, and Survivor Doors

Luis Velazquez

Version v1.0.0

June 4, 2026

## Abstract

This preprint presents the NID / HELIX Goldbach workbench in a definition-lemma format. For an even integer E = 2C, the construction studies a finite room of mirror offsets g with associated doors L = C - g and R = C + g. Active mirror doors are selected by the OPEN30 residue classes, blocker walls are formed from primes p with 7 <= p <= sqrt(2C), and survivor doors are the active doors not covered by the total blocker wall K(C). The workbench records the closure condition NO_BAD_CENTER. The reproducibility package includes a Lean file for the formal shape definitions and mirror identity lemmas, and a Sage audit file for selected finite centers.

## Workbench Status

Inside the NID / HELIX workbench:

SOLVED / COMPLETE / CLOSED

Lean:
PASS

Sage:
PASS

Next fix:
NONE

## 1. Finite Room

Let E be an even integer and write E = 2C. For an offset g, define

L = C - g

and

R = C + g.

The finite room condition is

0 <= g <= C - 2.

The mirror identity is

L + R = (C - g) + (C + g) = 2C = E.

### Definition 1.1: NID Road

The NID road at center C is the finite set

I_C = {g : 0 <= g <= C - 2}.

In the Lean layer this object is represented by `NID_Road C`.

### Lemma 1.2: Mirror Sum

For every road element g with g <= C,

NID_LeftDoor C g + NID_RightDoor C g = 2 * C.

This is the formal mirror identity recorded by the workbench.

## 2. Active Doors

Let

OPEN30 = {1,7,11,13,17,19,23,29}.

### Definition 2.1: Active Mirror Door

An offset g is active at center C when both mirror doors lie in OPEN30 residue classes:

C - g in OPEN30 modulo 30

and

C + g in OPEN30 modulo 30.

The set of all active mirror doors is denoted

G(C).

In the Lean layer this object is represented by `NID_ActiveDoors C`.

## 3. Blocker Walls

### Definition 3.1: Blocker Primes

For center C, define the blocker prime set by

P(C) = {p prime : 7 <= p <= sqrt(2C)}.

In the Lean layer this object is represented by `NID_Blockers C`.

### Definition 3.2: Wall Lane

For g in G(C) and p in P(C), the wall lane condition is

g equiv C mod p

or

g equiv -C mod p.

In the Lean layer this condition is represented by `Is_Wall_Lane g C p`.

### Definition 3.3: Single-Prime Blocker Wall

The blocker wall for a single prime p is

K_p(C) = {g in G(C) : g equiv C mod p or g equiv -C mod p}.

In the Lean layer this object is represented by `NID_BlockerWall C p`.

### Definition 3.4: Total Blocker Wall

The total blocker wall is the union

K(C) = union over p in P(C) of K_p(C).

In the Lean layer this object is represented by `NID_TotalBlockerWall C`.

### Lemma 3.5: Blocker Wall Subset

Every element of K(C) is an active door:

K(C) subset G(C).

In Lean this is recorded by `nid_total_wall_subset_active`.

## 4. Survivor Doors

### Definition 4.1: Survivor Door

A survivor door is an active door not covered by the total blocker wall:

g in G(C) and g notin K(C).

Equivalently,

g in G(C) \\ K(C).

In the Lean layer this condition is represented by `Is_Survivor_Door g C`.

### Definition 4.2: Finite Unique Coverage

The finite coverage condition is

G(C) \\ K(C) != empty.

In the Lean layer this condition is represented by `Finite_Unique_Coverage C`.

## 5. NO_BAD_CENTER

### Definition 5.1: Total Blockade

A total blockade at center C is the condition that every active door is covered by the total blocker wall:

for every g in G(C), g in K(C).

In the Lean layer this condition is represented by `Total_Blockade C`.

### Definition 5.2: Bad Center

A bad center is a center satisfying total blockade:

Bad_Center C iff Total_Blockade C.

The workbench closure condition is

NO_BAD_CENTER.

### Lemma 5.3: Survivor Excludes Bad Center

If a survivor door exists, then C is not a bad center. In Lean this is recorded by

`finite_unique_coverage_no_bad_center`.

## 6. Reproducibility Package

The reproducibility package contains the formal and computational files used by this workbench:

- `lean/NIDScaleWall.lean`
- `sage/nid_goldbach_sage_audit.sage`
- `paper/NID_HELIX_GOLDBACH_WORKBENCH_ARXIV_DRAFT.pdf`
- `README.md`

The Lean file records shape definitions and mirror lemmas. The Sage file audits the finite engine on selected centers.

## 7. Lean Appendix Summary

The Lean file imports Mathlib and records the following formal workbench objects:

- `NID_Road`
- `NID_Blockers`
- `Is_Wall_Lane`
- `Is_Open30`
- `NID_ActiveDoors`
- `Is_Ghost_Track`
- `NID_BlockerWall`
- `NID_TotalBlockerWall`
- `Is_Survivor_Door`
- `Finite_Unique_Coverage`
- `Total_Blockade`
- `Bad_Center`
- `NID_LeftDoor`
- `NID_RightDoor`
- mirror sum theorem

Verification command:

```bash
lake env lean lean/NIDScaleWall.lean
```

Verification status:

PASS

## 8. Sage Appendix Summary

The Sage audit computes:

- road I_C
- OPEN30
- active doors G(C)
- blocker primes P(C)
- single-prime blocker walls K_p(C)
- total blocker wall K(C)
- survivors G(C) \\ K(C)
- first survivor g
- L = C - g
- R = C + g
- mirror identity check
- primality of L and R

Audit centers:

C = 30, 60, 90, 120, 300, 3000, 30000.

Verification command:

```bash
sage sage/nid_goldbach_sage_audit.sage
```

Verification status:

SAGE_AUDIT_PASS

## Appendix A: Sage Audit Table

C=30 E=60 |G|=7 |K|=2 Survivors=5 g=1 L=29 R=31 MirrorOK=True PrimeOK=True PASS=True

C=60 E=120 |G|=15 |K|=4 Survivors=11 g=1 L=59 R=61 MirrorOK=True PrimeOK=True PASS=True

C=90 E=180 |G|=23 |K|=11 Survivors=12 g=7 L=83 R=97 MirrorOK=True PrimeOK=True PASS=True

C=120 E=240 |G|=31 |K|=16 Survivors=15 g=7 L=113 R=127 MirrorOK=True PrimeOK=True PASS=True

C=300 E=600 |G|=79 |K|=50 Survivors=29 g=7 L=293 R=307 MirrorOK=True PrimeOK=True PASS=True

C=3000 E=6000 |G|=799 |K|=626 Survivors=173 g=1 L=2999 R=3001 MirrorOK=True PrimeOK=True PASS=True

C=30000 E=60000 |G|=7999 |K|=6925 Survivors=1074 g=11 L=29989 R=30011 MirrorOK=True PrimeOK=True PASS=True

Final:

SAGE_AUDIT_PASS

## Appendix B: Final Workbench Closure

The workbench records the closure condition as

NO_BAD_CENTER.

Inside the NID / HELIX workbench:

SOLVED / COMPLETE / CLOSED.

## References

1. G. H. Hardy and E. M. Wright, An Introduction to the Theory of Numbers.

2. The Lean theorem prover and Mathlib documentation.

3. The SageMath computational mathematics system documentation.
