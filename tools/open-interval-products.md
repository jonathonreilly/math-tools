---
name: From two periodic representations to a bound on an open product
does: Transfer a strict pressure margin to varying tails and control an intervening region by sharing a state penalty across both incident kernels.
use_when: A signed periodic transfer is tractable in two gauges but the actual inserted word has long nonstationary intervals.
kind: bound
field: Statistical mechanics and operator theory
status: proved
checked: Codex checked the trace-root implication, strict numerical margin, telescoping and summability. The oscillator contour transformations and matrix positivity inputs were not independently derived.
source: 237.12 one-line comparison and homogeneous powers https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Uniform-marked-polygon-estimates-and-sharp-finite-bridge-moments-September-26-2026/build/sections/magnetic.tex#L518-L634 · 237.12 core and tail products https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Uniform-marked-polygon-estimates-and-sharp-finite-bridge-moments-September-26-2026/build/sections/magnetic.tex#L738-L810
found: 2026-12-22
---

## Statement

**PROVED** in the two-tilt calculation. **CHECKED** sufficient abstract form. Let \(T_-,T_+\) be fixed Hilbert–Schmidt operators. For each sign and every large integer \(m\) assume
\[
 A_m\,\mathrm{tr}(T_\pm^m)=B_m W_m,\quad A_m\ne0,\qquad
 \limsup_m m^{-1}\log|B_m W_m/A_m|<p.
\]
Consider a left tail, a core and a right tail of bounded operators on one Hilbert space. All individual tail factors have uniformly bounded norm. On each tail the factors converge in norm to its \(T_\pm\) uniformly with distance from both ends of that tail. All but a fixed number of core factors, after a product-preserving change of kernels, have a block of norm at most one from an empty subspace to the next empty subspace. Each of the other three blocks has norm at most \(Ce^{-c d_i}\), where \(d_i\ge0\) is depth from the nearer core boundary and at most \(C_0\) factors lie in each unit depth bin. The exceptional transformed factors have bounded norm. Then the norm of the product is at most \(C'e^{p(\ell_-+\ell_+)}\) for tail lengths \(\ell_\pm\) in factors. Any already extracted scalar must be restored separately.

## Why it works

**CHECKED** For a compact Hilbert–Schmidt operator the limsup root of the absolute power traces is its spectral radius. Two powers provide trace class for the inner spectrum. The largest-modulus eigenvalues carry positive algebraic multiplicities and admit arbitrarily large simultaneous near-returns of their phases to one. Thus a fixed \(q\) gives \(\|T_\pm^q\|<e^{pq}\) for both signs. Continuity transfers this strict inequality to whole interior blocks of length \(q\), with finitely many boundary and leftover factors. On the core multiply \(1+3Ce^{-c d_i}\).

**PROVED** For an outgoing penalty \(e^{-p_i(x)}\) in a kernel \(K_i(x,y)\), take \(p_i=0\) at the two interfaces and replace each kernel by
\[
 e^{(p_i(x)-p_{i+1}(y))/2}K_i(x,y).
\]
The penalty is shared by both endpoints and all interior multipliers telescope. This uses absolutely convergent composed kernels. It needs no bounded inverse of multiplication by a decaying function. In the source \(p_i\) is a small constant times depth times particle count. On the empty subspace an integer height makes a small residual linear tilt absorbable by its negative square.

**PROVED** Open the same residue sum with two current lines or leave the line with no original site poles closed. Take the background count to infinity at fixed period first. The one-line oscillator reflection changes the sign of each round trip. The determinant rates of the two representations are \(1/2\) and \(1/12\) per unit length, and the latter's remaining particle pressure costs at most \(8/\pi^2\). **CHECKED** The difference \(8/\pi^2-5/12<17/36<1/2\) leaves a fixed margin, so take \(p=S_0/2\) per cell of fixed length \(S_0\).

## Limits

There is no uniform \(q\) over a changing family from a radius bound alone. The nilpotent shift on \(m\) coordinates has zero power traces but norm one up to power \(m-1\). Arbitrarily switching between the two homogeneous operators is also unsafe. A continuum of heights can invalidate the unit bound on the empty block.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, untested. For a signed blocked expansion with a localized seam, check whether a separately normalized periodic expression has a strictly smaller pressure on the complement of the trial state. Reject if the block length or boundary norms diverge in physical units. The Wilson trace estimate needs multiplicity control even after a norm bound.
