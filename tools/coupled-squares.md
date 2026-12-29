---
name: Retaining a shared positive form across nested lower bounds
does: Carries a positive remainder into the next comparison while reducing the cost of a difference vector.
use_when: Two quadratic tests share a positive piece and one has a stronger upper bound after adding it back.
kind: bound
field: Analytic number theory and sieve methods
status: proved
checked: CHECKED by Codex — derived the weighted square completion and checked the exact transition coefficient.
source: https://hexagonmath.org/2612.09623v1 §7, keeping lower squares and improving the prices
found: 2026-12-28
---

## Statement

PROVED. Use real symmetric forms on a common space, writing $A[v]=v^TAv$. On the current subspace suppose
$$ M\succeq B,\qquad R-M\succeq L-B,\qquad R+\tfrac12 M\preceq C.$$
Let $0<x<1$, $z>0$, $1/z'=(1-x)/z+2x/3$. For a previous form $B_0$, set $P=R-M+z(M-B_0)$ and $P'=R-M+z'(M-B)$. For $Z,W$ in the current subspace with $W$ in the next subspace and $Y=xZ+(1-x)W$,
$$P[Y]\ge z(B-B_0)[Y]+x(L-B)[Z]+(1-x)P'[W]-x(1-x)(C-\tfrac32 B)[Z-W].$$

## Why it works

CHECKED. Let $N=M-B$, $D=Z-W$. The cheapest weighted sum $zN[Y]+\tfrac32x(1-x)N[D]$ at $Y-xD=W$ is $(1/z+2x/(3(1-x)))^{-1}N[W]$ by completing a square in the seminorm. This equals $(1-x)z'N[W]$. Expand the $R-M$ form at the convex combination exactly. The price of $D$ becomes $R-M+\tfrac32 N=R+\tfrac12 M-\tfrac32 B$, which has the asserted upper bound. No simultaneous diagonalization is used.

## Limits

The same $M$ must work in both inequalities. In the paper it is assembled from positive matrices for extra arithmetic tests with prescribed initial rows. I did not verify the distribution theorems, the Fourier enclosures or the full price table. The final scalar margins alone were checked in Lean.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. Open. For a reflection-positive slab, test a common Gram contribution from a gauge-invariant boundary channel in two nested compressions. First check $R+M/2\preceq C$ and $R-M\succeq L-B$ on the same two-dimensional subspace. A negative minor or no improvement over the commuting sector kills that choice. The identity cannot create a nonabelian saving.
- Bounded gaps between primes (2026-12-28) — PROVED as a step in the source's triple-span argument. A further gain would require compatible arithmetic majorants and minorants.

CHECKED. A finite-dimensional test for the proposed application is exact. For free choice of the common form put $A=R-L$, $D_0=2(C-R)-B$. The admissible increments $N=M-B$ are precisely $0\preceq N\preceq A,D_0$. Both upper bounds must be positive semidefinite. Under that hypothesis a nonzero increment exists exactly when their ranges intersect nontrivially. Necessity follows by testing the kernels. For a common unit vector $v$, the largest possible coefficient of a rank-one increment $t vv^T$ is
$$t=\min\{(v^T A^+ v)^{-1},(v^T D_0^+v)^{-1}\},$$
with $+$ denoting inversion on the range and zero on the kernel. For $A$ this follows by Cauchy–Schwarz on $A^{1/2}x$ and $(A^+)^{1/2}v$, sharp at $x=A^+v$. Repeat for $D_0$.

For the two spin singlets $u,v$ in later-labels.md, taking $A=uu^T,D_0=vv^T$ fails despite overlap $1/2$. Their ranges have zero intersection. Even with $A=uu^T+\delta I$, $D_0=vv^T+\delta I$, $\delta>0$, every admissible $N$ has $\operatorname{tr}N\le4\delta$ on their plane. Indeed the two complementary projections have sum at least $I/2$ and each pairs with $N$ to at most $\delta$. This rules out a uniform gain from vanishing transverse slack. The actual slab must supply the two upper bounds, and the source's additional constraints on the common form must be checked if used.
