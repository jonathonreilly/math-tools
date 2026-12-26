---
name: Piecewise affine lower certificates for Schur pivots
does: Certify a uniform tridiagonal eigenvalue bound by univariate quadratic tests on adjacent parameter cells.
use_when: A chain has continuous labels and each diagonal defect is affine in the next label.
kind: computation-to-proof
field: Spectral optimization
status: proved
checked: Codex by hand, pivot monotonicity, endpoint interpolation and quadratic minimum
source: https://arxiv.org/pdf/2612.40716v1, §7.3, Lemma 12, eq. (21) and tests C1–C4, pp. 14–15
found: 2026-12-26
---

## Statement

PROVED for the source chain. CHECKED general certificate. For every choice x₁,…,x_m from a compact interval, m≥2, let T be real symmetric tridiagonal. Write the diagonal of ηI−T as a₁(x₁), a_j(x_{j−1},x_j) for 2≤j<m, and a_m(x_{m−1},x_m). Assume affine dependence on the last argument and affine dependence on the first when the last is fixed. The squared off-diagonal between j and j+1 is a nonnegative quadratic b_j(x_j) (degree at most two). Allow the terminal x_m to range over a prescribed finite set instead, with affine dependence on x_{m−1} for each choice.

On a finite grid containing both endpoints give strictly positive piecewise linear interpolants L₁,…,L_{m−1}. Check a₁≥L₁ at nodes. For j=1,…,m−1 and every next node y (or allowed final value), check on each current cell
$$L_j(x)[a_{j+1}(x,y)-L_{j+1}(y)]-b_j(x)\ge0,\qquad L_m=0.$$
Then λ_max(T)≤η uniformly.

## Why it works

CHECKED. At the current label the expression is affine in the next label between nodes. A pivot δ_j≥L_j>0 gives δ_{j+1}=a_{j+1}−b_j/δ_j≥L_{j+1}. Complete squares through pivot m−1, allowing the last pivot to vanish. For rational data rescale each cell to [0,1]. For A+Bz+Cz² test both endpoints and additionally 4AC≥B² when C>0 and 0<−B<2C. This reduces continuum verification to rational comparisons.

## Limits

An interior zero pivot requires a separate decoupling argument. Piecewise affine interpolation does not control arbitrary nonlinear dependence on the next label. The paper handles m=1 separately. Its certificate files were not run here.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. Open for an actual block chain. Test whether Schur elimination keeps a fixed state variable and a common positive envelope at every refinement. Even one zero pivot or an expanding label space invalidates this certificate. A scalar norm replacing all signed couplings would lose nonabelian information.
- Bell dimension threshold (2026-12-26). ARGUED. This covers open chains only. Test a cycle or two coupled chains before inferring a dimension bound.
