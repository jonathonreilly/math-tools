---
name: Ruling out joint spectral relations by finite shifts
does: Turn a putative polynomial relation into superexponential decay along a ray of a graded recurrence.
use_when: Commuting Laurent matrices act almost by the direction of the index, and sufficiently many rays have exponential lower bounds.
kind: algebraic
field: Quantum cohomology and difference equations
status: proved
checked: CHECKED by Codex for the frozen-index error, the finite-depth iteration and the factorial lower bound.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Generalized-Mukai-Conjecture-September-24-2026/build/sections/spectral.tex#L1-L168 (§4, factorial normalization and spectral independence) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Generalized-Mukai-Conjecture-September-24-2026/build/sections/setup.tex#L77-L136 (§2, recurrence)
found: 2026-12-26
---

## Statement

**PROVED (abstracted from §4).** Let \(H=\bigoplus_{k=0}^n H_k\) be finite dimensional over \(\mathbb C\), \(r\ge1\), \(c\in\mathbb Z^r,\ d_\beta=c\cdot\beta\). Suppose \(A_1,\ldots,A_r\) are commuting \({\rm End}(H)\)-valued Laurent polynomials in \(r\) variables with
\[
 A_j((t^{c_i}q_i)_i)=tR_t^{-1}A_j(q)R_t,\qquad R_t|_{H_k}=t^k I.
\]
Set \(E^\gamma w_\beta=w_{\beta-\gamma}\). Suppose \(w:\mathbb Z^r\to H\) satisfies, **including on any zero extension**, for \(d_\beta>0\),
\[
 (A_j(E)w)_{\beta,k}=\frac{\beta_j}{d_\beta+k}w_{\beta,k},\qquad
 \|w_\beta\|\le B^{d_\beta+1},\quad B\ge1 .
\]
For a Zariski dense set of integer \(\eta\) of positive degree, require \(\|w_{s\eta}\|\ge e^{-C_\eta s}\) along unbounded positive integers \(s\). Then over the algebraic closure of \(\mathbb C(q)\) at least one joint diagonal tuple has algebraically independent entries over \(\mathbb C\).

## Why it works

**PROVED.** Otherwise multiply a relation for each tuple. In simultaneous triangular form the product evaluated at the matrices is strictly upper triangular. Raise to \(\dim H\), scale and take the top coefficient in \(t\). This gives a nonzero homogeneous \(Q\) annihilating the tuple of matrices. Choose \(\eta\) with \(Q(\eta)\ne0\). In a bounded neighbourhood of \(\eta/d_\eta\) with \(|Q|\) bounded below, telescope one variable at a time to obtain
\[
 Q(p)I=\sum_j B_j(p,E)(p_j I-A_j(E))
\]
with only finitely many shifts.

**CHECKED.** Freeze \(p=\beta/d_\beta\) for this entire application. At shift \(\delta\) the defect on grade \(k\) has multiplier
\[
 p_j-\frac{\beta_j-\delta_j}{d_\beta-d_\delta+k}
 =\frac{p_j(k-d_\delta)+\delta_j}{d_\beta-d_\delta+k}.
\]
Thus \(\|w_\beta\|\le(C/d_\beta)\max_{\delta\in U}\|w_{\beta-\delta}\|\) with \(U\) fixed. Recompute \(p\) at the next step. From \(\beta=s\eta\), any \(\lfloor\epsilon d_\beta\rfloor\) steps change the vector and degree by at most \(O(\epsilon d_\beta)\). Choose \(\epsilon\) to keep all directions in the neighbourhood and degrees between \(d_\beta/2\) and \(2d_\beta\). The resulting upper bound
\[
 (2C/d_\beta)^{\lfloor\epsilon d_\beta\rfloor}B^{2d_\beta+1}
\]
contradicts the ray lower bound. Zero shifts and cycles cause no problem.

**PROVED.** In the paper multiply grade \(k\) of the descendant coefficient by \((d_\beta+k)!\). A shift \(\gamma\) sends grade \(l\) to \(k=l+1-d_\gamma\), leaving exactly one factorial step in the recurrence. Sum with weights \(c_j\). The degree-zero part raises grading, so inversion uses only \(n+1\) terms. Positive shifts give the exponential bound by induction. [Contracting tails](descendant-push.md) gives a scalar lower bound \((d+n)!/(ad)^{d-1}\) on free multiples, which loses at most exponentially by \(d!\ge(d/e)^d\).

## Limits

**CHECKED.** The numerator identity after clearing the denominator is also in [Checks.lean](../work/Checks.lean).

**CHECKED.** A relation can vanish on a single chosen direction. Density lets the proof choose the ray *after* the relation. Infinite shift tails require new estimates. I did not verify the Gromov–Witten identities used to obtain the unnormalized recurrence.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** Check whether the first two Wilson loop equations close on a fixed finite graded space with commuting shifts. Splitting loops and creating new shapes gives no such closure here. Even independence would still require a separate decay argument. No direct use seen.
- **ARGUED · Dubrovin's conjecture (2026-12-26).** This tests the variation of quantum divisor spectra. A repeated joint tuple can vary freely, so this by itself cannot prove generic semisimplicity. Open as an auxiliary test.
