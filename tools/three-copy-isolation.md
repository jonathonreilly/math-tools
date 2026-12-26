---
name: Isolating one transfer with three identical factors
does: Identify a normalized unknown vector from a sparse three-fold tensor identity.
use_when: A global identity can be arranged at several identical local places but individual factors are ambiguous.
kind: rigidity
field: Representation theory
status: proved
checked: CHECKED by Codex by coefficient support and the normalization map
source: https://arxiv.org/pdf/2612.41393 · §20 Proposition 20.12, pp. 41–42 and Theorem 20.6
found: 2026-12-26
---

## Statement

**PROVED** mechanism of Proposition 20.12. **CHECKED** algebraic version. Over $\mathbb C$ let $e_i$ be linearly independent in $V$, and $\ell$ a functional with $\ell(e_i)=1$. Let $u_a$ be linearly independent with $\ell(u_a)=1$, and $c_a\ne0$. Suppose
$$\sum_a c_a u_a^{\otimes3}=\sum_{r=1}^s b_r e_{i_r}\otimes e_{j_r}\otimes e_{k_r},\qquad s<4,$$
all sums finite. Then every $u_a$ is one of the $e_i$. For two distinct normalized vectors the independence assumption is automatic. Equal vectors can be combined if their combined weight is nonzero.

## Why it works

**CHECKED.** Apply a selector dual to $u_a$ on the third factor. Now $c_a u_a^{\otimes2}$ is supported on at most $s$ ordered pairs. Applying $\ell$ in the second slot puts $u_a$ in the span of the $e_i$. A vector with $d$ nonzero coordinates has $d^2$ nonzero coefficients in its tensor square, even over complex scalars. Thus $d=1$ and normalization fixes the scalar. With $p+1$ copies the same test gives $d^p\le s$.

## Limits

Counting terms requires products of the specified basis vectors. A bound on tensor rank alone is useless. Ensure the same unknowns, basis and normalization at each copy. I did not check the local parameter classification or construction of global data with three prescribed completions.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26), failed for plain replication.** Three copies of a mixture produce all cross terms, not just a sum of tensor cubes. Check a two-phase mixture first. A common phase selector would have to precede replication.
- **PROVED · Triality transfer (2026-12-26).** Three matched places and normalized Whittaker functionals leave at most two products after selection, forcing one local character.
