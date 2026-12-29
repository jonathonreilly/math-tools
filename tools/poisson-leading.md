---
name: Signed Poisson sampling with leading coefficient near one
does: Preserve weighted coordinate energies in a subspace with a small relative loss and a separate quadratic error.
use_when: A fixed Rosenthal constant on the leading term would prevent arbitrarily small distortion.
kind: bound
field: Probability in Banach spaces
status: proved
checked: CHECKED by Codex, independent increment estimate, absorption, Poisson limit and weighted variance exponent
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Subpolynomial-dimension-reduction-in-Lp-September-23-2026/paper.pdf §7, nearly additive moments and variance error, Appendix B
found: 2026-12-26
---

## Statement

**PROVED** For a bounded measurable \(h:\Omega\to V\subseteq\mathbb R^E\) supported on a set of finite measure \(M\) under \(\nu\), \(V\) a linear subspace and \(E\) finite, let \(S\) be the sum of a Poisson(\(M\)) number of independent samples of \(h\) from the normalized restriction, each given an independent uniform sign. Use zero if \(M=0\). Then \(S\in V\). Set \(m_e=\int |h_e|^q d\nu,\ a_e=\int |h_e|^2d\nu\). For \(q>2,\ \epsilon>0\),
\[
 0\le E|S_e|^q-m_e\le\epsilon m_e+C_{q,\epsilon}a_e^{q/2}.
\]
For any probability weights \(\sigma\) the average error is thus at most
\[
 \epsilon\sum_e\sigma_e m_e+C_{q,\epsilon}(\max_e a_e)^{q/2-1}\sum_e\sigma_e a_e.
\]
In particular a pointwise standard deviation budget \(O(H)\) and weighted mean square \(O(1)\) cost only \(O_{q,\epsilon}(H^{q-2})\) in the remainder.

## Why it works

**CHECKED** For a symmetric sign, the average of \(|x\pm y|^q\) is at least \(|x|^q+|y|^q\) by Jensen on the squares. It is bounded above by
\[
 |x|^q+(1+\epsilon')|y|^q+C_{q,\epsilon'}|x|^{q-2}|y|^2 .
\]
Divide by \(|x|^q\) when \(x\ne0\). Taylor at zero in \(y/x\), the limiting leading coefficient one at infinity, and compactness on the remainder give this inequality. For independent symmetric increments let \(A\) be the final \(q\)-moment. Each partial sum is a conditional expectation of the total, so iterating costs at most \(C A^{1-2/q}\sum_j E|X_j|^2\) in the error. Young absorbs \(\theta A\), choosing \((1+\epsilon')/(1-\theta)\le1+\epsilon\). For the Poisson limit activate each of \(N>M\) trials with probability \(M/N\), leaving the summed individual moments exactly \(m_e,a_e\). The count has exponential moment at one at most \(\exp(M(e-1))\), so bounded jumps give uniform integrability. Finally sum the coordinatewise inequalities with the specified weights.

## Limits

**CHECKED** The coefficient near one is useful only when the quadratic remainder is small compared with the leading energy. Constants may grow as \(\epsilon\) decreases. No independence of coordinates is required. Independently sampling each coordinate can destroy \(V\).

## Tried on

- **ARGUED** Yang–Mills (2026-12-26) · No direct use. Wilson plaquette terms share links. Independent signs and Poisson counts do not represent their joint law.
- **PROVED** Nearly isometric embeddings (2026-12-26) · Worked after [overlapping truncations](truncation-ramp.md), where the leading moment grows like \(\ell^{q+1}\) and the quadratic remainder is of smaller order. A large fixed multiplicative loss would persist after rescaling.
