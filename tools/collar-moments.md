---
name: Maximal moments with an independent collar
does: Bootstraps a second-moment estimate to all finite moments for maxima over exterior completions.
use_when: Rare annular events permit large child contributions, with only boundedly many overlap classes.
kind: multiscale
field: Planar percolation
status: proved
checked: Codex — checked the one-large-term split and the fourth-moment recursion
source: https://hexagonmath.org/2612.08325v1 §§4–6, subdivision, higher moments and mean-square upgrade
found: 2026-12-26
---

## Statement

PROVED argument in abstract form. At each node of a finite subdivision take a nonnegative random maximum \(M\) and deterministic scale \(w\ge0\). Suppose \(\mathbb E M^2\le C_2w^2\) at all nodes. Thus \(w=0\) forces \(M=0\) almost surely. Fix \(p=4,8,\ldots\) and suppose the \(p/2\) bound with constant \(C_{p/2}\) is known. At every leaf require \(\mathbb E M^p\le C_{\rm leaf}w^p\) for a common constant. For every other node suppose
\[
 M\le\sum_{i=1}^m1_{A_i}M_i,\qquad m\le m_0,\quad \sum_i w_i^2=w^2 .
\]
Partition children into at most \(L\ge1\) classes. Within each class distinct maxima are pairwise independent. Each \(A_i\) is independent of its own \(M_i\) and \(\Pr(A_i)\le\eta\). If \(\gamma=L^{p-1}2^p\eta<1\) then \(\mathbb E M^p\le C_p w^p\) independently of depth, with \(C_p\) the larger of the leaf constant and \(L^{p-1}(2m_0^2)^p C_{p/2}^2/(1-\gamma)\). The subdivision can change with the exponent.

## Why it works

CHECKED. In a class put \(u_i=1_{A_i}M_i\). Either the sum is at most twice its maximum or the largest two terms have product at least the squared sum divided by \(2m_0^2\). Bound the pure powers using the rare event. Drop both indicators on mixed products and factor their \(p/2\) moments. Convexity across classes costs \(L^{p-1}\). Use \(\sum w_i^p\le w^p\) and \((\sum w_i^{p/2})^2\le w^p\). Absorb the pure term by induction.

PROVED application. Two added fan vertices close good rim excursions into a finite list of spheres. A CITED orthogonality identity pays for their second moment. An independent bad collar costs at most half the sum of child second moments. The fourth moment then gives uniform integrability for the squared macroscopic excess.

## Limits

The events need not be mutually independent. Uniformly bounded conditional mixed moments can replace factorization with adjusted constants. I did not verify the cited crossing estimates or all fan topology.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, worth testing. Use separated interiors given a shared collar and an integrated squared boundary response. For \(p=4\) first bound \(\mathbb E[1_A M_i^4]/\mathbb E M_i^4\) strictly below \(1/(16L^3)\) across cutoffs. A small unweighted event probability does not suffice. The base second moment and an SU(2)-specific rare event are missing.
- Planar percolation universality (2026-12-26) — ARGUED. For nonperiodic meshes test for a replacement for the stationary quadratic excess before trying to identify a single chart.
