---
name: Detecting a hidden quotient by tensor rank increments
does: Retain every subspace that becomes large relative to grouped competitors in some unknown quotient.
use_when: A separator or deleted set would reveal a rank advantage but the algorithm cannot see it.
kind: local-to-global
field: Parameterized algorithms
status: proved
checked: CHECKED by Codex by projecting the incremental quotient and recomputing the fourth-power slack.
source: https://arxiv.org/pdf/2612.36034v1 §4, pp. 18–21, particularly (2) and the deterministic bucket test
found: 2026-12-26
---

## Statement

PROVED (linear test, written with variable tensor power). For a finite list of subspaces $V_i\le V$ over a field, $\dim V=D$, choose integer $q\ge1$ and threshold $T>0$. Scan in any order. Keep $i$ if adding $V_i^{\otimes q}$ increases the span of retained powers by at least $T$. At most $D^q/T$ indices survive. An index $i$ necessarily survives if **some** linear quotient $\pi$ satisfies
$$\dim\pi V_i\ge a,\quad \{\pi V_j:j\ne i\}\text{ can be covered by }b\text{ spaces of dimension }\le c,\quad a^q-bc^q\ge T.$$
Each competitor must lie wholly inside one covering space. Neither the quotient nor the grouping is needed in the scan.

## Why it works

CHECKED. The gain modulo the prior span maps onto the gain after $\pi^{\otimes q}$. The target contributes dimension at least $a^q$ there, and all competing powers together contribute at most $bc^q$. This works even for a dependent set of blocking vectors.

PROVED. In a graph bucket, paths from boundary vertices are redirected at first entry into a heavy connected piece to distinct sinks. After blocking, all other bundles group by at most $b$ surviving sources, each group adding rank at most one. CITED. An approximate gammoid representation has normalized rank error $0.01$ for each set, hence $0.02$ for each gain. CHECKED. For $b,\alpha\ge1$, scale $\tau>0$, $a\ge(8b^{\alpha/4}-1.02)\tau$, $c\le1.02\tau$, the fourth-power difference exceeds $8b^\alpha\tau^4$, since $6.98^4-1.02^4>8$.

## Limits

ARGUED. Grouping by individual small ranks alone fails when the number of groups is too large. Explicit powering is practical only at small fixed exponents. I did not check the full region recursion or the cited representation algorithm.

## Tried on

- **Yang–Mills (2026-12-26)** — ARGUED, untested as a finite boundary diagnostic. Test whether a candidate connected sector gains rank after quotienting gauge redundancies while all other sectors fit in few low-rank spans. Many independent neutral sectors would kill the saving. Rank supplies no trace weight.
