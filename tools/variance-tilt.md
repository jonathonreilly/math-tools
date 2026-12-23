---
name: Dyadic variance suppression by a stopped tilt
does: Turn a surface bound on planar martingale sums into a subvolume variance bound.
use_when: Every dyadic square is a consecutive block of one exposure and the border has weaker moments.
kind: concentration
field: Disordered quantum spins
status: proved
checked: CHECKED by Codex — checked the likelihood normalization, exceptional-set loss and spatial telescope.
source: https://hexagonmath.org/2612.05715v1 — §3, Bounds on the exposure and Conditional variance of a tile
found: 2026-12-22
---

## Statement

PROVED (abstracted tile lemma). Order the $R^2$ sites of a square, $R$ dyadic, by recursive traversal of its four children. Let $d_i$ be martingale differences with $a_i=E_{i-1}d_i^2$, uniformly bounded second moments and uniformly bounded fourth moments except on at most $CR$ sites. For every dyadic subsquare $H$ of side $m$ assume
$$P(|\sum_H d_i|>Bm)\le C/m,\qquad P(\sum_{H^+}a_i>P_0m^2)\le C/m,$$
the latter for $m\ge2$ and the last two children $H^+$. Constants are uniform in $R$. Then $\sum_i E d_i^2\le C'R^2/(1+\log\log R)$ for $R\ge 4$.

## Why it works

Let $q_i=E_{i-1}[d_i^2 1_{|d_i|\le R^{1/4}}]$. Its average second moment is bounded even on the exceptional set after spatial averaging. Truncation loses $O(R^{-1/2})$ per site on average. For a uniform square at each scale let $A,D$ be first and second half averages of $q_i$, $v$ the overall mean. CHECKED. Refinement adds at least $(A-D)^2/4$ to the mean square of block averages. Hence $\sum_m E(A-D)^2=O(1)$ over dyadic scales.

Suppose $v\ge1/\log\log R$. Unless the discrepancy already exceeds $v^2/4$ in mean square, $U=\{A\ge v/2\}$ has probability at least $cv^2$. Tilt the second half by factors $g(ud_i)/E_{i-1}g(ud_i)$ with $u=K/(mv)$, $g(x)=e^x$ for $x\le1$, $1+x$ above. Stop **before** exceeding the variance budget. The product $M$ preserves the mass of $U$ and $EM^2\le e^{CK^2/v^2}$ by $g^2\le1+2x+Cx^2$. For $m\ge\sqrt R$ the exceptional tilted mass is $O(R^{-1/4}e^{CK^2/v^2})=o(v^2)$. Else $\log M\le KB/v-cK^2D/v^2$ by the truncated quadratic gain in the denominators. Large fixed $K$ forces mass on $U,D<v/4$, hence discrepancy at least $ce^{-C/v}$ per scale. Sum over order $\log R$ scales.

## Limits

This needs surface fluctuations of order the square root of volume. The paper cancels identical decoupled cores before estimating the rim. Its full moment verification and Gaussian limit were not checked.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED. Failed directly. In four dimensions $m^3$ exceeds the fluctuation scale $m^2$, and the deterministic Wilson pressure has no iid disorder exposure.
