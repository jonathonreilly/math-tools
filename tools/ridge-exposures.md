---
name: Decreasing ridge with a squared leverage drift
does: Count adaptive pivot exposures needed to control an entire scattering range, down to arbitrarily small singular directions.
use_when: A core update is safe at low range leverage and deleting a high-leverage exterior row has small redistribution cost.
kind: multiscale
field: Random operator theory
status: proved
checked: Checked the ridge monotonicity, stopped count and the unitary cancellation underlying the drift (Codex, by hand)
source: OpenAI 261 [§6, conditional leverage drift and number of heats](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Absolutely-Continuous-Spectrum-for-Weak-Disorder-Anderson-Models-in-Dimensions-at-Least-Three-September-23-2026/paper.pdf)
found: 2026-12-22
---

## Statement

PROVED. CHECKED abstract stopping form. For a changing contraction $C$ with at most $r\ge1$ columns and ridge $\tau>0$, let
$m_i=[C(C^*C+\tau I)^{-1}C^*]_{ii},\ M=\max_i m_i,\ A=\sum m_i,\ P=\sum m_i^2$.
Use $0<l<1$. Start at $\tau=l^{-2}$. When $M<2l$ lower the ridge to the first $M=2l$ or to zero, with the full range projection as limit. At $2l\le M\le4l$ choose a maximizing pivot from the past. Update at fixed ridge. Stop on completion, failure, or a finite cap. Include even the update causing failure. If every performed update satisfies

$$
 E[\Delta(P-10l A)\mid\text{past}]\le-M^2/2 ,
$$

then from any reached live prefix with $M\le4l$ the remaining update count $H$ satisfies $E[H\mid\text{past}]\le5r/l$ and
$P(H\ge k\lceil10r/l\rceil\mid\text{past})\le2^{-k}$ for positive integers $k$.

## Why it works

CHECKED. Lowering the ridge increases every $m_i$, since a nonzero singular direction of size $\sigma$ has weight $\sigma^2/(\sigma^2+\tau)$. Before the threshold $dP\le4l\,dA$. The combined potential begins nonpositive at each live prefix and is always at least $-10lr$ since $A\le r$. Each pivot consumes at least $2l^2$ in conditional expectation. Sum to the stop and apply conditional Markov at consecutive block endpoints.

PROVED mechanism for the paper's structured updates. With $C=S_{RB}$ as in [scattering range](scattering-range.md), $G=C^*C+\tau I,\ U=CG^{-1/2}$, unitarity gives $C^*S_{Rx}=-S_{BB}^*S_{Bx}$. Symmetry and $C^*C=I-S_{BB}^*S_{BB}$ give $G^{-1/2}S_{BB}^*=S_{BB}^*\bar G^{-1/2}$, so $\|U^*S_{Rx}\|\le\sqrt{m_x}$. This survives tiny ridges. Removing the pivot subtracts $M^2$ from $P$. The paper combines this cancellation with conditional residual moments, a small diagonal lag and fourth-power row control to make redistribution lower order.

## Limits

ARGUED. The drift is a genuine hypothesis of the stopping form. I checked the cancellation above, not all the spatial and stopped estimates supplying it. Mechanical deletion alone can increase the potential by reconcentrating leverage. Ending at failure is not successful completion.

## Tried on

- Yang–Mills (2026-12-22). ARGUED, no current direct use. For a random boundary elimination, first derive a centered update under the true conditional Wilson law and check its second and fourth moments at a predictable pivot. If selection already depends on the unrevealed link, or a deterministic pivot concentrates leverage elsewhere, this method does not start.
