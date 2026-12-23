---
name: Recovering a lost constraint from a minimal dependence
does: Count constrained vector tuples by removing a redundant vector and forcing a fresh block of another one.
use_when: A first moment loses an entire constraint when a tuple drops rank, but different vectors have prescribed values on disjoint coordinates.
kind: counting
field: Finite geometry
status: proved
checked: CHECKED by Codex by a fiber count for a fixed relation. Full probability estimate for random subspaces not replayed.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000028-ekem-from-code-equivalence/tex/correctness.tex#L27-L46 Correctness, Steps 2–4, especially the minimal dependence in Step 4
found: 2026-12-22
---

## Statement

**PROVED** in 000028 in a four-vector count. **CHECKED** isolated counting step. Fix \(l\ge2\) vectors \(v_j\) ranging in prescribed affine spaces \(A_j\subseteq\mathbb F_q^n\) of dimensions \(d_j\). For a coordinate block \(B\), suppose \(v_1|_B\) is fixed and the projection of the direction space of \(A_2\) to \(B\) has rank \(b\). Fix coefficients \(c_j\) with \(c_1c_2\ne0\) and a fixed vector \(z\). Then the number of tuples satisfying \(\sum c_j v_j=z\) is at most
\[
 q^{\sum_{j\ne1} d_j-b}.
\]
For a minimal dependent set of size \(l\) every coefficient is nonzero. Normalize \(c_1=1\), so there are at most \((q-1)^{l-1}\) choices. In applying this to dependence modulo a subspace, first fix the right-hand side, pay for all its choices, or show that the relation actually vanishes.

## Why it works

Choose \(v_3,\ldots,v_l\). On the block where \(v_1\) is prescribed, the relation fixes the projection of \(v_2\), leaving an empty fiber or exactly \(q^{d_2-b}\) choices. Now recover \(v_1\) from the full relation. The source splits an independent tuple from a dependent one. For the latter, it first removes auxiliary vectors so that projection to a distinguished block vanishes. Injectivity on the auxiliary span turns dependence modulo that span into actual dependence. Distinct prescribed-zero blocks then restore part of the count lost by dropping one vector.

## Limits

If every vector is prescribed on the same block then \(b\) can be zero. A coordinate condition imposed earlier may already have consumed the projected rank. A relation in a quotient without the injectivity argument can leave \(z\) free. Counting possible tuples still needs a separate bound on the probability of including each independent tuple.

## Tried on

- **Yang–Mills (2026-12-22) · ARGUED.** No direct use. Linear cycle constraints over a finite field may permit this count for a center sector, but they do not determine the continuous nonabelian weights.
