---
name: Hypercontractivity with predictable free coordinates
does: Price only unpredicted Fourier coordinates by allowing maxima on predicted fibres.
use_when: A spectral support can be guessed in order and the test stays small on the guessed fibres.
kind: bound
field: Analysis of Boolean functions
status: proved
checked: Codex checked both induction branches and the coefficient of the fourth moment.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000199-ajtai-linial-optimal/ajtai-linial-optimal.pdf (pp. 13–16, Definition 8.2, Proposition 8.3, Lemmas 8.4 and 8.7)
found: 2026-12-22
---

## Statement

**PROVED.** On the uniform sign cube write \(g=\sum_S a_S\prod_{i\in S}x_i\) with real coefficients. Let \(v\ge0\) and \(M_Qv(x)=\max_{y_{Q^c}=x_{Q^c}}v(y)\). A map \(C:2^{[n]}\to2^{[n]}\) is allowed if membership of \(i\) in \(C(S)\) depends only on \(S\cap[i-1]\). Then
\[
 \mathbb E[g^2v]\le\sum_S 3^{|S\setminus C(S)|}a_S^2 \|M_{C(S)}v\|_2 .
\]
For an indicator the last factor is the square root of the measure of its fibre enlargement.

**PROVED.** For sign-valued \(g\) with \(\sum |S|a_S^2\le K,\ K\ge1\), take \(0<\delta\le1/16,\ d=K/\delta\). Under \(\Pr(S)=a_S^2\), except on mass \(4\delta\), one can have both \(|C(S)|\le d e^{20\sqrt d}\) and \(|S\setminus C(S)|\le2\sqrt d\). Guess whenever the conditional inclusion probability reaches \(e^{-20\sqrt d}\).

## Why it works

**CHECKED.** Write \(g=u+x_1w\). Prediction of 1 is common to both branches. If predicted, replace \(v\) by its maximum over the first bit and average \(g^2\), getting \(u^2+w^2\). Otherwise replace \(v\) by its root mean square. Cauchy–Schwarz costs at most \(u^2+3w^2\) since its square exceeds the fourth moment by \(8w^4\). A maximum over later coordinates can move inside a mean square with an upper bound. Induct with the two restricted predictors.

**PROVED.** For the second assertion the source bounds the number of likely ordered tuples of spectral indices. For each fixed tuple of distinct indices the chance all are missed is at most the threshold to the tuple length by successive conditioning. I did not rederive the tuple estimate in §7. The fibre inequality then certifies a min-cut bound for sending mass to pivotal configurations.

## Limits

No peeking at current membership. A small *probability* of many misses cannot be inserted directly into the exponentially weighted sum. Truncate the expansion first and charge the discarded \(L^2\) mass separately.

## Tried on

- **Yang–Mills (2026-12-22), ARGUED, untested.** Apply only on an independent sign reference space for a center expansion. Compute a single enlarged bad event first. If a free choice of signs makes it occur on every fibre, the gain is gone. No direct estimate for the interacting law.
- **Fourier entropy–influence conjecture (2026-12-22), ARGUED, open.** A predictor gives an encoding of typical supports. Check the cost of the positions of missed indices. Paying \(\log n\) per miss does not give a dimension-free bound.
