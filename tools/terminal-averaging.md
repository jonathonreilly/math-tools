---
name: Smoothing a cut with prescribed terminals and paired residual bits
does: Obtain a small variance channel while imposing a fixed parity pattern and exact pairwise equality.
use_when: The local constraints have exponentially small probability but the sample space is permutation transitive.
kind: concentration
field: Matching and semidefinite complexity
status: proved
checked: CHECKED by Codex for the two overlap distributions and the multiplicity argument. No explicit minimum cell size computed.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Exponential-PSD-rank-of-positively-shifted-matching-matrices-October-5-2026/shifted-matching-psd.pdf §2, local averaging, applied to matching cells in §6.
found: 2026-12-26
---

## Statement

PROVED · Fix even \(d\ge2\). For sufficiently large even \(k\) and \(b\in\{0,1\}\), take the unique \(w\in\{k/2,k/2+1\}\) of parity \(b\). Let \(X\) be the \(w\)-subsets of \([k]\). Choose uniformly an ordered list of \(d\) distinct terminals and a perfect matching of the rest, together called \(m\). For fixed \(y\in\{0,1\}^d\) of parity \(b\), average a real matrix function \(f\) uniformly on those sets with terminal bits \(y\) and equal bits on every matched pair. Call this \(T_y^m f\). Then
\[
 \mathbb E_m T_y^m f=\mathbb E_X f,\qquad
 \mathbb E_m\|T_y^m f-\mathbb E_X f\|_F^2
 \le O_d(k^{-1/4}\sqrt{\log(k+2)})\mathbb E_X\|f-\mathbb E_X f\|_F^2 .
\]
No dependence on matrix dimensions. Uniform \(X\) is used on the right.

## Why it works

CHECKED · Put \(s=|y|,\ h=(k-d)/2,\ g=(w-s)/2\). Pick \(g\) whole pairs. Permutation symmetry gives the marginal. Two independent selections on the same \(m\) have overlap \(w-2j\) with probability \(P_j=\binom gj\binom{h-g}j/\binom hg\). Independent uniform \(w\)-sets give \(Q_j=\binom w{2j}\binom{k-w}{2j}/\binom kw\) there. Within each class the densities are constant. Thus for scalar \(T:f\mapsto(m\mapsto T_y^m f)\),
\(\operatorname{tr}((T^*T)^2)=\sum_{j=0}^{\min(g,h-g)}P_j^2/Q_j\).
The central coefficient ratio \(\binom kw/\binom hg^2=O_d(\sqrt h)\). For \(u=g,h-g\), bound \(\binom uj^2/\binom{2u}{2j}\) by a constant times \(\sqrt{(u+1)/((j+1)(u-j+1))}\) via central binomial coefficients. Summing gives \(O_d(\sqrt k\log(k+2))\).

A nonconstant eigenspace orthogonal to constants is permutation invariant. Diagonalize \(k/2\) disjoint transpositions. A mixed sign pattern has at least \(k/2\) conjugate patterns. Otherwise products of two disjoint transpositions act trivially, hence so do three-cycles by cancelling a common spare transposition. Even permutations are transitive on the slice, impossible for a nonzero centered space. Divide the trace bound by \(k/2\) and take the square root. Sum entrywise.

## Limits

The terminals are fixed in number before \(k\) grows. Atypical cut sizes need new estimates. This is an average over matchings, without a worst-case conditional guarantee.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no direct use. The trace-versus-multiplicity argument is worth testing only after removing singlets. A translation-invariant scalar mode may have multiplicity one. Randomly pairing arbitrary links also changes the Wilson geometry.
