---
name: Correcting free series by pairs of consecutive cyclic offsets
does: Reduce every order of a constrained free-series lift to one compatibility test per cyclic orbit of words.
use_when: Use for local loop responses and two-site corrections that can transfer a defect to the rotated word.
kind: construction
field: Noncommutative algebra
status: proved
checked: Codex checked the annihilator and offset bounds in Lean, and the norm obstruction by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Counterexample-to-Kuroshs-Division-Ring-Problem-September-23-2026/paper.pdf §10, eleven-block correction and fixed-root Schur equations
found: 2026-12-28
---

## Statement

**PROVED** for two letters and 11 vertices. **CHECKED** for \(r\ge1\) letters and \(m>4r\) vertices under the following linear hypotheses. Work over a field with finite-dimensional spaces. Index vertices by \(\mathbb Z/m\). For each vertex take an error space \(E_i\), a loop image \(L_i\subseteq E_i\), and isomorphisms \(p_i:G\to(E_i/L_i)^*\) from a single space \(G\). For letter \(s_c\), \(1\le c\le r\), use all arrows \(i\leftarrow j\) with \(i-j=2c-1,2c\). For each arrow assume a linear variable with image in \(E_i\oplus E_j\) whose projection to the two quotients has annihilator exactly
\[
 \{(p_i(u),p_j(u)):u\in G\}.
\]
At degree \(\ell\) allow independent loops at every vertex and word, and an independent copy of each arrow variable for every word \(B\) of length \(\ell-1\), acting at \((i,s_cB),(j,Bs_c)\). A family \(e_{i,w}\in E_i\) can be cancelled iff, for every distinct-rotation orbit \(\mathcal O\),
\[
 \sum_{w\in\mathcal O}\sum_i p_i(u)(e_{i,w}+L_i)=0\quad (u\in G).
\]

## Why it works

Loops reduce any left null vector to weights \(p_i(u_{i,w})\). Arrow columns impose \(u_{j+a,s_cB}=u_{j,Bs_c}=u_{j+a+1,s_cB}\) with \(a=2c-1\). Hence weights are constant in the vertex and then on rotations. Conversely those weights work. Finite-dimensional duality finishes. **CHECKED** [Rotation.lean](../work/Rotation.lean) proves this classification of the weights on the integer lift and the no-return arithmetic. For two letters nine blocks suffice for this step. Four distinct forward offsets and their negatives plus zero require at least nine places under this design.

**PROVED — use in the paper.** Prescribe the forward arrows as degree one. One or two forward steps cannot close. When the error first occurs at \(\ell\ge3\), a reverse arrow of degree \(\ell-1\) cannot close alone and can pair with only its matching forward edge. Two new insertions cost \(2(\ell-1)>\ell\). Diagonal terms of degree \(\ell\) give the loops. Thus every stage is linear and a coefficient changes at most twice. [Common tangent spaces](tangent-fibre.md) supply the pair condition, [hub tests](hub-trace.md) the sums and [word transfer](word-transfer.md) the reduction to selected coordinates.

## Limits

The smaller count concerns the graph step. I did not rebuild the whole division-ring argument at size nine. Termwise solvability alone controls no analytic norm. The equality uses distinct rotations even for periodic words.

## Tried on

- **Yang–Mills (2026-12-28), failed as a uniform inverse.** Use cyclicity to redistribute a traced loop error over its choices of origin. On a full orbit of length \(\ell\), take \(G=E_i=\mathbb C,\ L_i=0\), and arrow column \((1,-1)\). For dual weights independent of the vertex with first Fourier frequency in the rotation, the ratio of adjoint norm to weight norm is \(\sqrt2\,|1-e^{2\pi i/\ell}|\) in counting \(\ell^2\). There are two edges per row and this vector is orthogonal to constants. Even perfect local transport can cost order \(\ell\) on a physical loop under refinement. An additional cancellation or a different norm is essential.
