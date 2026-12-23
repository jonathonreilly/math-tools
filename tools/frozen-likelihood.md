---
name: Frozen likelihood under a local change of sampling strength
does: Convert a surface bound into an obstruction to positive average posterior gains.
use_when: A separator screens exterior information and likelihood derivatives measure prediction gains.
kind: comparison
field: Probability
status: proved
checked: none
source: Hexagon 2612.05164v1 [Pei, Theorem 1 and §§2–4](https://hexagonmath.org/pdf/2612.05164v1#page=3) [2026-12-21 L330–340](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-21-astra63.md#L330-L340)
found: 2026-12-21
---

## Statement

Let bounded binary signals $X_i=\pm1$ have observations $Y_i=cX_i+G_i$ with independent standard Gaussian noise, at most $mV$ reports, $V=L^d$. Keep the latent law and exterior $W$ fixed. Set $H_b(c)=E_c\log[p_b(Y|W)/p_b(Y)]$. Then $H_b'(b)=b\sum_i E_b(E_b[X_i|Y,W]-E_b[X_i|Y])^2$. If a finite separator $U=U(W)$ screens $W$ from the signals and has entropy $\le CL^{d-1}$, then $H_b(c)\le CL^{d-1}$. For $c=b+A/\sqrt V$ the joint likelihood ratio against the matched law has second moment at most $e^{mA^2}$.

## Why it works

Differentiate only the sampled $Y$ and use nested posterior projections. Since $p_b(Y|W)=p_b(Y|U)$ and the denominator includes this term with weight $\Pr(U)$, the log ratio is at most $-\log\Pr(U)$ for the realized shell. Gaussian shifts give the second moment. A uniform positive derivative per volume over this shift costs order $A\sqrt V$ against the surface.

## Limits

Transferring the derivative across the interval needs stable local approximations. Send volume to infinity before $A$ in dimension two. Per-site conclusions do not control total information.

## Tried on

- Yang–Mills mass gap (2026-12-21): Failed for total pairing prediction. One informative report among arbitrarily many irrelevant ones gives zero limiting average gain and perfect joint detection. In dimension three $L^2$ already exceeds $L^{3/2}$.
