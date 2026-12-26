---
name: Detecting a periodic Green derivative on every line
does: Rule out flat line restrictions by grouping complex poles with identical real quadratic denominators.
use_when: A signed derivative of a positive source sum has no useful pointwise sign.
kind: rigidity
field: Potential theory
status: proved
checked: Codex differentiated the kernel and checked normal convergence and the leading pole
source: https://hexagonmath.org/2612.08383v1 §4, Proposition 4.1, pp. 8–9, equations (4.4)–(4.5)
found: 2026-12-26
---

## Statement

PROVED. Let $\Lambda$ be a full lattice in $\mathbb C^2\simeq\mathbb R^4$ with bounded nonnegative weights $\mu_p$ periodic under a full sublattice and not identically zero. For any real unit vector $v$ choose unitary coordinates in which $v$ is the positive real axis of $z_1$. Then
$\sum_{p\in\Lambda}\mu_p\,\partial_{z_1}^2\partial_{\bar z_1}^2|x-p|^{-2}$
is nonconstant on every nondegenerate segment parallel to $v$ disjoint from $\Lambda$.

## Why it works

CHECKED. Write $p-x=(d+ic,w)$, $B=|w|^2$, $Q(s)=(s-d)^2+c^2+B$. Differentiate before restricting to the real line. Two holomorphic derivatives give twice the squared conjugate displacement divided by the cubed squared distance. Two antiholomorphic derivatives give
$4/Q^3-24B/Q^4+24B^2/Q^5$.
The roots have modulus $|p-x|$, giving locally finite poles and a normally convergent tail of order $|p|^{-6}$. Choose a positive-weight point off the complex line, possible by periodicity. Every denominator sharing its nonreal pole is the same monic real quadratic. Multiplication by $Q^5$ and evaluation there gives $24\sum_{Q_p=Q}\mu_p B_p^2>0$. Apply analytic continuation.

## Limits

No quantitative oscillation constant follows without compactness. Signed weights may cancel the pole. I did not verify the Ricci-flat metric construction in the paper.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use. The needed common sign at coincident singularities is unproved for nonabelian transported kernels and nonconstancy would not imply a uniform mass.
