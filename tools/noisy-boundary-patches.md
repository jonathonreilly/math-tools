---
name: Boundary compression by noise and curvature on fibers
does: Approximate a full boundary predictor by patch means from a near-critical susceptibility upper bound and a local lower bound.
use_when: A trace survives refinement but the distribution of the full boundary is too rough for pointwise pinning.
kind: local-to-global
field: Constructive field theory
status: proved
checked: CHECKED by Codex by deriving the fiber Hessian and the mean square error bound
source: https://mathpreprints.org/BKLBZ.GBSDP/ v1 §4 Lemma 4.3 and Proposition 4.1 proof pp. 10–12 especially (4.8)
found: 2026-12-26
---

## Statement

**PROVED** for the quartic field via the following finite estimate. Let \(X\) be a real vector on a finite weighted set with masses \(m_i>0\) and weighted \(L^2\) norm. Observe \(Y_i=X_i+N_i\) with independent Gaussian noises of variance \(1/(km_i)\), independent of \(X\). Suppose \(f(X)\) is square integrable and each posterior given \(Y=y\) is associated, with entrywise covariance \(0\le C_y(i,j)\le G(i,j)\) for symmetric \(G\). Suppose \(|\partial_i f|\le m_i g_i\), \(g_i\ge0\). Assume
\[
 \max_i\sum_j m_j G(i,j)\le k^{-1}(1+Ck^{-1/2}),\quad
 G(i,j)\ge ck\text{ within each patch},\quad
 m(B)\ge b/k^2
\]
for a partition into patches, \(b,c>0\). Let \(\Pi\) average within patches. For \(k\) large enough that \(C/\sqrt k\le\min(1,cb/4)\),
\[
 \mathbb E|f(X)-\mathbb E[f(X)\mid\Pi X]|^2\le (2+16/(cb))\|g\|^2/k .
\]

## Why it works

**CHECKED.** In weighted coordinates the negative log density Hessian is \(kI-k^2 C_y\), with kernels integrated against the masses. Expand its form in differences. The row deficit costs at most \(C\sqrt k\|v\|^2\). Replace \(C_y\) by \(G\) in the difference term at half strength since \(2(v_i^2+v_j^2)\ge(v_i-v_j)^2\) and the spare diagonal contains the row sums of \(G-C_y\). This leaves \(k^2/4\) times the double integral of \(G(i,j)(v_i-v_j)^2\). On \(\ker\Pi\) it contributes at least \(cbk\|v\|^2/2\).

Association applied to \(\sum m_i g_i X_i\pm f\) yields posterior variance \(\le2\|g\|^2/k\) and predictor gradient bounded in norm by \(k\|Gg\|\le2\|g\|\). **CITED** Brascamp–Lieb on each affine fiber bounds the remaining variance by \(16\|g\|^2/(cbk)\). Predicting from exact patch means can only improve the error of the noisy means, by averaging out their independent noise.

## Limits

The row sum needs the leading constant one. Small posterior variance alone is insufficient. **CITED** the paper uses ferromagnetic covariance comparison with arbitrary applied fields. I did not check that input, the uniform boundary Green estimates or reconstruction in infinite volume.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, open.** Replace the scalar boundary by gauge-invariant smeared observables and test a uniform lower Hessian on directions orthogonal to patch data. A surviving flat winding variable or an error bound proportional to the number of fine pixels kills that compression. For a trace one must sum prediction errors over a full basis. This also compresses free fields and cannot separate SU(2) from U(1) alone.
- Continuum spatial Markov property of other interacting fields (2026-12-26) — **ARGUED, untested.** First test the posterior comparison for a vector-valued order parameter where association is unavailable.
