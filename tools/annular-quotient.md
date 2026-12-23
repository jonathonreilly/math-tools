---
name: Slow-subspace veto using first and mixed Haar differences
does: Turn a predicted multiplicity of slow directions into an obstruction test on a single finite marginal.
use_when: A near-kernel may contain a few exceptional vectors but its dimension is controllable.
kind: decay-and-gaps
field: Spectral theory
status: conditional
checked: none
source: [annular forms](https://github.com/nazeeh111/yang-mills-existence-mass-gap/blob/2b6a78ae7c14ed9453af5314aa8ee58ddef250be/paper/annular-forms.tex) §§1–2 and annular test [2026-12-19 L467](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-19-astra63.md#L467)
found: 2026-12-19
---

## Statement

For links in a finite annulus $T/4\le |x|_\infty\le3T/2$ with density bounded above and away from zero against product Haar, let $D_i$ subtract the independent Haar average. Define $E_1(f,g)=\sum_i\langle D_i f,D_i g\rangle_{\mu_{-i}\otimes\omega_i}$, $E_2(g)=\sum_{i\ne j}\|D_iD_jg\|^2_{\mu_{-ij}\otimes\omega_i\otimes\omega_j}$ with ordered pairs and complementary marginals $\mu_{-S}$. Put $\mathcal R(f)=\sup_{E_1(g,g)>0}|E_1(f,g)|^2/(E_1(g,g)+E_2(g))$. If gaplessness implies on every large annulus a centered subspace of dimension $\ge c(\log T)^3$ with $\mathcal R(f)\le C(\log T)^6\|f\|^2/T^2$, a lower bound $b_T\|f\|^2$ off codimension $o((\log T)^3)$ along unbounded $T$ with $T^2b_T/(\log T)^6\to\infty$ excludes gaplessness.

## Why it works

Intersect the subspaces. The source obtains the conditional low quotient via exterior Gram losses and averaging across shells, then a cancellation with mixed differences under an auxiliary product law.

## Limits

The low-subspace premise is essential. In the source it needs matched reconstruction, translation and stress inputs, a fixed-level conditional information collar bound with exponent one half and mixtures of product last draws with uniformly bounded densities above and below. The conditional-resampling generator has a different log power, fourteen.

## Tried on

- Yang–Mills mass gap (2026-12-19): Open. Test the multiplicity on the same retained marginal with exterior integrated out. Existence of some slow directions is compatible with the criterion.
