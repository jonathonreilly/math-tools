---
name: Orthogonal marginals from adjoint graph subspaces
does: Turn a bipartite amplitude table into two flagged purifications with perfectly disjoint reduced supports.
use_when: A construction needs orthogonality to survive discarding one of two registers.
kind: construction
field: Quantum information
status: proved
checked: Codex multiplied the block matrices and checked normalization and label mixing.
source: https://hexagonmath.org/2612.08225v1 §3, output and statistical distance paragraphs, coefficient-matrix formula
found: 2026-12-26
---

## Statement

PROVED (state construction only). Let $\zeta$ be any unit vector on two $d$-dimensional registers, $\Phi=d^{-1/2}\sum_i|ii\rangle$, $\beta$ real. Prepare
$$\psi_0=(|0\rangle\Phi+\beta|1\rangle\zeta)/\sqrt{1+\beta^2},\qquad
\psi_1=(|1\rangle\Phi-\beta|0\rangle\,\mathrm{SWAP}\,\bar\zeta)/\sqrt{1+\beta^2}.$$
After tracing out the last register the two states have orthogonal supports. This remains true with common isometric padding within each label and mixtures over orthogonally recorded classical labels. Conjugation uses the displayed basis.

## Why it works

CHECKED. With $M$ the coefficient matrix of $\zeta$, reduced states are $Y_iY_i^\dagger$. Up to the common normalization, $Y_0$ stacks $I/\sqrt d$ over $\beta M$ and $Y_1$ stacks $-\beta M^\dagger$ over $I/\sqrt d$. Each squared Frobenius norm is $1+\beta^2$ and $Y_0^\dagger Y_1=0$. Multiplication by an isometry on the left preserves this equality. Different labels have mutually orthogonal ranges.

## Limits

ARGUED. Keeping the flag and label matters. Orthogonal global pure states alone need not give orthogonal marginals. The construction presumes access to the conjugated preparation. This check covers only the exact support identity. I did not verify the complexity reduction or the CITED quantum XOR lemma.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED — no use seen. Creating a new orthogonal flag sector does not control the spectrum of an existing positive transfer matrix.
