---
name: Reflected kernel overlap for odd components
does: Bounds near-diagonal mass by directional dissipation even if only some components change sign.
use_when: An antisymmetric amplitude is mixed with errors that have no reflection parity.
kind: decay-and-gaps
field: Kinetic theory
status: proved
checked: Codex checked the kernel overlap, the fourth-power remainder and the pure heat iteration
source: https://arxiv.org/pdf/2612.37304 pp. 63–65 Lemmas 7.3–7.4, (6.1) on p. 56
found: 2026-12-29
---

## Statement

PROVED. Write \(u=|u|\sigma\in L^1(\mathbb R^2;\mathbb R^k)\) with unit directions, chosen arbitrarily at zeros. For \(Y^*=(Y_2,Y_1)\) suppose \(u_j(Y^*)=-u_j(Y)\) for \(j\in O\). Let \(G\) be the time-one heat kernel of \(D\Delta\), \(D>0\), and \(\tau(X)\) any measurable unit vector field. Put
\[
d=\tfrac12\iint G(X,Y)|u(Y)|\,|\tau(X)-\sigma(Y)|^2\,dX\,dY,\quad
p(Y)=\Pr\{N(0,4D)\ge |Y_1-Y_2|\}.
\]
Then \(\int p|u|\sum_{j\in O}\sigma_j^2\le d\), and for \(0\le b\le1/(2\sqrt k)\),
\[
\int p|u|\le k d+16k^2\sum_{j\notin O}\int|u|(|\sigma_j|-b)_+^4 .
\]

## Why it works

PROVED. In odd squares reduce the kernel to the minimum of the two reflected kernels. The mixed term integrates to zero because it contains \(u_j\), even if \(|u|\) is asymmetric. Drop the output squares.

CHECKED. Split the plane at the perpendicular bisector of the two centers. Each wrong-side Gaussian mass is \(p\), cancelling the factor one half. A largest coordinate is at least \(1/\sqrt k\) in modulus, giving either the first term or the fourth power. For \(\tau\) pointing along \(Gu\), \(d=\|u\|_1-\|Gu\|_1\). All-odd heat iterates therefore have summable weighted occupation bounded by their initial mass.

## Limits

ARGUED. For another kernel retain half its reflected overlap in place of \(p\). Positivity, a measure-preserving reflection and payment for even components matter. A small overlap alone gives little. I did not check the nonlinear kinetic bootstrap or entropy limit.

## Tried on

- ARGUED · Yang–Mills (2026-12-29), open. Apply the swap to a pair of half-slab amplitudes. The square of their antisymmetric difference measures total impurity after normalization. The [four-slab test](slab-switch-product.md) uses reflected overlap and retains multiplicity. A light abelian mode can already make its cost too large. Uniform single-mode contraction by itself fails the trace test.
