---
name: Exclusion by two incompatible exchange transports
does: Turn two routes implementing one label swap into an inverse-square lower bound on kinetic energy.
use_when: One exchange can be absorbed by internal antisymmetry but two exchanges have no common compensating state.
kind: decay-and-gaps
field: Mathematical physics
status: proved
checked: Codex checked the three-spin inequality, path scaling and spectator multiplicity by hand.
source: Hexagon 2612.05912v1 [§2, Lemma 2.1, pp. 4–5 and Lemma 3.1](https://hexagonmath.org/pdf/2612.05912v1#page=4)
found: 2026-12-22
---

## Statement

PROVED. Take a nearest-neighbor cube $B$ of side $s$ in $\mathbb Z^d$, $d\ge2$. At each ordered configuration $X$ of $m$ distinct holes put a vector in the tensor product of $\mathbb C^2$ spins at the other sites, optionally with a fixed spectator Hilbert factor. Require antisymmetry in the hole labels. Moving a hole into an adjacent spin site transports that spin back to the vacated site by $U_{X'X}$. Define
$$K_B(f)=\tfrac12\sum_{X\to X'}\|f(X')-U_{X'X}f(X)\|^2+
\sum_X b(X)\|f(X)\|^2,$$
where allowed moves are directed and $b(X)$ counts ordered attempted moves into another hole within $B$. No charge at the outer boundary. Then $K_B(f)\ge c_d\,m\,1_{m\ge2}s^{-2}\sum_X\|f(X)\|^2$ with $c_d>0$. Bounded-aspect rectangles allow aspect-dependent constants with $s$ the longest side.

## Why it works

Fix two holes. Exchange the tips $x,y$ through a common center $o$ using a third arm as temporary storage. Traversing $x\to z,y\to x,z\to y$ restores other spins except the transposition $T_{ow}$ at the first edge of the spare arm. Antisymmetry leaves $I+T_{ow}$. Repeat with a different spare arm $w'$.

CHECKED. The sum of three transpositions on three spins equals three times the symmetric projection minus three times the alternating one. The latter vanishes since $\wedge^3\mathbb C^2=0$. Hence $T_{ow}+T_{ow'}\ge-I$ and the sum of the two squared residuals dominates $2I$. A route costs its length $O(s)$ times edge energy. Use independent macroscopic tip boxes opposite along axis one and spare tips opposite along axis two, adjusting transverse coordinates first. A specified step fixes the stationary tip and $d-1$ transverse coordinates, costing $O(s^{1-2d})$ in probability. Scalar Poincaré spreads this positive-density control across $B^2$. Extend by zero at spectator holes, whose blocked costs pay for the extension. Summing over pairs charges each label $m-1$ times against $\binom m2$ copies of the norm.

## Limits

With spin dimension at least three an alternating tensor defeats the local inequality. Removing the blocked cost spoils the scalar extension. No verification of the Hubbard charge-sector reduction here.

## Tried on

- **Yang–Mills (2026-12-22)** ARGUED, priority test, pointwise version failed. Replace signed transpositions by relative holonomies of two block routes on the same excitation. Test the least eigenvalue of the sum of squared residuals on the entire retained fiber. Near-identity holonomies defeat a pointwise bound, and a common singlet defeats a test confined to adjoint axes. See the quantitative test in coverage. A Wilson application would need an averaged bound and control of route congestion at physical size.
