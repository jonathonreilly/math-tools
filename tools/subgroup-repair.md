---
name: Simultaneous subgroup repair of modular marginals
does: Extend every surviving small tuple to a global solution of subgroup constraints.
use_when: Marginal weights live in characteristic p and each coordinate group is a finite p-group.
kind: local-to-global
field: Constraint satisfaction
status: proved
checked: Codex by hand, reconstructed the lift, degree cutoff and simultaneous descent
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000141-simple-tractable-csp-algorithm/tex/groups.tex#L5-L56 (Subgroup constraints, descent lemma and proposition)
found: 2026-12-22
---

## Statement

PROVED. Let $p$ be prime, $d,r\ge1$ integers, $V$ finite and $P_v$ finite $p$-groups of orders at most $2^d$. Impose any finite list $x_C\in H_C\le\prod_{v\in C}P_v$, $|C|\le r$. Suppose $\mathbb F_p$-valued tables on all coordinate sets through size $K=r(2^dr)^{dr}$ agree under marginalization (sum over omitted coordinates). Each table vanishes on assignments violating any constraint wholly in its set. Through size $r$, every nonzero entry extends to an actual simultaneous solution.

## Why it works

CHECKED. Lift the tables to a single signed table on the product. In each coordinate take the identity point mass and the differences of all other point masses from it as basis. A tensor coefficient using differences on $S$ only is read off on $S$. Set unseen coefficients to zero. Begin with the whole product as $G$.

For each offending projection of $G$, choose a homomorphism onto $\mathbb F_p$ killing its intersection with the required subgroup (a maximal subgroup of a finite $p$-group has index $p$ and is normal). Pull back and take a basis $\chi_i$ among these maps. Their joint image is full by independence. Lift unit vectors to $h_i$. Send $g$ to $(\prod_i h_i^{-\chi_i(g)})g$ in fixed order, using integer representatives. The new common kernel shrinks every offending projection.

On $j$ coordinates expand the product as factors $1+\delta_i$ in the group algebra. CITED — augmentation ideals of finite $p$-groups in characteristic $p$ are nilpotent. Hence each coordinate ideal dies by power $2^d$ by dimension. More than $(2^d-1)j$ differences vanish by tensor pigeonholing, including interspersed factors since ideals are two-sided. Each shorter nonconstant term reads at most $j+r(2^d-1)j\le2^drj$ coordinates. Its sum vanishes there since the first character is zero on the supported entries. Thus each round preserves the smaller tables. At most $dr$ halvings suffice simultaneously.

## Limits

The loss is independent of the number of constraints. The support conclusion does not preserve positivity or real weights. I did not check the general Taylor-algebra reduction or replay the reported formalization.

## Tried on

- Yang–Mills (2026-12-22) — No direct use for Wilson weights. Modulo two this can certify which center assignments extend, but it discards their probabilities. Failed as a trace bound even on unconstrained bits with arbitrary positive reweighting.
- CSP width (2026-12-22) — ARGUED, open. Replace the worst nilpotence exponent by actual coordinate indices when seeking smaller levels.
