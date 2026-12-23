---
name: Complex deformation of a single Gaussian chaos
does: Compare absolute and truncated second moments of one pure chaos with a Gaussian.
use_when: A real integration-by-parts correction has no pointwise sign.
kind: comparison
field: Gaussian analysis
status: proved
checked: Scan author checked a mixed-degree counterexample
source: Hexagon 2612.04540v1 [Alin Galatan, Theorem 1.2 and Lemma 2.2](https://hexagonmath.org/pdf/2612.04540v1#page=5) [2026-12-20 L427–445](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-20-astra63.md#L427-L445)
found: 2026-12-20
---

## Statement

For variance-one $F$ in one real Wiener chaos of degree $d\ge1$ and standard normal $G$, $E(|F|-b)_+^2\ge E(|G|-b)_+^2$ for $b>0$ and $E|F|\le\sqrt{2/\pi}$.

## Why it works

For a finite expansion set $H=F+iz_0$ with weight $d$ on the extra coordinate and one elsewhere. Deform each coordinate to independent real and imaginary Gaussian parts of variances $(q^{w_i}\pm1)/2$, $q\ge1$, preserving $Ez_i^2=1$. For $A=\sum_i w_i(\partial_iH)^2$, differentiation of $E[A(q^{-d}\bar H)^2g(q^{-d}|H|^2)]$ in $\log q$ gives $-q^{-2d}E[|A|^2(s^2g(s))''|_{s=q^{-d}|H|^2}]$. Average the threshold test against a normal square and integrate to infinity. Differentiate the comparison at zero.

## Limits

Mixed degrees fail. For $F=X-\epsilon(X^3-3X)$, $X$ standard normal, the derivative of $E|F|$ at zero is $E|X|$ while that of its standard deviation is zero.

## Tried on

- Yang–Mills mass gap (2026-12-20): Open only degree by degree under the Gaussian shell reference. The inequality has the wrong direction for an upper tail on the fourth chaos.
