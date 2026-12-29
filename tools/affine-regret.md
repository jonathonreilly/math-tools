---
name: Sharp dimension bound for a moving linear objective
does: Choose k feasible decisions giving uniform regret at most the endpoint range divided by twice k squared.
use_when: A continuum of LP objectives runs along one segment and one affine decision space must serve them all.
kind: bound
field: Parametric optimization
status: proved
checked: CHECKED by Codex via the two-endpoint minimax dual and simplex diagonal dominance.
source: https://doi.org/10.5281/zenodo.25650758 Thm 3.1, pp. 15–17
found: 2026-12-26
---

## Statement

**PROVED.** For a nonempty compact polytope $K$, $c_t=c_0+t b$, $0\le t\le1$, let $v(t)=\min_K c_t\cdot x$ and $W=\max_{t=0,1}(\max_K c_t\cdot x-v(t))$. For any integer $k\ge1$ there are $k$ points in $K$ with
$$
\max_{0\le t\le1}\left(\min_{1\le j\le k}c_t\cdot x_j-v(t)\right)\le W/(2k^2).
$$
The constant is sharp even when the decision can be any feasible point of a fixed affine space of dimension at most $k-1$.

## Why it works

**PROVED.** If $W=0$ take any point. Otherwise set $s=\max_K b\cdot x$. For $i=0,\dots,k$ maximize $v(t)-st-W(t-2i/k)^2$ to find $t_i$. The supporting slopes $p_i=s+2W(t_i-2i/k)$ decrease, and the endpoints are 0 and 1 because slopes of feasible lines lie in $[s-2W,s]$. Thus
$$
\Delta t+ (p_i-p_{i+1})/(2W)=2/k.
$$
The two supporting lines bound the height above the chord by $\Delta t(p_i-p_{i+1})/4\le W/(2k^2)$.

**CHECKED.** Minimizing worst endpoint regret on each nonempty interval is a two-row game. Mixing the endpoints gives exactly $v(t)$ minus the chord, and convex regret controls the interior. For sharpness use a simplex on $k+1$ costs $(i/k)^2-2ti/k$, $0\le i\le k$. Here $W=1$. At $t=i/k$ smaller regret forces mass above $1/2$ at $i$. The selected rows are strictly diagonally dominant, so their affine dimension is $k$.

## Limits

The chord estimate has a CITED predecessor. The decision recovery and lower bound for arbitrary affine sections are the useful pair. No curved objective path or varying feasible set is covered. I did not verify the complexity reductions in later sections.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, failed for direct variational pressure compression. Even if a finite variational model is used, its extensive endpoint range would make the number of representatives grow like the square root of volume. Test the range after a common bulk subtraction, which alone leaves $W$ unchanged.
