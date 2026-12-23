---
name: Path measures with separate occupation and endpoint budgets
does: Convert a local slope inequality into a path law that loses at most a prescribed mass.
use_when: Paths must stay in a compact set with no usable intrinsic Lipschitz distance.
kind: construction
field: Geometric measure theory
status: proved
checked: Codex checked the cone signs, compactness and neighbourhood argument
source: https://github.com/tmrajala/ai-mathematics/blob/69315f882a1ff2daba92c8aace17aeb3d2708719/linear-extension.tex §4, TeX lines 419–507
found: 2026-12-22
---

## Statement

PROVED. Let $K\subset W\subset\mathbb R^n$, $K$ compact, $W$ closed. Let $\alpha,\beta$ be finite positive measures on $K$, $a,b>0,\ \epsilon\ge0$. Suppose every Lipschitz $f:W\to[0,1]$ satisfies
$$
 \int f\,d\alpha\le\epsilon+\int_K(a\,\operatorname{lip}_a^W f+b f)\,d\beta ,
$$
where the slope is the limiting Lipschitz constant on shrinking relative balls (zero at isolated points). There is a finite measure $\eta$ on 1-Lipschitz paths in $K$ of finite duration $l\ge0$, constant thereafter, with start law at most $\alpha$, total mass at least $\alpha(K)-\epsilon$, end law at most $b\beta$, and $\int\int_0^l\delta_{\gamma(t)}dt\,d\eta\le a\beta$.

## Why it works

Separate the cone of (starts plus discarded mass, discarded amount, occupation, ends), allowing slack in the last three coordinates. Bounded occupation controls mean duration, giving tightness by compactness of bounded-duration paths. CHECKED. Separation gives a start reward $u\le1$ dominated on each path by its running cost $g$ plus terminal cost $h$, yet $\int u\,d\alpha>\epsilon+\int(ag+bh)\,d\beta$. Costs are continuous nonnegative and one can raise $g$ a little to make it strictly positive. Minimize the cost capped at one on shrinking closed neighbourhoods of $K$. Short straight segments control local slopes by $g$ on $K$, and immediate stopping bounds the test by $h$. Extend from smaller neighbourhoods. Compactness of nearly optimal paths gives lower limit at least $u$ on $K$, contradicting the test by Fatou.

## Limits

Zero durations are possible unless the endpoint constraints exclude them, for example by mutual singularity. I did not audit the later boundary-removal argument.

## Tried on

- Yang–Mills mass gap (2026-12-22) · ARGUED. No direct use seen. A discrete analogue for gauge-orbit paths would first require a uniform slope inequality on those orbits.
