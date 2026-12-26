---
name: Freezing the boundary parameter of a Bergman potential
does: Classify real Bergman potentials of constant gradient length by one Shilov boundary point.
use_when: Normalizing at each interior point gives a boundary direction that might move with the base point.
kind: rigidity
field: Several complex variables
status: proved
checked: Codex checked the two jet implications, fixed-norm argument and the disc specialization
source: https://arxiv.org/pdf/2612.40292v1 Theorem 1.1, Lemma 2.1 and §3 pp. 10–14
found: 2026-12-26
---

## Statement

PROVED · Let \(\Omega\) be a bounded symmetric domain in its standard bounded circled realization, \(K(z,w)\) its Bergman kernel (antiholomorphic in \(w\), continued in that slot to boundary points for interior \(z\)), and \(\omega=i\partial\bar\partial\log K(z,z)\). A real smooth potential with \(i\partial\bar\partial\phi=\omega\) has constant \(\|\partial\phi\|_\omega\) iff
\[
 \phi(z)=\log\!\frac{K(z,z)}{|K(z,\xi)|^2}+C
\]
for a Shilov boundary point \(\xi\) and real constant \(C\). The Shilov boundary is the smallest closed boundary on which every continuous holomorphic-algebra function attains its maximum modulus. The squared norm is \(\sum_j r_j c_j\) for irreducible factors of rank \(r_j\) and genus \(c_j\) (the kernel exponent of the generic norm).

## Why it works

Write the difference from \(\log K(z,z)\) as a holomorphic function plus its conjugate. Polarizing the constant-norm equation at the origin gives a vector \(c\) and symmetric antilinear derivative \(L\) satisfying \(Lc=-c,\ L^2=D(c,c)-I\) in the Hermitian Jordan triple, \(D(c,c)z=\{c,c,z\}\). CHECKED · Hence \(\{c,c,c\}=2c\), and \(L^2\ge0\) rules out the zero eigenspace of \(D(c,c)\). CITED · Maximal tripotents are the Shilov boundary. Recenter by a domain involution to match the differential at each point with a unique smooth parameter \(\xi(z)\).

PROVED · The mixed kernel derivative of Lemma 2.1 is invertible, so differentiating the holomorphic correction forces \(\xi\) antiholomorphic. CHECKED · Maximal tripotents have constant squared norm in the origin metric. Applying the ordinary Laplacian to that norm forces all derivatives of the antiholomorphic map to vanish. On the unit disc the formula reduces, up to a constant, to \(2\log(|1-z\bar\xi|^2/(1-|z|^2))\), with squared norm two.

## Limits

Use standard coordinates or track the kernel Jacobian. This argument needs boundary nondegeneracy of the mixed derivative, beyond positivity on the diagonal. I did not rederive the full Jordan triple calculus or the converse on every factor.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED · No direct use seen. The positive Wilson density does not provide this homogeneous complex domain or a potential of constant gradient length.
