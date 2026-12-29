---
name: Sharp progress bounds by clipping a lifted square walk
does: Turn continuous paths on a square with four rays into componentwise bounds at each depth.
use_when: The coordinate increments are bilinear and the extra rays increase only a single resource.
kind: bound
field: Martingale geometry
status: proved
checked: CHECKED by Codex by integrating on each ray and reversing edges.
source: https://github.com/diegoxfx/quantum-spin-preprints/blob/aa09278d736df9a3bc8766fed7d20906d8c2c20f/papers/qubit-exclusion/qubit-exclusion.pdf §4, Lemma 4.1 and Figure 1, pp. 6–7, application in §7
found: 2026-12-28
---

## Statement

PROVED. Start $U=V=0$ and $b=c=e=f=n$ for an integer $n\ge0$. Each step changes at most one of $U,V$. Stay in $[-1,0]^2$ together with rays $U>0,V=0$ or $U<-1,V=-1$ or $V>0,U=-1$ or $V<-1,U=0$. Update
\[
 (\Delta b,\Delta c,\Delta e,\Delta f)=((1+V)\Delta U,V\Delta U,-U\Delta V,-(1+U)\Delta V).
\]
At step $j\le4n$ all four entries are at least their values after $j$ decrements in cyclic order $b,e,c,f$, one per step. Equality is simultaneous on repeated traversals through $(-1,0),(-1,-1),(0,-1),(0,0)$.

## Why it works

CHECKED clipping both coordinates to the square removes exactly the nonnegative excesses $(U_+,(-1-U)_+,V_+,(-1-V)_+)$ in order $(b,c,e,f)$, by integration on each ray. Fix the update order and free every new coordinate in $[-1,0]$. Each final entry is separately affine in those choices, hence minimized at endpoints. Cancel retraced edges and stays. A walk on the cycle then goes forward at most $j$ steps or entirely backward, which adds resources.

## Limits

A minimum for each entry separately suffices. Simultaneous diagonal moves would invalidate cancellation. In the paper positive $ad$ selects the paths carrying mass to the last point. I did not audit the optimal operator tails.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED no use seen. The alternating square and coordinatewise monotonicity lack a known counterpart for Wilson blocking.
