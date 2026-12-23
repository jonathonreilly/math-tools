---
name: Angular averaging of two lacunary products
does: Deletes one oscillatory product in averaged absolute error independent of both product lengths.
use_when: A bad set of slopes is arbitrary and loss proportional to the number of scales would swamp the estimate.
kind: multiscale
field: Geometric measure theory
status: proved
checked: CHECKED by Codex, energy exponent, separation and tail sum by hand
source: https://arxiv.org/pdf/2612.32861v1#page=25 (Proposition 4.1 and Lemma 4.2, pp. 25–30)
found: 2026-12-22
---

## Statement

PROVED. Write $e(x)=e^{2\pi ix}$. Fix $S=4^\sigma$, $\sigma$ a nonnegative integer. Let each $P_i$ be a finite product $\prod_{j\ge0}(1+r_{ij}\cos(2\pi S4^jx))$ with $0\le r_{ij}\le1$ (allow zeros). For $h$ smooth supported on a fixed compact rectangle inside $(0,\infty)^2$, $a,b$ real, $|b|\le S/3$,
$$\int\left|\int h(t,x)e((a+bt)x)P_1(x)(P_2(tx)-1)\,dx\right|dt
\le C_h\,\log(2+S)/S.$$
Only the rectangle and finitely many derivative bounds enter $C_h$.

## Why it works

PROVED. Telescope by last frequency $W$ of the second factor. The moving frequencies have size comparable to $W$. Integration by parts and coefficient mass on intervals give $O(1/S)$ per level. For the tail use $(x,y)=(x,tx)$, partition at mesh $1/V$ with $V\asymp\sqrt W$ a power of four. The low factors give cell weights with bounded total and squared sum $O(V^{\gamma-1})$, $\gamma=\log_4(3/2)$. In the Fourier transform of rescaled slope, only $|\eta|\asymp V$ is costly. Holding column $i$ fixed, consecutive row slopes differ by order $1/V$, so their sampled frequencies have constant separation. Apply local squared coefficient bounds once over rows and again over frequency to get $O(V^{2\gamma})$ for the summed squared norms after normalizing away the weights.

CHECKED. Each full digit contributes at most $1+2/4=3/2$ in squared mass by uniqueness of signed base-four digits. Cauchy–Schwarz gives $V^{(3\gamma-1)/2}$ and $(3/2)^3<4$. Sum the first estimate through $S^{4/(1-3\gamma)}$ and the geometric tail thereafter.

## Limits

No fixed-slope conclusion. Identical products at slope one can correlate strongly. I did not replay the Lean development or check the full frequency selection argument.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no direct use. A common Haar angle is not an independent dilation parameter. A resonant diagonal pair already defeats uniform pointwise deletion.
- Favard length (2026-12-22) — open for sharper logarithmic losses. Test whether the per-level bound can be summed without the transition logarithm.
