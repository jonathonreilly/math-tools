---
name: Two parity tests for smoothing coordinates
does: Use two nonexpanding integer maps to force the types of moves on shortest diagram paths.
use_when: Several moves have the same scalar cost but create different adjacent pairs of labels.
kind: comparison
field: Knot diagrams
status: proved
checked: Codex checked the local cases in Figure 1, the rank loss and the simultaneous sharpness argument.
source: [Isometric retracts and geodesics in Reidemeister graphs](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.76/reidemeister-graphs.pdf) · §2 equation (2), §3 Lemmas 3.1–3.2 and Figure 1, §4.4 pp. 9–10
found: 2026-12-29
---

## Statement

PROVED. Orient a planar or spherical knot diagram. At each crossing take the oriented smoothing, with linking number $\lambda$ and individual knots $J_1,J_2$ obtained by deleting the other component. For finitely many odd primes set $A_p=\min_i(\dim_{\mathbf F_p}\mathrm{Fox}_p(J_i)-1)$, where the two undercolours sum to twice the overcolour. Write $A=(A_p)_p$. For each $(A,\lambda)\ne(0,0)$ optionally prescribe **one** crossing sign and one signed coordinate vector $\pm e_i$. Sum matching vectors separately over $\lambda\equiv\eta\bmod2$ to obtain $J_\eta$. Each $(\mathrm{writhe},J_\eta)$ is 1-Lipschitz in $\ell^1$ per Reidemeister move. If a path of length $d$ achieves endpoint norm $d$ in both tests, every shortest path is monotone in each coordinate of both, has exactly $|\Delta\mathrm{writhe}|$ type I moves and no unmatched type II.

## Why it works

CITED smoothing changes in (2). Type I splits off a trivial circle at zero linking. Type II creates opposite signs with identical $A$ since a mixed switch disappears on deletion. Linking levels coincide for unmatched II and are consecutive for matched II. In III only the top–bottom crossing can change, by one linking level.

CHECKED. In Figure 1 the two smoothed arcs belong to different components. The middle strand lies in one, hence only one of the two switches is a self-switch. With the alternating boundary-colour equation in force each crossing imposes one more equality, so the nullity changes by at most one. Thus $\|\Delta A\|_\infty\le1$. Each parity sees at most one hit, even when $A$ jumps. Unmatched II is invisible to one test. Equality in the sum of coordinate triangle inequalities proves the assertion.

## Limits

The colouring bound helps separate modules. Prescribing two signs at one level could charge an unmatched II twice. Constructing an isometric section still requires actual paths and both tests to be sharp. I did not audit all braid modules.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED, no use seen. Saturation in an integer path metric gives no probability bound for the continuum of plaquette variables.
