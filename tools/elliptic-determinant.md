---
name: Translation test for natural determinants
does: Force the degree and moving part of a functorially assigned line bundle on a marked elliptic component.
use_when: A putative destabilizing object varies canonically with an unordered attaching divisor.
kind: rigidity
field: Algebraic geometry
status: proved
checked: Codex checked the isogeny argument including inseparable degrees
source: https://arxiv.org/pdf/2612.40220v1 §4 Lemma 4.1 p. 5, Propositions 4.4–4.5 pp. 7–8
found: 2026-12-26
---

## Statement

PROVED · In the paper's even genus \(g\ge10\) specialization over an algebraically closed field, take a general elliptic curve \(E\), \(g\) general unordered points with sum divisor \(\Gamma\), and embed by \(H=\mathcal O_E(\Gamma)\). Attach a general rational normal curve of degree \(g-2\) through them in their hyperplane. A rational assignment to this union of a class in \(\mathrm{Pic}^d E\), compatible with isomorphisms, satisfies
\[
g\mid d,\qquad L=H^{\otimes d/g}\otimes\epsilon_E,\quad \epsilon_E\in\mathrm{Pic}^0 E
\]
with \(\epsilon_E\) independent of the markings and attachment.

## Why it works

For fixed ordered points the attachment varies in rational \(M_{0,g}\), so its map to the Picard variety is constant. Descend by symmetry and then through the Abel map, whose fibers are projective spaces. The resulting map of smooth complete curves extends and is a translation plus an endomorphism \(u\) after choosing an origin. Moving all points by \(t\) gives \(u[g]=[d]\).

CHECKED · For \(d\ne0\), multiplicativity of the full degree gives \(g^2\deg u=d^2\), hence divisibility even in positive characteristic. Surjectivity cancels \([g]\), also when \(d=0\). To exclude a candidate determinant, vary part of the divisor while the possible determinants of a limiting semistable bundle move at different integer rates. A finite set of offsets cannot repair that mismatch.

## Limits

An arbitrary choice of an equal-slope subbundle need not be rational or symmetric. The argument needs a canonical object or a separately justified descent. I did not check every modification or the separate binary-curve calculation.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED · No use seen. The Picard variety and moving attaching divisor have no identified analogue for the transfer trace.
