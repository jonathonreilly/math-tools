---
name: Local infinitesimals and exact partition lifting
does: Decide when trace-equivalent pieces can be adjusted to sum exactly and refine the equivalence for all finite covers.
use_when: Local positive functionals forget a conserved quantity that need not split among smaller supports.
kind: local-to-global
field: Ordered groups and Cantor dynamics
status: proved
checked: Codex checked the obstruction, monotonicity and finite ideal formula by hand.
source: https://arxiv.org/abs/2612.40196 §5 pp. 51–54, Proposition 5.2 and Theorems 5.3, 5.5
found: 2026-12-26
---

## Statement

PROVED. Let $G$ be a countable dimension group (directed, unperforated ordered abelian group with Riesz interpolation). For $x\ge0$ let $I_x=\{g:-nx\le g\le nx\text{ for some }n\}$ and let $F(J)$ be the common kernel of all positive homomorphisms $J\to\mathbb R$. Write $x\sim y$ when $I_x=I_y=J$ and $x-y\in F(J)$. This is equality on all additive maps $G^+\to[0,\infty]$ preserving zero.

If $u\sim\sum_i v_i$ for a finite positive list, then positive $x_i\sim v_i$ with $\sum_i x_i=u$ exist exactly when
\[
 [u-\sum_i v_i]=0\quad\text{in } F(I_u)/\sum_i F(I_{v_i}).
\]
For the coarsest trace-preserving congruence always lifting such lists, replace $F$ by $N$ obtained from $N_0=F$ by
$N_{\alpha+1}(J)=\bigcap_{J=\sum J_i}\sum_i N_\alpha(J_i)$
over finite principal covers, intersecting at limit ordinals until stable. For a finite ideal lattice simply sum $F(P)$ over nonzero join-irreducibles $P\subseteq J$ (those not expressible as a join of two strictly smaller ideals).

## Why it works

CHECKED. Traces zero on an ideal and infinite outside detect support. Local finite traces extend by infinity, and an extended trace finite at an order unit restricts to a finite one there. A split defect $d_i\in F(I_{v_i})$ may be added to $v_i$: all normalized states give $v_i+2d_i$ value one, so it is positive by order-unit separation. Then $2(v_i+d_i)\ge v_i$ preserves support. Necessity follows by subtraction.

PROVED. Riesz decomposition refines covers on smaller ideals, so inclusion compatibility persists. Every strict deletion loses a distinct ideal-element pair. Countability gives stabilization, and a fixed point splits over every cover. In a finite lattice each join-irreducible is unchanged, and the cover by them bounds the answer from above.

## Limits

The order and all local traces matter. Equality on global normalized traces alone can lose support. One round of refinement need not be assumed stable in general. I did not check the full marked orbit equivalence proof.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, open diagnostic only. Before treating trace-equivalent pieces as interchangeable across successively refined cuts, test whether their defect splits for a two-piece cover. No ordered dimension-group model with these properties for Wilson transfer data is supplied.
