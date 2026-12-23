---
name: Backward transport of a measurable tail index
does: An intertwiner over a recurrent base rules out intermediate hyperinvariant subspaces in a field of ordered fibers.
use_when: Each fiber has many invariant tails but the commutant can move their cut index strictly backward.
kind: rigidity
field: Operator algebras
status: conditional
checked: Codex checked the reduction and distribution-function contradiction. The shift weights and tail classification are hypotheses.
source: https://arxiv.org/html/2610.17090v1 §9.4.3 on family 293, ergodic intertwiner
found: 2026-12-22
---

## Statement

**CITED** construction, **CHECKED** criterion. On a standard probability space $(X,\mu)$ with invertible ergodic probability-preserving $T$, let $S$ be a bounded decomposable operator on $L^2(X;\ell^2(\mathbb Z))$. Assume almost every $S_x$ has only the closed invariant subspaces $K_s=\overline{\operatorname{span}}\{e_j:j\ge s\}$ including the whole and zero spaces for $s=-\infty,+\infty$. Suppose a bounded operator $V$ commuting with $S$ satisfies
$(Vf)(Tx)=\sum_j b_j(x) f_j(x)e_{j-1}$ with each $b_j$ nonzero almost everywhere. Then no proper nonzero closed subspace is invariant under the entire commutant of $S$.

## Why it works

Multipliers by bounded scalar functions commute with $S$, including all their adjoints. Thus the candidate space reduces them. **CITED** direct-integral fact, their commutant consists of decomposable operators. Equivalently apply each matrix entry of the projection to the constant function one and commute with bounded multipliers, then use density and a countable dense set of fiber vectors. This produces the measurable projection field. Invariance under $S$ makes its ranges $K_{s(x)}$. Membership of each basis vector shows measurability of $s$.

Invariance under $V$ forces $s(Tx)\le s(x)-1$ with the usual infinite conventions. For any integer $k$, $\Pr(s\le k)=\Pr(s\circ T\le k)\ge\Pr(s\le k+1)$. Hence no finite value has mass. The whole-fiber set is forward invariant modulo null sets, hence invariant by preservation of probability, and ergodicity finishes.

## Limits

The commuting move must be bounded and nonvanishing at the possible first included coordinate. A nonintegrable index is allowed. Taking its expectation would give an invalid proof. This criterion addresses hyperinvariance. It imposes no exclusion on subspaces invariant only under $S$.

## Tried on

- Yang–Mills (2026-12-22) — **ARGUED, no direct use seen.** A self-adjoint transfer operator already has spectral projections invariant under its commutant. An argument ruling out all such projections would force a scalar operator.
