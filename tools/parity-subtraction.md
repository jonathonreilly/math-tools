---
name: Subtract the disconnected odd pair before doubling
does: Remove quadratic growth from the even spectral count by combining twisted and untwisted heat traces.
use_when: One-step doubling resembles several independent copies and sectors have different spectral thresholds.
kind: counting
field: Statistical mechanics
status: proved
checked: Quadratic cancellation for any copy number and support of remaining convolutions (Codex, by hand)
source: https://hexagonmath.org/2612.08012v1 Appendix C §C.2 (C.1)–(C.3) pp. 68–69
found: 2026-12-26
---

## Statement

PROVED for four copies. CHECKED generalization. Let $\mu_w,\nu_w$ be positive counting measures of excited even and odd energies, supported above or at $2\gamma,\gamma$ respectively, $\gamma>0$, on a dyadic sequence of widths. Denote their Laplace transforms by $e_w,o_w$. Suppose $e_w(\ell)+o_w(\ell)\le1$ at $\ell=\lceil K\log w\rceil$, $K>0$, for large $w$, and for both signs, all integers $\ell\le t\le \lfloor\sqrt w\rfloor$ and a fixed integer $b\ge2$,
$$1+e_{2w}(t)\pm o_{2w}(t)=(1+e_w(t)\pm o_w(t))^b+O(e^{-cw})$$
uniformly, $c>0$. For a fixed smooth factorial-square cutoff $F$ as in the shifted heat filter with support compactly in $(0,4\gamma)$, put $S_w=\int F\,d(\mu_w-\nu_w*\nu_w/2)$. Then $S_{2w}=bS_w+O(e^{-c' w^{1/4}})$ with $c'>0$. Along one dyadic sequence $S_w=O(w^{\log_2 b})$.

## Why it works

Assign degrees two and one to $e,o$. The even part minus one starts with $be+\binom b2o^2$, the odd part with $bo$. Since $\binom b2-b^2/2=-b/2$, subtracting half the square leaves $b(e-o^2/2)$ plus only degrees at least four. Every residual monomial is the transform of a convolution supported at energies $\ge4\gamma$, with $\ell$-moment at most one. Apply [the shifted heat filter](shifted-heat-filter.md) with $N=\lfloor\sqrt w\rfloor-\ell$ to the whole relation. The coefficient cost is absorbed by $e^{-cw}$, while $F$ kills those convolutions. Divide by the successive powers of $b$ and sum.

## Limits

Ordered pairs include repetitions. CITED in the paper are the initial trace approximation and sector thresholds. Neither is derived here. Uniformity in an additional cutoff requires all hypotheses and the initial finite-width bound uniformly.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. Untested, low priority. Spatial doubling suggests $b=8$ for three spatial directions. Reject if the neutral channel has states below twice the charged threshold or the moment identity presupposes the desired pressure estimate. Sector-resolved traces and a genuine energy hierarchy are required.
