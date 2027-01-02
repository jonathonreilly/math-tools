---
name: Uniform supporting lines from triangular rank losses
does: Control an infinite list of rank inequalities by a single approximate matrix presentation.
use_when: Errors grow with the iterate but the desired supporting lines have shrinking slopes.
kind: algebraic
field: Index coding and matrix rank
status: proved
checked: Codex checked the numerical alternative, iteration error and uniform division.
source: https://hexagonmath.org/2612.09428v1 §4 Uniform bound, lines 237–295, sum-boundary penalty at lines 811–840
found: 2026-12-29
---

## Statement

**PROVED.** Let E,Y,T,U,V,R,B be endomorphisms of a D-dimensional vector space over any field, D>0. Assume each equality holds up to rank ≤η in the difference, including each idempotence relation for E,Y. Require
\[
 TE=ET,\ TU=UT,\ U=U(I-E),\ VU=I-E,\ U=TR,\ T=UVT,
 \quad E-Y=BTE,\ EY=YE=Y,\ TY=0.
\]
With \(X=\mathrm{rank}\,E,\ Z=\mathrm{rank}\,Y\), for every integer n≥2,
\[
 \frac{2X}{n-1}-Z\le\frac{2D}{n(n-1)}+C\eta
\]
for an absolute C. The B equation can instead be \(X-\mathrm{rank}(TE)\le Z+\eta\).

## Why it works

**CHECKED.** Restrict E to the invariant kernel of \(E^2-E\), and extend by zero on a complement. This changes rank distance by ≤η. Block-diagonalize T relative to E by deleting two blocks controlled by the commutator. With \(r_i=\mathrm{rank}\,T^i\), the image equations give \(\mathrm{rank}(T^i U)=r_{i+1}+O(\eta)\). Moving U past i factors costs \(O(i\eta)\). The source equations now give \(r_i-r_{i+1}=\mathrm{rank}(T^i E)+O((i+1)\eta)\). The kernel in im E costs at most \(Z+O(\eta)\) per step. Sum to obtain \(nX-\binom n2 Z\le D+O(n^2\eta)\). Division absorbs the entire propagation cost.

## Limits

This is a rank-distance statement. The same conclusion with operator norm residuals is not justified. A uniform error proportional to a common optimization deficit permits one penalty multiplier for every n. I did not check the entire encoding of rates by sparse conflict graphs.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED · No present use. Small rank in a growing space may still contain the whole low-energy sector. A rank-one invariant vector already defeats a direct operator-norm inference.
