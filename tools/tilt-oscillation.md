---
name: Canceling the angular drift of a log Laplace transform
does: Turn conditional radial independence into uniform two-sided density bounds by comparing radial slopes at angular extrema.
use_when: The separate slopes have nonsummable errors but the errors share a leading radial term.
kind: rigidity
field: Directional probability
status: proved
checked: Codex checked the moment bootstrap, the sign on the discarded event and the cancellation at extrema.
source: https://arxiv.org/pdf/2612.40526#page=5 §§4–5, especially (5.1)–(5.5), pp. 5–7
found: 2026-12-26
---

## Statement

**PROVED** (full-support case of Lemma 5.1). Let \(\mu\) be a probability of full support on \(S^{d-1}\), \(d\ge2\), and \(S\) the sum of \(n\ge2\) independent draws from it. Given \(A=\{R=|S|>c\}\), \(0\le c<n\), suppose \(R\) and \(U=S/R\) independent. For \(h(y)=\log\int e^{y\cdot x}d\mu(x)\), the oscillation of \(h(av)\) over unit \(v\) is bounded uniformly in \(a\ge1\). Thus \(M^{-1}\lambda\le\mu\le M\lambda\) for uniform probability \(\lambda\) and some finite \(M\). No initial density assumption.

## Why it works

Tilt the sample by \(e^{av\cdot S}\), writing \(Q\) for its normalized law. Set \(W(r)=(n^2-r^2)/(n(n-1))\), and \(B(t)\) the mean of \(W(R)\) under the conditional radial law on \(A\) reweighted by \(e^{tR}\). **CHECKED.** Independence of the draws under tilt gives \(1-|\nabla h(av)|^2=E_Q W\). On \(A\) average \(B(av\cdot U)\), on the complement \(W\ge W(c)\). Since \(B\) decreases, both dominate \(B(a)\). Full support gives uniform exponential suppression of \(A^c\) and \(v\cdot U\le1/2\) within \(A\) by comparing with all draws in a smaller cap.

For the rate, \(\Delta h\ge B(|y|)\) by the same identity. Integrating on the radius-\(a\) ball and using \(|\nabla h|\le1\) gives **CHECKED** \(B(a)\le d/a\), sufficient here without the sharp limit of §4. In the radial tilt let \(m_j=E(n-R)^j\). Then \(m_1=O(1/a)\), \(m_1'=m_1^2-m_2\) and \(m_2\) decreases. Integrate over \([a/2,a]\) to get \(m_2=O(a^{-2})\), hence \(|B'|\le2m_2/(n-1)\).

At either angular extremum \(\nabla h=sv\) with \(s\to1\) uniformly by cap concentration. First \(1-s=O(1/a)\) using \(B(a/2)\). On the good event the integral of \(1-v\cdot U\) is at most \(E_Q(1-v\cdot S/n)=1-s\). The derivative bound then gives \(s^2=1-B(a)+O(a^{-2})\). The common term cancels. The extreme values are Lipschitz in \(a\) and their derivatives wherever defined are the active slopes. Integrate their difference. Finally divide \(e^h\) by its angular mean. The normalized spherical exponential kernel tends to the identity weakly, so the ratio bounds pass to the measure.

## Limits

Full support matters. Two orthogonal circles can pass a high threshold while omitting most directions (§2). Constants depend on cap masses. The paper also proves uniformity by comparing nearly aligned samples with equality in arithmetic–geometric mean. The earlier support classification is outside this check.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, open as a test for comparing two pressures. For SU(2) represent staples by unit quaternions. Compare the derivatives of the two log partition functions after the extensive term is removed. An uncancelled term of order \(1/\beta\) fails an absolute integrability test. Check before using radial independence since adjacent staples share links and gauge invariance gives conjugation, not independent spherical draws. No uniform error estimate follows here.
