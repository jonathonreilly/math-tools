---
name: Finite atomic test for the centered maximal constant
does: Reduce the full centered Euclidean weak constant to a specified finite number of atoms.
use_when: One needs a dimension-uniform bound without a union bound over a continuum of observing balls.
kind: local-to-global
field: Harmonic analysis
status: proved
checked: CHECKED by Codex for the sample threshold, twice-counted cubes and constant 64
source: https://hexagonmath.org/2612.08350v1 · §3, finite-test theorem following the atomic estimate
found: 2026-12-26
---

## Statement

PROVED. Let $M\mu(x)=\sup_{r>0}\mu(B(x,r))/|B(x,r)|$ for open centered Euclidean balls in dimension $d\ge1$. Write W for the supremum of $\lambda|\{M\mu>\lambda\}|/\|\mu\|$ over positive finite nonzero densities and $\lambda>0$, and $W_J$ for the same supremum over measures on at most J points. For integer $m\ge1$, set $L=4d^{5/2}$, $A=L^{1/m}$, $R=4\sqrt d\,A$, $J=\lceil16R^d\rceil$. Then
$$W_J\le W\le2e^2+64mW_J.$$

## Why it works

For radii in [1,A], localize to a ball of radius R whose center is uniform within R of the observer. Slicing bounds each witness point's miss probability by 1/4. With probability at least half the localized mass still succeeds at half level. If the local total is below $\lambda |B_R|$, each such witness has relative probability above $1/(2R^d)$. CHECKED. Its count among J independent samples has mean above 8, so half the mass survives with probability at least half by Chebyshev. The larger-total case is trivial by volume. Integrate over observers and centers to obtain $16 W_J$ per radius band.

Group m bands. Discard $(1+1/d)$ dilates of maximal dyadic cubes of mean above $\lambda/(2e)$ at cost $2e^2$. At a successful radius w outside, cubes of sides in $(w/(2d\sqrt d),2dw)$ must supply over half the mass. Parents of smaller cubes lie in the enlarged ball with mean at most $\lambda/(2e)$. Larger cubes cannot reach the observer's ball. CHECKED. For w in $[L^j,L^{j+1})$ the side range has ratio $L^2$ with strict ends. Each cube enters at most twice. The half level and overlap multiply 16 by four. Smoothing atoms preserves strict witnesses in the limit.

## Limits

Only centered balls are covered. J grows rapidly. I did not check the separate $N^{2/d}$ estimate for N atoms.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No scale-independent application to growing lattice dimension.
- Dimension-free weak (1,1) bound for centered balls (2026-12-26) · The paper reduces the question to uniformity at up to $\lceil d^{(1/2+\epsilon)d}\rceil$ atoms for fixed ε>0. A bound just for $C^d$ atoms falls short.
