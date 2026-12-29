---
name: Square-function smallness from selected cone boundaries
does: Force derivative area and fixed-height mass to vanish over a varying compact set using bounds only in its approach cones.
use_when: Analytic continuation is controlled near the observed times but there is no global Hardy norm on a moving frame.
kind: multiscale
field: Complex analysis
status: proved
checked: CHECKED by Codex on the transition-layer integral and the exceptional-time estimate.
source: https://github.com/long-mathematics/schrodinger-observability/blob/d218d65931150c960519dd1bea356ef6f2c433de/papers/stairs.pdf §2, Lemma 2, pp. 2–3
found: 2026-12-28
---

## Statement

PROVED. For a sequence of compact $E\subset[0,1]$ and functions $U$ holomorphic in the lower half-plane and continuous up to the boundary, assume for every fixed $B,H>0$ a uniform bound $|U(t-ir)|\le C_{B,H}$ for $0<r\le H,\ \mathrm{dist}(t,E)\le Br$. If $\sup_E|U|\to0$, then for every fixed $0<a\le4$,
\[
 \int_E |U(t-ia)|^2dt+\int_E\int_0^4 r|U'(t-ir)|^2dr\,dt\to0.
\]

## Why it works

For a bounded analytic $V$ in a slightly larger cone control $\iint r|V'|^2$ on aperture two, height six by integrating $\Delta|V|^2$ against $r$ times a smoothed cone cutoff. CHECKED its second derivatives in the side layer cost $O(1/r)$ after weighting, but each fixed $t$ sees only heights comparable to $\operatorname{dist}(t,E)$, giving a bounded logarithmic integral. Endpoint layers have bounded cost as well.
 
Let $\theta=P_r*1_E$ and $\Re g=\theta$ for analytic $g$. Given small $\delta$, enlarge the cone until $\theta\le\delta$ on its sides and top. The maximum principle controls $V=Ue^{L(g-\delta)}$ for fixed $L$ and sufficiently small boundary data. On $\theta\ge2\delta$ undo the factor, paying $e^{-L\delta}$ and an $L|g'|$ term with bounded weighted area before the factor $L$. On the remaining part of $E$, the Poisson kernel gives local $E$-length $O(\delta r)$ in a radius $r$. Disk submean for $|U'|^2$ and reversal of integration give a factor $O(\delta)$ times the original cone area bound. Send the sequence index first, then $L$ to infinity and $\delta$ to zero.

## Limits

The cone constants can depend on the aperture and height. A single aperture need not support this proof. I did not audit the full packet-array construction.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED a candidate only for normalized analytic time correlators with controlled approach to a measured boundary set. A real-time bound on the required set is missing. No direct trace estimate.
- Moving observation on the line (2026-12-28) — PROVED this permits square-function localization on times selected separately on many rays.
