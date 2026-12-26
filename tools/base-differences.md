---
name: Log concavity of differences of integral bases
does: Interpolate ordinary counts of pairs of bases along a root direction without copy multiplicities.
use_when: A translated intersection has slack in exchange directions but direct comparison of lattice slices is difficult.
kind: counting
field: Polymatroid geometry
status: proved
checked: CHECKED by Codex for the encoding, parallel-class sign and passage to interval support
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-FPRAS-for-Common-Integer-Polymatroid-Bases-with-Binary-Capacities-October-5-2026/polymatroid-fpras.pdf §§2–3, expansion matroid, rank penalties and root-direction log concavity
found: 2026-12-22
---

## Statement

PROVED · For $i=1,2$ take integer submodular functions $f_i$ on a common finite ground set $E$, $f_i(\varnothing)=0$. They need not be monotone. Define $B_i=\{x:x(A)\le f_i(A)\ \forall A,\ x(E)=f_i(E)\}$. For $d\in\mathbb Z^E,\ j\ne k$ let $y(t)$ count ordered integral $x_i\in B_i$ with $x_1-x_2=d+t(e_j-e_k)$. The set of integers where it is positive is an interval, possibly empty. For integers $a<t<b$ with positive endpoint counts,
$$
 y(t)^{b-a}\ge y(a)^{b-t}y(b)^{t-a}.
$$

## Why it works

PROVED · On any interval $[A,B]$ of width $M\ge2$, give $x_2$ a bounding integer box $[L,U]$ of widths $D_i\ge2$. Use coordinate pairs of capacity $D_i$, and one pair $p,q$ of capacity $M$, on total $\sum D_i+M$. Feed
$$
 w_2=U-b,\qquad w_1=L+a+d+(A+p)e_j+(-B+q)e_k
$$
into separate base penalties. Here $a,b$ denote count vectors. The sign parameter $H$ below is positive. Translate arguments and ranks by the same modular function so arguments are nonnegative and ranks increasing. For translated rank $r$ and argument $v$, set
$$
 m(v)=\min_S(r(S)+v(E\setminus S)),\qquad
 G(v)=\exp[-H(v(E)+r(E)-2m(v))].
$$
The penalty vanishes in the exponent exactly on bases.

CHECKED · In the copy matroid of rank $m$ contract the displayed copies. The two-addition ratio $G(v)G(v+e_i+e_j)/(G(v+e_i)G(v+e_j))$ is $e^{-2H}$ for parallel nonloops and one otherwise, using distinct spare copies. Thus the all-ones matrix minus the ratio matrix is positive semidefinite by parallel classes. Dual complements give removals. Disjoint factors combine by blocks in this difference. Apply [balanced summation](balanced-signature.md) to $a,b$. At $p=t-A,q=B-t$ each $x_2$ has one encoding. The two-removal determinant after increasing both retained coordinates by one yields adjacent log concavity. Interpolate the positive finite-$H$ sequence globally before sending $H$ to infinity.

## Limits

CHECKED · Adjacent inequalities on the limit alone allow a run of zeros separating two positive values. The result gives directional comparisons, not joint log concavity in all shifts. I did not verify the full geometric reduction or volume oracle.

## Tried on

- Yang–Mills (2026-12-22), ARGUED · No direct use. For spin couplings on a trivalent vertex, doubling spins makes the parity rule exclude alternate integer totals. Test for a skipped interior value before relying on interval interpolation.
- Discrete Brunn–Minkowski inequalities, ARGUED · Test translated intersections of other integral polytopes with sparse exchange directions.
