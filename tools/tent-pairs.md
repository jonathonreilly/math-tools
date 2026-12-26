---
name: Exact signed pairs under overlapping refinement
does: Split a signed measure into local zero-mass pieces with one total variation budget across scales.
use_when: Positive partitions overlap, and a cancellation must survive inside the last cells.
kind: multiscale
field: Harmonic analysis
status: proved
checked: CHECKED by Codex by telescoping with column sums and reconstructing the last density
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-Endpoint-Gradient-Bound-for-the-Centered-Disk-Maximal-Operator-September-26-2026/article.pdf §3, exact scalar pairing and common discounted prices
found: 2026-12-22
---

## Statement

**PROVED** (scalar instance). Take a real compactly supported integrable density $\nu$ on $\mathbb R^2$, levels $1,\ldots,m$, $m\ge1$, and vertices $q\in2^{-k}\mathbb Z^2$. Put $\phi_q(x)=\prod_{i=1}^2(1-2^k|x_i-q_i|)_+$ and $c_q=\int\phi_q\,d\nu$. For each finer or same level vertex $s$ set $\lambda_{qs}=\phi_q(s)$. There exist constant-sign residuals $\rho_s$ of integral $c_s$ and positive measures $\mu_s^\pm$ of equal mass $d_s$, all absolutely continuous supported on the tent support, such that
$$
 \phi_q\nu=\rho_q+\sum_{l=k}^m\sum_{s\text{ at }l}\lambda_{qs}(\mu_s^+-\mu_s^-),
 \qquad 2\sum_s d_s=\|\nu\|_{\rm TV}-\sum_{q\text{ at }1}|c_q|.
$$

## Why it works

**CHECKED** At the last scale use the two signs of $\phi_s\nu$ itself. At a parent use the $\lambda$-weighted sums of the two signs of child residuals. Remove the smaller mass from both, proportionally within each sign, leaving one sign. Products of linear tents interpolate coarser tents exactly, hence coefficients compose. The removed variation at each parent is $\sum_t\lambda_{st}|c_t|-|c_s|$ over immediate children. Column sums one give the displayed equality including the finest loss. Consequently charging each piece at all earlier levels with weights $2^{-\alpha(l-k)}$, $\alpha>0$, costs at most $\|\nu\|_{\rm TV}/(1-2^{-\alpha})$ in variation after summing those weights.

## Limits

**ARGUED** Repeated appearances in ancestors carry coefficients. Treating them as disjoint copies overcounts. The construction does not supply a positive discount exponent. The disk-specific derivation of $1/100$ was not audited.

## Tried on

- **ARGUED** Yang–Mills (2026-12-22), worth testing on a signed difference of two normalized boundary laws. For a function Lipschitz on each cell the pair costs at most its cell oscillation times $d_s$. Check for a mesh-independent modulus on a coarse observable and for control of the uncancelled root. A logarithm near a zero likelihood kills a naive Lipschitz estimate.
