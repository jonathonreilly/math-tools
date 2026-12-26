---
name: Averaging projected frames for a Chern–Simons bound
does: Control a half-integral three-dimensional index by quantum volume using complementary random frames.
use_when: The integral is quantized modulo integers but its local representative depends on the gauge.
kind: bound
field: Geometric topology and band theory
status: proved
checked: Reader checked exceptional dimension, phase removal, averaging law and final coefficient by hand
source: https://arxiv.org/pdf/2612.40804 §II B–C, (12)–(25), supplemental Appendices B–D, (C59) and (D8)
found: 2026-12-26
---

## Statement

PROVED. Let $P$ be a smooth periodic orthogonal rank-two projector on $\mathbb C^4$ over the momentum three-torus, with $P(-k)=\Theta P(k)\Theta^{-1}$ for a fixed antiunitary $\Theta^2=-I$. Write $Q=I-P$, $X_i=Q\partial_iP|_{\mathrm{ran}P}$, $g_{ij}=\Re\mathrm{tr}(X_i^*X_j)$. In a smooth periodic orthonormal frame $U$ of $P$, put $A=-iU^*dU$, $F=dA+iA\wedge A$. Define $\nu\in\{0,1\}$ by
$$\frac1{8\pi^2}\int\mathrm{tr}(A\wedge F-iA^{\wedge3}/3)\equiv\nu/2\pmod1.$$
CITED time-reversal quantization, existence of frames and equality of the complementary indices. Then $\int\sqrt{\det g}\,d^3k\ge\pi^2\nu/\sqrt2$ with no normalized momentum factor.

## Why it works

Choose **one** uniform unit $a\in\mathbb C^4$ for all $k$. Use normalized $Pa,Qa$ as first columns and complete the frames. CHECKED. Each exceptional sphere bundle has real dimension $3+3<7$, so almost surely neither column vanishes anywhere. The remaining line is trivial by the determinant line. At fixed $k$ the directions are independent uniform complex two-vectors of norm one, and $\|Pa\|^2$ has density $6u(1-u)$ by independent Gaussian normalization.

Subtract $\mathrm{tr}A\wedge\mathrm{tr}F$ under the integral (its integral vanishes by curvature oddness and periodic integration by parts). CHECKED. The diagonal terms reduce to $-2A_{11}\wedge dA_{22}$ after integration by parts. Substitute $dA_{22}=F_{22}+iA_{12}\wedge A_{21}$. Together with $A_{12}\wedge F_{21}+A_{21}\wedge F_{12}$ this gives a density $p$ after division by $8\pi^2$, independent of the second column's phase.

PROVED in Appendices B–C. For the two densities the pointwise mean $\mathbb E_a(|p_P|+|p_Q|)/2$ is at most $\sqrt{\det g}/(\sqrt2\pi^2)$. The [antipodal estimate](antipodal-gram.md) saves curvature in one term to pay for a loss in the other. CHECKED the final coefficient $5(1-u/24)+3+u/6=8-u/24$ for squared normalized curvature $u\ge0$. Each absolute integral is at least $\nu/2$, so Tonelli gives the result.

## Limits

I did not rederive the full Pauli-matrix moment calculation, the CITED alternating matrix inequality in (C55), or saturation. The proof needs rank two on both sides. Redrawing $a$ independently at each momentum destroys the quantized integral.

## Tried on

- Yang–Mills (2026-12-26), ARGUED. A fixed random color reference could remove a frame choice in a three-dimensional slice. Stop if there is no quantized integral on the slice. Even a topological volume lower bound does not suppress neutral transfer excitations. No direct use established.
