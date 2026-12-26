---
name: Comparing quantum walks by compressed moments
does: Replace a coherent walk implementation without paying a linear error for an orthogonal catalyst defect.
use_when: Branch states are inaccessible but their compressed dynamics obey a common recurrence.
kind: comparison
field: Quantum algorithms and verification
status: proved
checked: CHECKED by Codex by deriving the recurrence and the squared leakage budget.
source: https://arxiv.org/pdf/2612.41007v1 — Appendix A, (A1)–(A2) and main (2)
found: 2026-12-26
---

## Statement

PROVED. Compare two implementations, each with a unitary $W$, an isometry $X$ from the common input space and a return map $V$. Suppose
$$WX=2XK-VX,\qquad WVX=X,\qquad X^*VX=K$$
with the same self-adjoint $K$ in both. For a unit input $v$, controlled branches $W^{\ell_i}Xv$ with integer exponents and identical coherent preparation and readout on the control give identical ideal control distributions.

Suppose the prepared ancilla has a common good amplitude $\alpha$ and orthogonal residual of norm $\le\delta$, the ideal embedding lies in the good sector and the residual in its complement. Each controlled evolution preserves both sectors and the ancilla is ignored in the measurement. Then for every bounded nonnegative loss $L$, the difference in expected loss is at most $\delta^2\max L$ in absolute value.

## Why it works

CHECKED. With $M_j=X^*W^jX$, the first two moments are $I,K$. Multiply the first identity by $W^j$ for $j\ge1$ to obtain $M_{j+1}=2M_jK-M_{j-1}$. Negative moments follow by adjoints. Thus every branch Gram entry is $\langle v,M_{\ell_j-\ell_i}v\rangle$. A control probability is a quadratic form in this Gram matrix. The common good contribution cancels and each residual probability measure has mass at most $\delta^2$. Nonnegativity avoids an extra factor of two.

## Limits

If the sectors interfere the loss may be linear in $\delta$. The paper uses a capped energy loss on a fixed Hamiltonian and a CITED phase-window estimate. Its Lean files, chemical input and resource counts were not replayed here.

## Tried on

- Yang–Mills mass gap (2026-12-26) — ARGUED, no direct use. Equality on a compressed orbit is silent about orthogonal sectors contributing to a torus trace. Test by appending an invariant summand with the same compressed moments.
