---
name: Lifting cube-face symmetries to triangular shears
does: Realize marginal automorphisms on a joint cover by transformations of uniformly bounded nilpotence class.
use_when: Many coupled nilsystems have separate face symmetries and recurrence must be independent of dimension.
kind: algebraic
field: Ergodic theory
status: proved
checked: Codex checked the top-corner subtraction, weighted degree argument and a torus obstruction by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Monochromatic-finite-sums-and-products-in-the-positive-integers-September-23-2026/paper.pdf (§7, face lift and shear group) https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Monochromatic-finite-sums-and-products-in-the-positive-integers-September-23-2026/build/sections/07_cube_limits.tex#L544-L755
found: 2026-12-28
---

## Statement

PROVED. Let \(K=K'\times K''\) be connected simply connected nilpotent with product lattice \(\Lambda\), and \(\pi\) first projection. Let \(H=H_0=H_1\supseteq\cdots\supseteq H_{s+1}=1\) be connected rational subgroups, \(s\ge1\), with \([H_i,H_j]\subset H_{i+j}\) (later groups trivial). Rationality is in lattice log coordinates. For subsets \(D\subseteq[q]\), put a common \(g\in H_{|D|}\) at vertices containing \(D\), identity elsewhere. These arrays generate \(C^q\).

Fix \(h\in K\), rational \(\sigma\in K\), and an automorphism \(S\) of \(K'\) preserving \(\Lambda'\). For each \(1\le q\le s+1\) require that applying \(S\) on any one upper coordinate face preserves setwise the projected arrays
\(\{(\pi(hz_v\sigma\Lambda))_v:z\in C^q\}\).
Then on \(\mathfrak h=\log H\) there is a polynomial bijection \(T\) satisfying
\[
\pi(h\exp(Tu)\sigma\Lambda)=S\pi(h\exp u\,\sigma\Lambda).
\]
In coordinates adapted to the filtration, weight \(j\) means a complement of level \(j+1\) in level \(j\). Each weight-\(j\) displacement has weighted degree \(<j\). Arbitrarily many such lifts in the same coordinates generate a group of class at most \(s\).

## Why it works

Write \(J=\pi H\). Match the base point by \(c\in J\) and lift paths in the compact rational orbit. The marginal action on \(J\) becomes \(y\mapsto c\Phi(y)\) with \(\Phi\) an automorphism. Put \(\exp(tU)\), \(U\in\log\pi H_i\), on the face fixing the first \(i\) bits of an \((i+1)\)-cube. Apply the action on the last face. Rational cube orbits allow path lifting from \(t=0\).

CHECKED. Remove the constant \(c\)-face on the left, then divide on the left by the original array. Only the top corner remains, \(\exp(-tU)\Phi(\exp(tU))\). Collecting generators in increasing face size puts it in \(\pi H_{i+1}\). Differentiation forces identity on each graded quotient. Every nonlinear BCH correction in \(\log(c\Phi(\exp Y))-Y=:D(Y)\) spends weight on a constant. For \(p=d\pi|_{\mathfrak h}\) choose a level-preserving linear section \(R\) by lifting a graded basis. Use \(T(u)=u+RD(pu)\). Pullback minus identity lowers weighted degree by at least one, so commutators of length \(s+1\) act trivially on all coordinates.

## Limits

A cover bijection need not descend or fix the other factor. Haar invariance alone fails. On the two-torus at step one the shear \((x,y)\mapsto(x+y,y)\) changes the alternating sum on a square with one edge \((0,1/3)\) by \((1/3,0)\) when applied on the transverse face. No check of the empirical cube law or the full recurrence argument here.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, failed for a direct lift. The lower central series of \(\mathfrak{su}(2)\) never drops. A finite jet truncation would need bounds independent of truncation order, whereas the class here grows with the filtration length.
