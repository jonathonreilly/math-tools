---
name: Tuning a geometric clock under countably many nonuniform bounds
does: Hits every small time to vanishing relative error while keeping each fixed family of constants bounded eventually.
use_when: Each geometric step works separately but its constants may vary discontinuously and the final clock must approximate a continuum.
kind: multiscale
field: Random operators
status: proved
checked: CHECKED by the reader for the category argument, rounding error and order of choices.
source: https://github.com/shok-ing/anderson-3d-lean/blob/c9325291dd4e1bba1dffe10f2d530322be3e88a5/diffusion/paper/main.pdf §3 Lemmas 3.1–3.2 and §3.3 pp. 15–16
found: 2026-12-26
---

## Statement

PROVED. Let $0<\alpha<\beta<1$, $V=(\alpha,\beta)$, $Q\subset V$ nonmeagre in every nonempty open subinterval. For arbitrary $f_i:Q\to\mathbb N$, $i\ge1$, there is a meagre $Z\subset V$ such that given $q_*\in V\setminus Z$ and $\sigma>0$ there exist $q_n\in Q$ tending to $q_*$ and integers $m_n\to\infty$ with each $f_i(q_n)$ eventually bounded. For any $\epsilon>0$ and all sufficiently small $s>0$ some $n$ satisfies
\[
\left|\frac{\sigma^2 q_n^{m_n}}{(1-q_n^{m_n})s}-1\right|<\epsilon.
\]
One may choose $q_*$ outside any additional countable exceptional set.

## Why it works

CHECKED. In every interval one sublevel set of $f_1$ is nonmeagre. Remove the union of rational intervals in which this sublevel is meagre. Its closed relative complement contains an open interval on which the sublevel is everywhere nonmeagre. Take a maximal disjoint family of such intervals, then iterate inside each, restricting to the previous good set before bounding the next function. Off the union of the exceptional nowhere dense sets, the nested good sets are dense near $q_*$.

At precision $1/i$ set $h=s/(\sigma^2+s)$, round $\log h/\log q_*$ to $m$ and approximate $h^{1/m}$ within $m^{-2}$ from the $i$th good set. This gives $q^m/h=1+O(1/m)$, with $m\asymp|\log s|$. Use finite geometric nets of ratio $1+1/i$ between successive sufficiently small thresholds tending to zero, increasing $i$.

## Limits

No claim that $q_*$ is admissible or that all constants are bounded together. The construction cannot choose new physical couplings when the consumer prescribes a fixed trajectory. The full random environment limit was not checked.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. Untested for an auxiliary interpolation step only. First check if estimates hold for a nonmeagre set of step ratios at fixed Wilson data and the same observable. An integer-only blocking alphabet fails this hypothesis.
