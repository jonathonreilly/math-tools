---
name: A shifted maximum for three coupled gradings
does: Control all iterates of a grading recursion even though one entry may rise at every update.
use_when: Off-diagonal maps have different grading shifts and discarded components contribute a uniform floor.
kind: bound
field: Link Floer homology
status: proved
checked: CHECKED by Codex in Lean 4.37.1, Grades.invariant for the integer recurrence
source: https://arxiv.org/pdf/2612.40721 §7, Lemmas 7.5–7.6, (11), Table 7.1
found: 2026-12-26
---

## Statement

PROVED. Let $l,c,r$ denote upper grades in levels $-1,0,1$. At each step suppose, with fixed bound $b$ for subsidiary contributions,
$$\begin{aligned}
l'&\le\max(c-1,l-1,r-3,b),\\
c'&\le\max(c,l+1,r-1,b),\\
r'&\le\max(l+1,c+1,r-1,b).
\end{aligned}$$
Then $M=\max(l+1,c,r-1,b+1)$ never increases. At every depth the respective bounds are $M_0-1,M_0,M_0+1$, using the initial budget.

## Why it works

CHECKED. Add one to the first row and subtract one from the third. Every candidate lies under the previous budget. In particular the term $c+1$ is paid for by the shift on the destination. The constant contribution requires $b+1$ because it can enter the left level. The proof works over the reals by order alone. The integer check is in the batch file `work/Checks.lean`.

PROVED application in the source. Outside the three generator levels module multiplication preserves or lowers the top grade. The bound for fewer components supplies $b$.

## Limits

ARGUED. This needs the specific transitions, not merely three levels. A positive total shift around a repeatable cycle defeats this form of bound. No verification of the satellite formula, the component induction or the topology is claimed.

## Tried on

- Yang–Mills (2026-12-26) ARGUED · No direct use. Taking the maximum of grades discards the multiplicities that enter the transfer trace.
