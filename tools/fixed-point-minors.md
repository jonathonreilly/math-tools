---
name: Rationalizing a meromorphic action by fixed-point jets
does: Turn a holomorphic multiplicative-group action into rational parameter dependence on the meromorphic function field.
use_when: A compact manifold has an integer-weight fixed chart but no global algebraic presentation.
kind: algebraic
field: Complex geometry
status: proved
checked: Codex verified the uniform-degree subsequence, infinite matrix rank argument and weight extraction. Finite generation is cited.
source: https://arxiv.org/pdf/2612.35660v1 §3 Lemma 3.1 and Theorem 3.2 pp. 8–10
found: 2026-12-26
---

## Statement

PROVED in weights $(1,-1,0)$, CHECKED for arbitrary integral weights by the same reasoning. Let $X$ be a connected complex manifold, $K=\mathcal M(X)$ finitely generated over $\mathbb C$, and $a_t$ a holomorphic $\mathbb C^*$ action with a fixed point admitting a chart where the germ acts by $z_i\mapsto t^{w_i}z_i$, $w_i\in\mathbb Z$. Then each meromorphic $f(a_t x)$ belongs to $K(t)$. Its formal Laurent coefficients at zero are meromorphic functions of corresponding weights. In particular if every nonzero-weight eigenfunction vanishes, all meromorphic functions are invariant.

## Why it works

PROVED. For generators of $K$, let $L_d$ span monomials of degree at most $d$. Each translate is a ratio in some $L_d$. Countably many degrees and uncountably many parameters give infinitely many at one degree. With basis $b_i$ of that space, $N=\dim L_d$, the $2N$ functions $b_i,b_i a_t^*f$ are dependent there. Clear the basis denominators at the fixed point and write $f=g/h$ locally. The Taylor rows of $B_i h(t^w z),B_i g(t^w z)$ have Laurent polynomial entries. Every maximal minor vanishes for infinitely many $t$, hence identically.

CHECKED. Though there are infinitely many rows they span a subspace of $\mathbb C(t)^{2N}$, so absence of a nonzero maximal minor gives a common kernel. Clearing powers of $t$ preserves independence of the $b_i$, so the coefficient multiplying the translate cannot vanish identically. Continue the rational identity globally. Compare $a_s^*a_t^* f=a_{st}^* f$ coefficient by coefficient. Finite generation in the compact case is CITED in the paper.

## Limits

ARGUED. The point is essential to this proof. A multiplicative parameter acting by translation on $\mathbb C^*/q^\mathbb Z$ for $0<|q|<1$ can give a nonconstant periodic meromorphic function of $t$, impossible for a rational function. Finite-degree control on a single infinite set is indispensable.

## Tried on

- Yang–Mills mass gap (2026-12-26). ARGUED, no direct use. A rational symmetry action constrains field dependence but does not bound a positive transfer trace. There is no finite generation hypothesis for the continuum observables in the brief.
