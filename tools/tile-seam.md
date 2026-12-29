---
name: Hiding an entropy sector behind a periodic seam
does: Build pair interactions with trivial torus minimizers whose low-temperature order encodes plane tileability.
use_when: An inference from exact finite minimizers ignores extensive entropy at subextensive energy.
kind: counterexample
field: Statistical mechanics and computability
status: proved
checked: CHECKED by Codex on cell constraints, seam scaling and conditional bond sign
source: https://hexagonmath.org/2612.07439v1 §§2–4, cell construction, pressure and reference order
found: 2026-12-28
---

## Statement

PROVED. Start with any nonempty finite set of Wang tiles (matching edge colors, translations only). Take its product with a fixed aperiodic set that tiles the plane but has no doubly periodic tiling (CITED). Write $n\ge2$ for the resulting size. The following zero-field integer pair Ising energy on the square cell lattice has only two uniform minimizers on every rectangular torus of whole cells. On $L\times L$ cell tori at zero field, for $\beta\to\infty$, $\beta=o(L)$, the expected square of the mean of all spins tends to zero if the input tiles the plane and one otherwise.

In each cell use spins $r,f,s_t$ (one $s_t$ per tile), $n-2$ copies $d_j$, and $n$ pairs $u_i,v_i$. Add
\[
 U=(\sum_t(r-s_t)-(r-f))^2+\sum_j(d_j-f)^2+\sum_i(u_i+v_i-r-f)^2.
\]
For each east or north neighbor add $(r_x-r_y)^2+\|V_{x,a}-V_{y,a'}\|^2$, with facing sides $a,a'$ and $V_a(c)=\sum_{t:a(t)=c}(r-s_t)$. Keep multiplicities.

## Why it works

If $f=r$, zero cost forces a blank uniform cell. Otherwise one tile spin opposes $r$ and the free opposite pairs give $2^n$ choices with total spin zero. Matching propagates sector and reference sign. A plane tiling costs only $O(L)$ at the seam, losing $O(\beta L)$ against order $L^2$ entropy. Compactness and upper semicontinuity of entropy select a zero-energy law of maximal entropy, which must be tiled when tilings exist. Otherwise cells become blank in density.

Conditioning on all signs relative to $r$ makes the reference interaction ferromagnetic with coupling $2(1+A_x\cdot A_y)\ge2$, $A=V/r\ge0$. A minimal separating cut of disagreeing edges has at most three dual cycles. Their mod-two homology sums to zero with no proper nonempty zero subsum in dimension two. At length $\ell<L$ a single cycle surrounds one specified site. For $\ell\ge L$ the starting vertices cost at most $L^6$. Counting lengths and flipping one side bounds pair disagreement by $C\sum_\ell\ell^8 4^\ell e^{-4\beta\ell}$, uniformly for large $\beta$.

## Limits

CHECKED the two sectors, the scale comparison and the conditional coupling algebra. The cut bound explains why a density of blank cells alone would be insufficient. I did not reconstruct the undecidability input or audit every thermodynamic limit. The interaction range and period vary with the input.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, useful as a falsifier only. Any claim of small pressure defect from the number of exact periodic vacua must also control near-minimizers of diverging entropy. This gadget tests that inference outside Wilson theory and does not refute a Wilson-specific estimate.
