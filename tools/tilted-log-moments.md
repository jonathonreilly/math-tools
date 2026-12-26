---
name: Log moments under exponential tilts
does: Bounds a likelihood-ratio moment by the oscillation of a mean statistic.
use_when: The first-order extensive part of a log partition function must cancel.
kind: comparison
field: Probability and random-cluster models
status: proved
checked: Codex checked the finite family identity and the independent-spin control by hand. No proof replay.
source: https://hexagonmath.org/2612.08032v1 §5, Proposition 5.1 and equation (5.1)
found: 2026-12-26
---

## Statement

**PROVED.** Let $S$ be real, $F(t)=\log\int e^{tS}d\mu$ for a probability $\mu$, $dP_t=e^{tS-F(t)}d\mu$. For real $t,h,\alpha$ assume finiteness on a neighborhood of the convex hull $J$ of $t,t+h,t+\alpha h$. Then
$$
 \log E_t[(dP_{t+h}/dP_t)^\alpha]=F(t+\alpha h)-\alpha F(t+h)+(\alpha-1)F(t).
$$
Its absolute value is at most $|\alpha h|\operatorname{osc}_J F'$.

## Why it works

**CHECKED.** Integrate the tilted density. For the bound write the difference as $\alpha h\int_0^1(F'(t+u\alpha h)-F'(t+uh))du$. The two mean terms cancel before any estimate. Orders $2$ and $-1$ give second moments in forward and reverse directions.

## Limits

**CHECKED.** For $V$ independent signs the order-two cost at zero is $V(\log\cosh(2h)-2\log\cosh h)\sim Vh^2$. Small cost on a window requires a correspondingly small step or more cancellation.

## Tried on

- Yang–Mills mass gap (2026-12-26). **ARGUED · failed for separate costs.** Twice the short-box moment log minus the long one yields a second difference of the actual time defect. The independent-spin control cancels exactly across boxes. Bounding logs separately loses volume, and affine slope remains invisible.
