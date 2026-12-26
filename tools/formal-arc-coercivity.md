---
name: A uniform power from formal critical arcs
does: Control transverse variables by the gradients of all sufficiently deep analytic truncations, with one common exponent.
use_when: The transverse expansion may diverge but coefficients along the base converge and all formal critical curves stay in the base.
kind: rigidity
field: Geometric analysis
status: proved
checked: CHECKED by Codex by reducing the certificate modulo a transverse power and absorbing the remainder by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Tangent-flow-uniqueness-2026-09-24/paper.pdf §6, exclusion of opening arcs (phase.tex, line 767), and §7, uniform power (finite-jet.tex, line 10)
found: 2026-12-22
---

## Statement

PROVED. Let $b\in\mathbb R^d$, $x\in\mathbb R^s$ with $s\ge1$, and $F\in\mathbb R\{b\}[[x]]$ (each coefficient is an analytic germ). Suppose that every tuple $(b(t),x(t))$ of formal real series vanishing at zero on which **all** partial derivatives of $F$ vanish identically has $x(t)=0$. Let $f_N$ truncate only in $x$, through degree $N$. There exists an integer $m\ge1$ such that for each sufficiently large fixed $N$,
$$
 |x|^m\le C_N\left(\|\nabla_{b,x} f_N\|+|x|^{N-1}\right)
$$
near zero. CHECKED. Shrinking that neighborhood gives $|x|^m\le 2C_N\|\nabla f_N\|$.

## Why it works

CITED in the manuscript. The Aschenbrenner–Srhir formal real arc criterion puts each $x_i$ in the real radical of the gradient ideal. Fix identities $x_i^{2m_i}+\sum h^2=\sum a_\ell\partial_\ell F$ before choosing $N$. Modulo $(x)^{N-1}$ this is a finite system in the coefficients of $h,a$ as functions of the same $b$. Artin approximation supplies convergent solutions of this system exactly. No simultaneous approximation across $N$ is needed.

CHECKED. Even a transverse derivative of $F-f_N$ starts in degree $N$. Thus the new identity for $f_N$ loses only monomials of degree at least $N-1$. Bound the finitely many coefficients on a smaller base ball and drop squares on the left. With $m=2\max_i m_i$ one can use $|x|^m\le s^{m/2}\max_i |x_i|^{2m_i}$ for $|x|\le1$. Take $N-1>m$ and $C_N|x|^{N-1-m}\le1/2$.

## Limits

The exponent need not be effective. Neither radius nor constant is uniform in truncation or dimension. Excluding analytic curves alone does not supply the hypothesis. The paper gets it by comparing two continuations past a collapsing end. Different Laurent principal parts separate on a generic ray and tied jumps have positive limiting ratios. I did not verify the end analysis, the Stokes constant or the two cited approximation results.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED. No direct use. A perturbative stationary reduction could miss a scale flat in the coupling. The test $F=0$ formally with a physical remainder $e^{-1/g^2}$ already defeats a purely formal lower bound. No cutoff-independent finite-dimensional reduction is supplied.
- Uniqueness of tangent flows in higher codimension (2026-12-22) — ARGUED, open. First look for a formal opening arc after fixing rotations. A single such arc defeats this criterion.
