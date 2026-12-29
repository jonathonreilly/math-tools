---
name: Forcing simplicity by a sparse first observation
does: Turns weak positivity of response functions into dimension one by saving a strictly positive part of their inner product.
use_when: Nonnegativity is visible after noisy conditioning but orthogonal vectors in a dual cone are still possible.
kind: rigidity
field: Positive cones and statistical mechanics
status: proved
checked: Codex checked the norm-error accounting and the finite-dimensional cone conclusion. No verification of the continuum channel construction.
source: https://doi.org/10.5281/zenodo.25646302 §6.3 and §7, pp. 9–13 and https://doi.org/10.5281/zenodo.25646303 §§5–8, pp. 7–12
found: 2026-12-27
---

## Statement

**PROVED** (abstract final step). Let \(K\) be a closed convex cone in a nonzero finite-dimensional real Hilbert space with \(K\subset K^*\), the nonnegative dual. For each fixed nonzero \(v,w\in K^*\), suppose at large \(W\) there are first-stage contributions \(A_W\ge a_W>0\) and remaining real \(L^2\) responses \(F_W,G_W\) on the same measure space such that
\[
|v\cdot w-A_W-\langle F_W,G_W\rangle|\le e_W,\quad
\|F_W\|,\|G_W\|\le C,\quad
e_W+C(\|F_W^-\|+\|G_W^-\|)=o(a_W).
\]
Here \(F^-=\max(-F,0)\). Then the space has dimension one.

## Why it works

**CHECKED** The remaining inner product is bounded below by \(-C(\|F_W^-\|+\|G_W^-\|)\). For one sufficiently large finite \(W\), \(v\cdot w>0\), even if \(a_W\to0\). This implies \(K^*\subseteq K^{**}=K\). The self-dual cone contains no line and spans the space. In dimension at least two such a cone has a nonzero boundary point and a nonzero supporting normal in its dual orthogonal to it. That contradicts strict positivity.

**PROVED** To manufacture \(A_W\), observe small cubes first at low fixed precision on a square grid with pitch \((\log W)^3\). Each contributes order \(W^{-2}\) with a strictly positive leading coefficient from two overlaps with the spin field. There are order \(W^2/(\log W)^6\) such cubes. Total variation decoupling with error exponentially small in the pitch pays for polynomially many interactions. For bounded centered local \(B\) this comparison first gives an \(L^1\) error \(O(\|B\|_\infty\delta)\) in projecting on all readings versus the nearby one, by testing against functions of all readings. Boundedness then gives \(O(\|B\|_\infty\sqrt\delta)\) in \(L^2\). Finish the slab observation only after reserving that first contribution.

## Limits

**CITED** The source uses a pre-existing isolated finite multiplet, screening and a two-copy positivity argument. A nonnegative inner product with no strictly positive reserve permits every orthant. A fixed error cannot be paid by a shrinking first-stage contribution.

## Tried on

- **ARGUED** Yang–Mills (2026-12-27), no gap use seen. The existence of an isolated finite first shell is already a stronger spectral assumption than the desired empty interval. The cone argument might classify a shell once such inputs are available.
