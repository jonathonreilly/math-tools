---
name: Moment tilting past a superexponential cost
does: Extracts a finite deviation law from moments whose common propagation cost diverges on the chosen scale.
use_when: All positive multiples of a growing moment order carry the same dominant loss.
kind: comparison
field: Nonequilibrium probability
status: conditional
checked: Codex derived the local probability limits using two tilts and checked the scale of the unsupported error
source: https://arxiv.org/pdf/2612.37355 §II.B (15)–(26) pp. 4–5 and Appendix B (B13)–(B18) pp. 10–11
found: 2026-12-29
---

## Statement

ARGUED in the source. CHECKED conditional version. Let \(0\le Y_X\le1\) and for every fixed \(s>0\) assume
\[
X^{-1}\log E Y_X^{sX}=-A_X-\log s+o(1)
\]
as integer \(X\to\infty\), with a common \(A_X\). For \(h=-\log Y_X\) (infinite at zero), the probability measure tilted by \(Y_X^X/EY_X^X\) has local rate \(h-1-\log h\) at finite \(h>0\). More precisely, for \(h_0>0\),
\[
\lim_{\epsilon\downarrow0}\limsup_{X\to\infty}
\{X^{-1}\log\Pr(|h-h_0|<\epsilon)+A_X\}=1+\log h_0
\]
and the liminf agrees. For the tilted law omit \(A_X\) and subtract \(h_0\) on the right.

## Why it works

CHECKED. Under a tilt of order \(sX\), the limiting normalized log moment generating function of \(Xh\) at \(\xi<s\) is \(-\log(1-\xi/s)\). Small positive and negative \(\xi\) give exponential concentration at \(1/s\) by Markov's inequality. Choose \(s=1/h_0\). On the window the inverse factor is between \(e^{sX(h_0-\epsilon)}\) and \(e^{sX(h_0+\epsilon)}\). Multiply by the normalizer and let the width shrink. For integer-only moment inputs squeeze \(s\) between nearby fixed orders using monotonicity.

CITED. KMP duality identifies the integer moment of the transferred energy fraction with the probability that all dual particles reach the target half-line. ARGUED. The proposed single-cluster asymptotic gives \(A_X=\log(X^2/(2eT))\) when \(T=o(X)\) at bond rate two.

## Limits

ARGUED. Appendix B estimates selected split and recombination histories. Its factor \(X(2T/X)^2\) need not vanish when \(T=X^{3/4}\), although it is sublinear. A bound on the log of the full correction is needed. Window asymptotics alone do not establish pointwise density asymptotics.

## Tried on

- ARGUED · Yang–Mills (2026-12-29), no direct use. A common cost could cancel between replica moments, but errors of order \(o(X)\) need not be smaller than the fixed pressure target. Check the error scale before using a tilt.
