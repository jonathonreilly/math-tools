---
name: Signed tag extension of the birth-death gradient
does: Turn a signed convolution margin into exponential spatial covariance decay.
use_when: Weighting the location of a derivative takes it outside the gradient range.
kind: decay-and-gaps
field: Continuum Gibbs processes
status: proved
checked: Dec 18 scan flagged the reciprocal threshold typo in v1 Lemma 4.4
source: 2612.28431v1 [Chan Yoon Jun, Theorems 1.1–1.2, section 2.3 and (2.13)–(2.14)](https://arxiv.org/html/2612.28431v1) [2026-12-18 L153–164](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-18-astra63.md#L153-L164)
found: 2026-12-18
---

## Statement

For an extremal continuum Gibbs point process on Euclidean space with nonnegative radial pair potential $v$ and activity $z$, let $s$ be the spectral supremum of convolution by $e^{-v}-1$ on $L^2$ and $C_\rho=\int|1-e^{-v(x)}|e^{\rho|x|}dx$. If $zs<1$ and $C_{\rho_0}<\infty$ for some $\rho_0>0$, choose $0<\rho<\rho_0$ with $d=1-z(s+C_\rho-C_0)>0$. For local functions in the add-one difference domain at support distance $R$, $|\mathrm{Cov}(f,g)|\le e^{-\rho R}\|Df\|_2\|Dg\|_2/d$ with reduced Campbell norms.

## Why it works

Commute insertions before extending to the frozen-tag generator plus identity minus the signed tag kernel. Only the exponential weight change spends absolute kernel mass.

## Limits

Use $zs<1$, not the inconsistent reciprocal in the auxiliary lemma. Positivity of the pair potential does not bound gauge curvature.

## Tried on

- Yang–Mills mass gap (2026-12-18): Open. Try the projection extension on interacting links. A worst-angle bound discards the signed improvement.
