---
name: Paying for a long plaquette move by its conditional gap
does: Converts a width over square-root stiffness bound into a Poincaré and covariance bound for perturbed layers.
use_when: Changing a stiff coordinate rotates a string of links whose overlaps grow with the same stiffness.
kind: decay-and-gaps
field: Lattice gauge theory
status: proved
checked: CHECKED by Codex by hand for weighted row sums, pullback congestion and covariance series. The one-face interval computations were not replayed.
source: https://doi.org/10.5281/zenodo.25644014 §3 Lemmas 3.1–3.4 pp. 7–9 and §4 Propositions 4.1 and 4.4 pp. 11–13
found: 2026-12-28
---

## Statement

**PROVED.** On a finite product of free SU(2) lattice rectangles and extra Haar SU(2) variables take the tilt $e^v$ of the product of layer laws $\exp(2b_z\sum_p\mathrm{Tr}U_p)\prod_e dU_e$ with Haar links, $b_z\ge0$, real $C^2$ function $v$, all normalized. Use $i\sigma_a/2$ orthonormal and the product metric. Put $B_z=\max(1,b_z)$, $K=\max(1,\max_z w_z/\sqrt{B_z})$ for widths $w_z$ in faces, $N_1=\max_e\sup|\nabla_e v|$, $N_2=\max_e\sum_f\sup\|\nabla_e\nabla_f v\|$, including $f=e$. If $K^2(N_1+N_2)\le1/468$, all smooth functions satisfy
$$\mathrm{Var}(F)\le78(K^2+8)\,\mathcal E(F),\qquad \mathcal E(F)=\tfrac12\sum_e E|\nabla_e F|^2.$$
For $A(F)=\sum_e\|\nabla_e F\|_2$, one also has
$$|\mathrm{Cov}(F,G)|\le39(K+2)^2 2^{-D} A(F) A(G).$$
Here $D$ is distance in the coordinate graph below between the sets of coordinates moving a link or extra variable on which the respective observable depends. No gauge invariance is needed.

## Why it works

**PROVED.** Set all horizontal links and the left vertical side to identity before restoring independent site gauges, fixing the root. In row $h$ write vertical link $x$ as $X_{x-1,h}\cdots X_{0,h}$. Triangular Haar changes make the $X$ independent one-face variables in the reference law. In these coordinates join $i,j$ when the mixed derivative of the pulled-back tilt is not identically zero. A face variation moves a suffix of length at most $w_z$ with weight $\omega_i=1/B_z$. A site moves at most four links with weight one, and an extra variable moves only itself with weight one.

**CHECKED.** Each link sees at most $K+2$ in total square-root weights. If $S_i$ is the moved set, $\sqrt{\omega_i}|S_i|\le\max(K,4)$. A shared moved link contributes a covariant Hessian and a bracket correction bounded by half the gradient. Thus the mixed operator norms scaled by $\sqrt{\omega_i\omega_j}$ have row sums at most $12K^2(N_1+N_2)\le1/39$. Lemma 3.4 gives conditional gap $B_z/39$ since the face tilt gradient is at most $w_z N_1\le\sqrt{B_z}/468$. Its main step is to clip the tilt on a ball of radius $O(1/\sqrt{b_z})$, with the omitted mass controlled by the drift of $\exp[b_z(2-\mathrm{Tr}X)]$. The reference gap is **CITED** in §2.4. Other coordinates have gap at least $1/39$ by oscillation.

**PROVED.** The weighted gap is at least $1/39-1/78$ by integrating the square of the weighted generator. **CHECKED.** In pulling back the energy a vertical link costs at most $w_z(w_z+1)/(2B_z)\le K^2$ from strings and eight from its two endpoints. For covariance the inverse comparison matrix is bounded entrywise by $39\sum_{k\ge0}(39M/2)^k$, with $M$ the scaled off-diagonal norms, zero diagonal. Terms start at graph distance, with row sums at most $2^{-k}$ before the factor 39. The covariance form carries a further half.

## Limits

**CHECKED.** A pinned right edge would obstruct the last string. Graph distance can be very short across a wide string. The estimate need not decay with distance along that direction. Unlike [marked-layer-gap](marked-layer-gap.md), the constants are explicit but the width restriction is real.

## Tried on

- Yang–Mills (2026-12-28). **ARGUED, failed for the bare isotropic box.** To use narrow strips first estimate the gradient and Hessian sums of the conditional interactions across a seam. Bare transverse plaquettes have derivatives of order the large coupling. Cutting the strips changes the measure unless that interaction is restored. Even a successful strip estimate needs a separate physical transfer argument.
