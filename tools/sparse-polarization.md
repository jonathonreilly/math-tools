---
name: Separating two defects by polarization modulo the background
does: Recover ordered coefficients of two exceptional components from a symmetric product except for explicit collisions.
use_when: Two marks have powers of a common parameter and the ordinary components depend only on its covering polynomial.
kind: algebraic
field: Chromatic symmetric functions
status: proved
checked: Codex checked the homogeneity and exceptional-power argument by hand.
source: https://doi.org/10.5281/zenodo.25653874 (§§5.1–5.2, pp. 13–14)
found: 2026-12-26
---

## Statement

PROVED. Fix integer \(a\ge2,\ u=(w-1)w^{a-1}\). Let \(p,q\ne0\) be integers at least \(2-a\). In the vector-space quotient \(\mathbb Q(w)/\mathbb Q(u)\) over \(\mathbb Q(u)\), use \(\alpha=[w^p],\beta=[w^q]\). Make two copies using independent variables \(U,V\) for \(u\), extending scalars to \(\mathbb Q(U,V)\). For a homogeneous polynomial \(F(U,V)\) over \(\mathbb Q\) the datum
\[
 F(U,V)\alpha_1\otimes\beta_2+F(V,U)\beta_1\otimes\alpha_2
\]
determines \(F\) except when \(p=q\) or \(\{p,q\}=\{a-1,a\}\). In those cases it determines exactly \(F+F^\mathrm{op}\), where the superscript swaps variables.

## Why it works

CHECKED. Neither class vanishes, since a rational function of \(u\) regular at \(w=1\) takes the same value at \(w=0\), whereas any nonzero power differs or has a pole. In the kernel with nonzero \(F\), dependence gives \(\beta=R(u)\alpha\). Homogeneity forces \(R(V)/R(U)\) invariant under simultaneous scaling. Its divisor forces \(R=C u^h\), and swapping permits \(h\ge0\). Then \(w^q-Cu^hw^p\) belongs to \(\mathbb Q(u)\). If \(h>0\), the second term vanishes at both points because \(h(a-1)+p\ge1\), impossible. For \(h=0\) negative powers require exact cancellation. Otherwise evaluation gives \(C=1\). Order distinct positive powers as \(q>p\). A simple zero at 1 forces order \(a-1\) at 0, thus \(p=a-1\). Dividing by \(u\) leaves a geometric sum whose two values agree only if \(q-p=1\).

## Limits

ARGUED. The quotient is a vector space. Do not multiply classes inside it. Without a fixed total degree the scaling argument fails.

## Tried on

- Stanley's tree reconstruction question (2026-12-26). PROVED. A skeleton vertex has \(a-1\) attached leaves except for two deviations \(p,q\). Send a component of size \(i\) in the skeleton and total deviation \(h\) to the linear image of \(u^i w^h\). Project out the unmarked span and polarize the degree-two part for each fixed remaining monomial. Only separated marks survive. Subsequent reconstruction in the collision cases was not independently checked.
- Yang–Mills (2026-12-26). ARGUED. No matching rational parametrization of marked plaquette weights identified.
