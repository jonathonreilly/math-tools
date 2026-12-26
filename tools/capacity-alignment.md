---
name: Alignment through a positive equilibrium potential
does: Convert a conditional norm deficit and a matching large deviation cost into a single global direction.
use_when: A vector field avoids an obstacle on several islands but the ambient domain connects them.
kind: rigidity
field: Gaussian free fields
status: proved
checked: Codex checked the equality case, strict separation and cost normalization
source: https://hexagonmath.org/2612.08040v1 §§2–5, especially The vector capacity problem and Conditioning and macroscopic alignment
found: 2026-12-26
---

## Statement

**PROVED** (extracted implication). On \(\Lambda=(-1/2,1/2)^2\) let \(D\Subset\Lambda\) be open with smooth boundary and \(0\in D\). Minimize \(\frac12\int|\nabla h|^2\) in \(H_0^1(\Lambda)\) subject to \(h\ge1\) a.e. on \(D\), obtaining \(h_D\) and cost \(C\). Suppose \(X_n\) in \(L^2(\Lambda;\mathbb R^m)\), \(m\ge2\), satisfies the closed-set large deviation upper bound at speed \(s_n\to\infty\) with good rate \(I(f)=\int|\nabla f|^2/(4\pi)\) on \(H_0^1\), infinite otherwise. Assume events \(A_n\) of positive probability with
\[
 \liminf s_n^{-1}\log P(A_n)\ge-2C/\pi,\qquad
 \mathbb E[\int_D(2-|X_n|)_+^2\mid A_n]\to0 .
\]
Then the log probability divided by \(s_n\) tends to \(-2C/\pi\), and conditionally the \(L^2\) distance to \(\{2h_De:|e|=1\}\) tends to zero in probability. Under conditional rotational symmetry and nonzero \(\int X_n h_D\) a.s., its normalized direction is exactly uniform and realizes the nearest point.

## Why it works

**CHECKED** At zero deficit, \(|f|/2\) is admissible. Equality costs \(4(2C)/(4\pi)\) and forces \(|f|=2h_D\). On compact interior subsets \(h_D\) is bounded below by a positive constant, so \(v=f/(2h_D)\) has local Sobolev derivatives. The excess energy density is \(4h_D^2|\nabla v|^2\). Thus \(v\) is constant throughout the connected square. Compact rate sublevels and continuity of the deficit force strictly higher cost at fixed distance for sufficiently small deficit. Split on that deficit and divide the large deviation bound by the event probability.

## Limits

**CITED** The norm repulsion and lower probability bound for the discrete field enter from earlier work. **PROVED** §5 supplies the large deviation input at speed \(\log^2 n\), not rechecked here. The conditional deficit need only go to zero, so the whole error need not be exponentially small.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26). A covariant version requires a parallel direction at equality. In the adjoint of SU(2), two generic holonomies with distinct axes have no common fixed unit vector. This kills a universal equality ansatz. No pressure bound follows.
