---
name: Transporting cancellation by a common threshold and local periods
does: Bound an endpoint difference by the marginal mismatch times the largest local speed, even for discontinuous readings.
use_when: Discrete choices jump at cell faces and each local cost has a period that can be lifted simultaneously to global parameters.
kind: comparison
field: Analysis and arithmetic combinatorics
status: proved
checked: Codex checked the threshold derivative, phase averaging and the endpoint loss by hand. The prime graph, word precision and arithmetic period construction are not independently verified.
source: https://github.com/openai/math/blob/0364b3e06d/preprints/The-Birch-and-Swinnerton-Dyer-conjecture-for-abelian-varieties-over-number-fields-December-25-2026/build/main.tex#L5219-L5591 (General BSD, §§8.3–8.6, random activation and averaging)
found: 2026-12-27
---

## Statement

**PROVED**, abstracted finite version. Let \(x=(x_y)\) be real vector blocks, indexed by sources of a finite bipartite graph with no repeated source at a given sink. Write \(P_zx=(x_{y(e)})_{e\ni z}\). A source set cost and each sink's incident-edge set cost depend only on active readings and are uniformly bounded. At each source translate a rectangular grid independently and uniformly modulo a cell. Fix any further independent marks. Readings are constant within cells, possibly different across cells. Give each source a continuous weight \(a_y(x_y)\in[0,1]\), zero on faces, smooth inside with derivative norm \(\le L\), with ties of probability zero at fixed \(x\). Activate all weights above **one** independent uniform threshold. At every sink use the corresponding local rule and the same draws. Let \(F,F_z\) be expected costs.

For every realized list in decreasing weight order let \(m_y,m_e\) be successive marginal costs globally and in the restricted sink orders. Suppose uniformly \(\sum_e|m_e-f_e m_{y(e)}|\le\eta\) for fixed weights \(f_e\). For fixed local velocities \(\omega_z=(\omega_e)\), set \(V_y=\sum_{e:y(e)=y} f_e\omega_e\). Assume vectors \(u_j\) in global parameter space such that for each sink, some of the \(P_z u_j\) are periods of \(F_z\) and their real span contains \(\omega_z\). Define
\[
\bar F(x)=\int_{[0,1]^J} F(x+\sum_j s_j u_j)\,ds.
\]
If endpoint targets \(A,B\) differ from \(\bar F(x),\bar F(x+V)\) respectively by at most \(d_0,d_1\), then
\[
 |B-A|\le d_0+d_1+ L\eta\max_e\|\omega_e\|.
\]

## Why it works

**CHECKED.** With draws fixed the threshold average is the empty cost plus \(\sum_y a_y m_y\), by telescoping along the active chain. Orders and readings are locally constant almost surely. A crossing costs nothing when its weight is zero. Bounded costs and slopes give a dominating Lipschitz bound, so differentiation commutes with expectation. Subtracting the sink derivatives at matched parameters leaves exactly
\(\mathbb E\sum_e(f_e m_{y(e)}-m_e)D_{\omega_e}a_{y(e)}\).
Average over the cube. For each sink separately integrate first in the coordinate of each applicable period. Its derivative integrates to zero by equal endpoint values. Use linearity for the span and integrate the surviving bound along \(x+tV,\ 0\le t\le1\).

In fractional coordinates \(t_d\) of a cell, \(\prod_d(1-(2t_d-1)^{2n})\) misses activation with probability at most \(\#d/(2n+1)\), at derivative cost \(4n\) per coordinate. **PROVED** §8 uses one phase per time cell and basis element. An incident prime is common across colors at fixed source and cell. A common permutation of the extended word absorbs the shift at a sink. Random rows absorb the observed part of that permutation.

## Limits

**CITED** the [cheapest-half estimate](cheapest-half.md) supplies \(\eta\) using the Synthetic I restriction machinery through §5. The local periods themselves do not imply small endpoint errors. The paper reserves unused low digits for this. Independent activation orders break the derivative matching. If a local derivative has only a bounded primitive, include the boundary mismatch with its velocity coefficients.

## Tried on

- **ARGUED · Yang–Mills (2026-12-27), open.** Try a seam interpolation using independent Haar changes of frame on blocks. Test first on a single winding loop. A genuine holonomy change cannot come entirely from periodic vertex gauge transformations, which preserve its trace. Any viable construction needs local changes with a controlled mismatch at the seams. Sum the absolute mismatch before taking a mesh limit. Abelian phase cancellation alone gives no selectivity.
- **ARGUED · Three-dimensional Ising critical behavior, untested.** Compare costs of changing boundary conditions by local spin flips. A topological twist surviving the period average kills the endpoint approximation.
