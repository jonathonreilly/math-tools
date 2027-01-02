---
name: Loss of projected weight in a corrected twist
does: Diagnose when optimizing the energy of a twist destroys its component in the sector being tested.
use_when: Curvature is small and an undressed Fourier probe has substantial norm.
kind: counterexample
field: Quantum lattice systems
status: proved
checked: CHECKED by Codex · checked the projection bound and diagonalized the tagged path and shift separately
source: https://hexagonmath.org/2612.09607v1 · Twist Curvature, dressed twist theorem, and Counterexamples, contiguous-block rings
found: 2026-12-29
---

## Statement

PROVED. Use a finite connected graph with hopping form \(\sum_e t_e|z_v-z_u|^2+\sum_v D_v|z_v|^2\) with positive edge weights and real potentials. Suppose \(S_N,\ N>1\), acts preserving the graph and weights and permutes label coordinates \(x_i\) modulo \(L\ge2\) and their real edge lifts \(d_i\equiv x_i(v)-x_i(u)\pmod L\) equivariantly (sign reversed on edge reversal). Let \(p>0\) be the unit ground state. Twist each \(z_v\) in the edge term by \(e^{iad_i}\), and denote the lowest energy by \(E_i(a)\). Let \(f_i\) minimize \(\sum t_ep_up_v(d_i+f_i(v)-f_i(u))^2\) with zero \(p^2\)-mean. For \(k=2\pi/L\), project \(p e^{ik(x_i+f_i)}\) off the invariant vectors, calling its squared norm \(w\) and the uncorrected value \(w_0\). For a nonempty standard representation sector with bottom excitation \(\Delta\),
\[
 w\Delta\le k^2 E_i''(0)/2,\qquad \sqrt w\ge\sqrt{w_0}-k\|pf_i\|_2 .
\]

## Why it works

CHECKED. The ground-state transform gives conductances \(t_ep_up_v\). Differentiating at a simple ground state gives twice the minimized energy as curvature. The labeled family is a quotient of the permutation representation. Subtracting its average leaves only standard type. Use \(|e^{ix}-1|\le |x|\) on edges and then on the change of vector.

For a direct test take \(N=L\ge3\), states \((h,p')\in\mathbb Z_L\times S_N\) and \(x_i=h+p'(i)\). Use adjacent seat swaps along a path at rate \(J>0\), and cyclic shifts of \(h\) at rate \(v>0\) in each direction. Use actual seat changes and unit shift as lifts. The correction \(-p'(i)+(N-1)/2\) cancels every swap, leaving \(w=0,\ w_0=1\). The shift dispersion gives curvature \(2v\). On functions of the tagged seat the path gap is \(2J(1-\cos(\pi/N))\), independent of \(v\).

## Limits

This is an upper bound on a sector gap. The example uses a collective move. I did not check the more local variants or the separate Bose–Hubbard certificate.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED · As a falsifier for a Wilson twist probe, project the corrected vector onto the intended physical sector before comparing curvatures. A gauge transformation that removes the entire component kills the test. No transfer established.
