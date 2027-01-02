---
name: Brouwer degree from heavy flats
does: Count signed solutions to a slab moment equation by an Euler characteristic of its normal configuration.
use_when: Widths can separate into many scales and the total derivative on each separated prefix has a rank limit.
kind: local-to-global
field: Convex geometry and degree theory
status: proved
checked: CHECKED by hand the prefix scaling and degree sign in dimension two. General smoothing and Morse argument not independently verified.
source: https://hexagonmath.org/2612.09465v1 Thm 4, (10)–(11), pp. 8–10
found: 2026-12-29
---

## Statement

PROVED. Take \(k\) distinct unoriented lines spanning \(\mathbb R^n,\ n\ge2\), with unit vectors \(v_i\), positive probabilities \(P_i\) summing to one, and \(\alpha>0\). Put \(K(z)=\{x:|\langle x,v_i\rangle|\le e^{z_i}\}\). For \(m=1\) use \(A X=x\), for \(m=2\) use \(A X=x_1-x_2\). Set \(q=mn+\alpha\), \(M=\int_{K(z)^m}|AX|^\alpha dX\), \(\Phi=\log M-q P\cdot z\) on \(W=\{\sum z_i=0\}\). For each nonzero proper span \(E\) of listed lines require \(qP(E)\ne m\dim E\), counting all lines in \(E\). Order the spans with \(qP(E)>m\dim E\) by inclusion. On every sufficiently large centered ball in \(W\),
\[
 \deg(-\nabla_W\Phi, B,0)=1-\sum_{j\ge1}(-1)^{j-1}\#\{\text{strict chains of }j\text{ such spans}\}.
\]
Nonzero degree forces a solution. Its magnitude bounds the count below if all zeros are nondegenerate.

## Why it works

PROVED. Sort widths increasingly. Across a diverging log gap the narrow prefix \(S\) forces a thin body in its span \(E\). Its transverse fibers are squeezed between \(1\pm O(\text{width ratio})\) dilates of the central fiber. For \(d=\dim E<n\), differentiating all prefix widths contributes \(md\) in the limit by divergence in each thin factor. For \(d=n\) the others become redundant and the limit is \(q\). A skipped line in \(E\) becomes redundant, excluding escape of positive-mass solutions.

Interpolate the resulting excesses linearly on ordering cones along rays \(-1_S+|S|\mathbf1/k\). After a small perturbation off subset ties, common face pairings permit smoothing. Subtracting a radial quadratic from the homogeneous extension gives outer negative-gradient degree one. The intervening critical points count the Euler characteristic of its positive spherical region. Drop negative vertices in each simplex and close subsets under span to get exactly the stated poset.

CHECKED. For two orthogonal lines in the plane, the prefix exponent is \(m\) by direct rescaling and dominated convergence on the unit box. When both lines are heavy, the negative derivative changes from positive to negative, giving \(1-2=-1\).

## Limits

Resonant flats require another argument. Zero degree does not imply nonexistence. The unrestricted nonsymmetric problem uses a different homotopy.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED, no direct use. A signed count of stationary configurations gives neither a Gibbs weight nor an excitation bound.
