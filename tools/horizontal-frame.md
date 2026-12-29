---
name: A uniform Fisher test from a real product decomposition
does: Convert distance from a real separable cone slice into a pointwise information deficit and build one optimal measurement at zero distance.
use_when: Parameter derivatives can be integrated into a full-column-rank affine amplitude with symmetric tangent products.
kind: comparison
field: Quantum estimation
status: proved
checked: Codex checked the real-line residual formula at zero outcomes, Gram rounding and paired frame completion. Complexity reduction not replayed.
source: https://github.com/gjf-web/Jinfu-Gu-Research/blob/d16b2c87cd597f5d0a184f58314d3bf1092e336b/papers/uniform-fisher-attainment.pdf §§2–3, Lemma 2, pp. 2–4
found: 2026-12-28
---

## Statement

**PROVED.** Let $n\ge2$ and $H=BB^t$ real positive semidefinite of trace one, $B$ of size $n^2\times q$ with $n$ successive $n$-row blocks $B_i$ satisfying $B_iB_j^t=B_jB_i^t$. Let $K$ be the convex hull of $zz^t\otimes ww^t$ for real unit $z,w\in\mathbb R^n$. For $|\theta_i|\le1/(4n)$ set $B_\theta=\sum\theta_iB_i$ and
$$
 A=\begin{pmatrix}\mathrm{diag}(1,1+\theta_1,\ldots,1+\theta_n)&0\\0&I_n\\0&B_\theta^t\end{pmatrix},\quad \tau=\|A\|_F^2,\quad \rho=AA^t/\tau .
$$
For any finite positive operator measurement summing to identity, $p_k=\mathrm{Tr}(\rho E_k)$, $F=\sum_{p_k>0}\nabla p_k\nabla p_k^t/p_k$. Define Hermitian $L_i$ by $L_i\rho+\rho L_i=2\partial_i\rho$, $J_{ij}=\Re\mathrm{Tr}(\rho L_iL_j)$. Everywhere
$$
 \mathrm{Tr}(J-F)\ge\frac4{9(2n+2)}\mathrm{dist}_F(H,K)^2.
$$
If $H\in K$ one finite real measurement attains equality $F=J$ throughout.

## Why it works

**CHECKED.** With $W=A/\sqrt\tau$, $W^\dagger\partial_i W$ is Hermitian. Hence $Wv\mapsto2\partial_iWv$ admits a Hermitian extension, giving $L_i$. Refining to $v_kv_k^\dagger$ increases classical information. Completeness gives the deficit as
$4\tau^{-1}\sum_{ki}\min_{a\in\mathbb R}\|(\partial_i A)^\dagger v_k-aA^\dagger v_k\|^2$.
Write $v_k=(t_k,s_k,h_k)$. Retain the last block and project $B_i h_k$ onto the real line through $s_k+B_\theta h_k$. The original stacked columns have Gram sum $H$. The projected columns are products with a real first factor. If the total residual norm is $e$, taking real parts of the projected Gram sum and adding $e^2$ times one product projector gives a point in $K$ within $2e+e^2\le3e$. Use $\tau\le2n+2$.

Conversely factor $H=CC^t$ in product columns $\sqrt{q_l}z_l\otimes w_l$. The isometry $B^tx\mapsto C^tx$ extended by zero has transpose columns $b_l$. Use paired vectors $(0,\sqrt{q_l}w_l,\pm b_l)/\sqrt2$. Cross terms cancel. Complete by the first standard block, the residual $I-\sum q_lw_lw_l^t$ and $\ker B$. Paired amplitudes point along $w_l$ with positive factors proportional to $1\pm z_l^t\theta$.

## Limits

Zero probability does not remove the tangent cost. The real-line projection, separate block symmetry and constant rank are essential to this construction. A pointwise optimum does not imply a common measurement for general models.

## Tried on

- Yang–Mills (2026-12-28) · **ARGUED, untested.** Could reject a product-frame ansatz for boundary responses by exhibiting a separating functional. Test block symmetry first. A Fisher deficit alone gives no spectral gap.
- Multiparameter metrology (2026-12-28) · **PROVED** pointwise-to-uniform implication for the constructed family. The paper's hardness reduction additionally uses **CITED** weak optimization results.
