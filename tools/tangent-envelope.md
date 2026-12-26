---
name: Smooth envelope of tangent projections
does: Replaces an indefinite form below a spin tangent bound by a smoothly selected positive tangent bound at constant additive loss.
use_when: A stiffness is controlled only from above and later steps differentiate its majorant.
kind: bound
field: Geometric analysis and spin systems
status: proved
checked: Codex checked the tangent pairing, stationarity mechanism and one-sided action obstruction by hand. No proof replay.
source: https://github.com/david44hello/paper_polyakov_mass_gap_2d_on_models/blob/0bd4a9c690d56b69cafa63c6242173bb63b43d36/paper/polyakov_mass_gap_2d_on_models_v1.tex Smooth cone envelope lemma and its appendix
found: 2026-12-26
---

## Statement

**PROVED.** For $N\ge4$, on $\mathfrak{so}(N)$ use $-\operatorname{tr}(AB)/2$ and $P_\Sigma(A,B)=\operatorname{tr}(A^T\Sigma B)$ for real positive semidefinite $\Sigma$ of trace one. Let $h\ge1$ and $H$ be symmetric on $\mathfrak{so}(N)\otimes\mathbb R^2$ with $H\preceq hP_\Sigma\otimes I_2$ for some such $\Sigma$. There is an $\mathrm{SO}(N)$-equivariant smooth choice $S(H)\succ0$ of trace one, smooth up to the boundary, with
$$
 H\preceq(h+C_N)P_{S(H)}\otimes I_2,\qquad
 \|D^j S[U_1,\ldots,U_j]\|_{\rm HS}\le C_N h^{d_N}\prod_i\|U_i\|_{\rm HS},\quad 1\le j\le3 .
$$
All constants depend only on $N$. The action on the input is conjugation by $\operatorname{Ad}_g\otimes I_2$.

## Why it works

**CHECKED.** The tangent tests are $|As|^2$ for unit $s$. Smooth their maximum with a spherical log integral and regularize a positive matrix test $W$ by trace entropy. Stationarity gives $\log W=H-hP_{\Sigma_*}\otimes I_2$, with $\Sigma_*$ a tilted second moment. A cap estimate bounds the top eigenvalue of $W$. Mix a little $I/N$ into $\Sigma_*$ to absorb the additive error. Differentiation of the tilt produces a positive covariance.

## Limits

**CITED.** There is no lower bound on $H$. Taking its spectral positive part can violate the original cone. This lemma alone gives no lower bound on fluctuations or on a spectral gap.

## Tried on

- Yang–Mills mass gap (2026-12-26). **CHECKED · failed for a one-ended link.** Left quaternion multiplication by an imaginary quaternion has constant squared speed on unit quaternions. **ARGUED · open for pinned cells.** Test the mixed left-right block after gauge projection. Zero mixed block kills that gain.
