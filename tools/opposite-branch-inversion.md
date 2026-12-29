---
name: Two-scale inversion from opposite curvatures
does: Recover a scale and a shape parameter from two secant slopes even with separate unknown offsets.
use_when: The branches share a moving initial tangent and bend in opposite directions.
kind: rigidity
field: Inverse problems in quantum gases
status: proved
checked: Codex checked the abstract range proof and error corners, without the gas sign certificates
source: https://hexagonmath.org/pdf/2612.08009v1 §6, Theorems 6.1 and 6.3 and Corollary 6.4, pp. 18–20
found: 2026-12-26
---

## Statement

PROVED in the paper for the two Lieb branches. CHECKED abstract version. For \(S,j>0\) observe \(S B_i(D/S,j)+c_i\) through one secant slope on each of two arbitrary fixed intervals \([L_i,R_i]\), \(0\le L_i<R_i\). Suppose the \(B_i\) vanish at zero, are analytic on the open quadrant and have slopes in the first variable continuous jointly up to zero. At zero both slopes equal \(h(j)\) strictly increasing onto \((1,\infty)\). For positive argument the first slope strictly decreases to 1, the second strictly increases, and their argument derivatives have strict signs. Both slopes have strictly positive \(j\)-derivatives, with differentiation under the interval averages valid. Assume the secant functions analytic. Then the observed slopes \((a,b)\) give an analytic diffeomorphism from \((S,j)>0\) onto \(1<a<b\).

## Why it works

CHECKED. The averages of \(B_{i,x}(D/S,j)\) straddle \(h(j)\), with \(a_S>0>b_S,\ a_j,b_j>0\). For target \(a_0<b_0\) above 1, solve the first equation for the unique \(S(j)\) on \(j>h^{-1}(a_0)\). It decreases strictly and diverges at the lower endpoint. There the second slope tends to \(a_0\) by joint continuity. It increases along the level set and exceeds \(b_0\) at \(h^{-1}(b_0)\). This brackets the inverse. For a rectangular uncertainty set contained in the image, \(S\) is smallest at low \(a\), high \(b\), largest at the opposite corner. The extrema of \(j\) use both low and both high by inversion of the signed Jacobian.

## Limits

Near the diagonal the inverse need not be uniformly stable. For the gas, \(S=mg^2/\hbar^2,\ j=\hbar J/S\). PROVED slope signs via response coordinates and mixed derivatives in Theorems 3.5 and 4.5. The later two-particle-reading claim uses computer-assisted signs that I did not check.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED No direct use seen. Two box responses with the required opposite curvature and common tangent have not been established. Fitting two bare parameters would not control a trace tail.
