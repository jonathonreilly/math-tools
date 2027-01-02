---
name: Uncrossing cheap cuts to isolate a unit charge
does: Reduce a signed integer source of positive total charge to one positive site without increasing a dual quadratic cost.
use_when: Cancellation helps mixed charges and one must retain a source at a single site.
kind: comparison
field: Magnetic Ginzburg–Landau theory
status: proved
checked: CHECKED the finite uncrossing, threshold passage and dual normalization by hand.
source: https://arxiv.org/pdf/2612.37158v1 Definitions 3.1–3.3 and Thm. 4.1, pp. 18–19 and 22–28
found: 2026-12-28
---

## Statement

PROVED. Let $\rho\ge0$ be bounded continuous on $\mathbb R^2$ with finite zero set $Z$. Test with real compactly supported Lipschitz $v$ constant near each zero. Put
$$\|v\|_\rho^2=\int(v^2+\rho^{-2}|\nabla v|^2),\qquad
M(d)=\sup_v\left(2\pi\sum_{z\in Z}d_zv(z)-\tfrac12\|v\|_\rho^2\right).$$
For integer $d_z$ with sum at least one there exists $z_0$ with $d_{z_0}>0$ and $M(e_{z_0})\le M(d)$, where $e_z$ is a single unit charge.

## Why it works

CHECKED. If $M(d)<\infty$, optimize in the scale of $v$. The source has Riesz representative $u$ in the completion with $\|u\|_\rho^2=2M(d)$. Set $T(v)=\int(|uv|+\rho^{-2}|\nabla u||\nabla v|)$, between the absolute source and $\|u\|_\rho\|v\|_\rho$. Minimize it by infimum over $0\le v\le1$ with trace $1_S$ on $Z$, calling the value $c(S)$. A cut below $2\pi$ has zero net charge. Positive and negative parts of the difference of two tests give
$$c(A\setminus B)+c(B\setminus A)\le c(A)+c(B).$$
If cheap cuts covered the positive sites, replace one of each overlapping pair by a cheap difference. This preserves the union and decreases total cardinality. Disjoint neutral cuts cannot cover all positives. Thus some positive site lies in no cheap cut.

For $0\le v\le1$ equal to one there, average $\min(1,(v-t)_+/\epsilon)$ over $0<t<1-\epsilon$. Integrated cost is at most $T(v)$, and only $|Z|\epsilon$ of thresholds can give a nonbinary trace. Hence $T(v)\ge2\pi$. Scale and clip $|v|$ to deduce $2\pi|v(z_0)|\le T(v)$, then maximize the quadratic.

## Limits

Fractional charges lose the threshold, and finite traces matter in the averaging step. I did not check the full vortex approximation or uniqueness argument.

## Tried on

- Yang–Mills mass gap (2026-12-28) — ARGUED. A center-flux cut would need an analogous bound and a positive source. Mod-two labels do not by themselves give the signed-charge statement or a bound on the sum over sectors. No direct pressure estimate seen.
