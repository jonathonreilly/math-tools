---
name: Uniform trial gains inside incomplete multiplets
does: Lower many initial eigenvalue sums with a single volume-preserving deformation by selecting the favorable part of each last eigenspace.
use_when: Whole blocks have zero first variation but a fixed fraction of their directions have one-sided slopes uniformly in rank.
kind: counterexample
field: Shape optimization
status: proved
checked: Codex checked the partial-sum argument, a trace-free deformation and the exceptional-rank exponent
source: https://mathpreprints.org/QHQMS.ZRJGD/v1.pdf Theorem 1.1 and §§2–4, pp. 2–5
found: 2026-12-26
---

## Statement

PROVED. For the unit ball \(B\) in \(d\ge3\), put
\[
 H=\operatorname{diag}(1,-1/(d-1),\ldots,-1/(d-1)),\quad D_t=e^{tH}B,
 \quad S_n(D)=\sum_{i=1}^n\lambda_i(D)
\]
for ordered Dirichlet eigenvalues with multiplicity. There exist positive dimensional \(a,c,C\) such that for all large integers \(N\), \(t=a/N\) gives \(S_n(B)-S_n(D_t)\ge c\lambda_n(B)/N\) for all but at most \(CN^{2/d}\) ranks through \(N\). For fixed \(0<\epsilon<1\), \(t=a_\epsilon N^{-2/d}\) yields gain at least \(c_\epsilon N^{1-2/d}\) for all but \(\epsilon N\) ranks in \([N,2N]\).

## Why it works

PROVED. Pull back to fixed mass with metric \(e^{-2tH}\), so no control of eigenvalue crossings is needed. In an angular block of degree \(\ell\) and fixed radial index, each normalized mode with unit angular part \(Y\) has energy \(\lambda(1-2t a_Y+O(t^2))\) uniformly, with
\[
 a_Y=\int_{S^{d-1}}\frac{d\,\theta_1^2-1}{d-1}|Y(\theta)|^2\,d\theta .
\]
The block sum vanishes by rotation symmetry. For \(\ell>0\) separate by transverse degree \(j\). Its angular energy gives \(\int\theta_1^2|Y|^2\le1-j(j+d-3)/[\ell(\ell+d-2)]\) by Jensen. Degrees close to \(\ell\) give uniformly negative slopes \(a_Y\) on a positive fraction, by transverse harmonic multiplicities. For small degrees use \(j=\ell\), with moment \(1/(2\ell+d)\). Zero mean and boundedness force a positive fraction with \(a_Y\) uniformly positive too.

CHECKED. Sort \(a_Y\) decreasingly within the last block of size \(m\). Partial sums are concave from zero to zero and reach at least \(cm\). Taking the first \(h\) gives at least \(c\min(h,m-h)\). The trial trace bound for \(n\) modes gives gain at least
\[
 \lambda_n(2ct\min(h,m-h)-C't^2 n).
\]
There are only \(O(N^{2/d})\) endpoints since angular degree and radial index are each \(O(N^{1/d})\) by the centrifugal term and radial interval comparison, with \(\lambda_{2N}=O(N^{2/d})\) from an inscribed cube. Exclude the endpoints for the first estimate and bands of small constant times \(\epsilon N^{1-2/d}\) ranks around them for the second. The determinant is one because \(\operatorname{tr}H=0\).

## Limits

The gain need not hold at complete blocks. In two dimensions the endpoint count offers no density saving. No check of the separate curvature-flow statement.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED No direct use for a full thermal trace. Completing a multiplet cancels precisely the first-order term used here.
- Dirichlet eigenvalue-sum optimization (2026-12-26) · ARGUED open for identifying the true optimizing shapes. The fastest test on another symmetric domain is a uniform two-sided slope fraction on high blocks.
