---
name: Dispersion of signed affine hashes in Hilbert space
does: Bound the expected largest output bin by the largest input character mass with no dimension factor.
use_when: The signs and bin shifts are linear characters and four-wise independence is unavailable.
kind: concentration
field: Boolean Fourier analysis
status: proved
checked: CHECKED by Codex by deriving the pair-collision and distinct-index estimates. No check of the cited stability or games theorems.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Direct-Proof-of-Optimal-Max-Cut-Hardness-September-23-2026/paper.pdf §6, hashing, applied in §7 step 3.
found: 2026-12-26
---

## Statement

PROVED · Let \(H\) be a finite binary vector space, \(s\ge1,\ h=2^s\), and \(c(q,z)\) vectors in a real Hilbert space for \(q\in H^*,z\in\mathbb F_2^s\). Take independent uniform \(L,J_1,\ldots,J_s\in H\). Set
\[
 U(z)=\sum_q(-1)^{q(L)}c(q,z+(q(J_i))_i),\quad
 w_q=\sum_z\|c(q,z)\|^2,\quad M=\sum_qw_q.
\]
Then \(\mathbb E\sum_z\|U(z)\|^2=M\). For \(M>0,\rho=\max w_q/M\) and arbitrary \(C,D>0\),
\[
 \mathbb E\max_z\|U(z)\|^2\le 2M\left[
 \sqrt{2\rho+2C^2/D^2+3D^4/h}+
 (C^{-1/2}+D^{-1})^2+h^{-1}\right].
\]
Thus a large expected peak forces a heavy character once \(C,D,h\) are taken large in that order.

## Why it works

PROVED · Write \(A_p(u)=\sum_{q,z}(-1)^{q(u)+p\cdot z}c(q,z)\).
Inversion gives \(U(z)=\mathbb E_p(-1)^{p\cdot z}A_p(S_p)\) for uniform \(p\) and \(S_p=L+\sum p_iJ_i\). Zero out whole rows with \(\mathbb E_u\|A_p\|^2>CM\), then values above \(D\sqrt M\) in norm. The mean over \(p\) of discarded norms at \(S_p\) dominates every bin error. Its expectation is at most \(\sqrt M(C^{-1/2}+D^{-1})\) and variance at most \(M/h\) by pairwise independence. Each remaining row loses at most \(C\sqrt M/D\) in each Fourier coefficient, so the new masses sum to at most \(M\) with maximum at most \(2M(\rho+C^2/D^2)\).

CHECKED · The sum of fourth powers uses three uniform indices with \(p_4=p_1+p_2+p_3\). Repeats require a collision among the first three, costing at most \(3D^4M^2/h\). Otherwise the first three affine samples are independent and the fourth is their sum. Orthogonality forces all four characters equal. Take absolute values before extending to all triples. Pairwise Cauchy–Schwarz on pairs 12 and 34 gives at most the sum of squared new masses. Take the square root and combine with discarded error. The total energy identity follows directly by averaging over \(L\).

## Limits

No simultaneous bound over arrays chosen after seeing the shifts. Without the sign randomization even the mean energy identity can fail. A single character in one bin attains \(M\).

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no direct use. Independent binary shifts could apply to an auxiliary ensemble of center twists. First test whether the neutral contribution already carries fixed mass. If so the dispersion hypothesis fails. Suppressing charged bins alone misses neutral excitations.
