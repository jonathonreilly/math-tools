---
name: Summing bad descendants by a square-root density deficit
does: Bound all low-density descendant events at once without a logarithm in the number of scales.
use_when: A fluctuation estimate costs the square root of the parent density when a finer cell is unusually light.
kind: multiscale
field: Empirical processes and transport
status: proved
checked: CHECKED by Codex by exact integration and telescoping over shifted levels
source: https://hexagonmath.org/2612.08347v1 · §3, summation of the critical bound
found: 2026-12-26
---

## Statement

PROVED for threshold 1/2. CHECKED general form. Let μ be a finite positive measure on a bounded region with nested finite measurable partitions of positive-volume cells, using a fixed assignment of boundary points. Write $\rho_k=\mu(Q)/|Q|$ on level-k cells Q and $I_k=\int\sqrt{\rho_k}\,dx$. For $l\ge1$, $0<\theta<1$ and initial level K,
$$\sum_{k\ge K}\int_{\rho_{k+l}<\theta\rho_k}\sqrt{\rho_k}\,dx
\le \frac{2l}{(1-\sqrt\theta)^2}(I_K-\lim I_k).$$

## Why it works

CHECKED. The exact integral of $(\sqrt{\rho_k}-\sqrt{\rho_{k+l}})^2/\sqrt{\rho_k}$ is $2(I_k-I_{k+l})$, by conserving each parent's mass. Use zero where both vanish. On the bad event this integrand is at least $(1-\sqrt\theta)^2\sqrt{\rho_k}$. Concavity makes $I_k$ decreasing. Summation leaves at most l initial differences from the limit. No absolute continuity of μ is used.

## Limits

The averaging reference must be common and the fine measures project exactly. The estimate is linear in the generation gap. It controls square-root-weighted volume, which is weaker than controlling arbitrary high-density spikes. I did not verify the entire transport application.

## Tried on

- Yang–Mills (2026-12-26) · CHECKED in the [two-step pressure test](../work/2026-12-26/b01/pressure.md). With the second boundary law as reference, quarter-drops over two steps cost at most 16 times the total affinity deficit. Absorb them only with a small coefficient. A hidden parity example defeats using drops alone. ARGUED. The residual Wilson estimate remains open.
