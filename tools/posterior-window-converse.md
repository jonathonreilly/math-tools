---
name: Posterior lists and disjoint noisy windows
does: Turn a global description deficit into a sharp high-rate obstruction to reliable decoding with short lookahead.
use_when: Past decisions can use future observations and errors in overlapping windows need not be independent.
kind: bound
field: Information theory
status: proved
checked: CHECKED by Codex · checked the counting exponent, label collision correction and chronological product
source: https://hexagonmath.org/2612.09592v1 · Two strong converses, second part, and sections on disjoint tests and the doubled coefficient
found: 2026-12-29
---

## Statement

PROVED. Let \(X^n\) be independent fair bits and \(Y=X\oplus Z\) with independent Bernoulli noise of parameter \(0<p<1/2\), independent of \(X\). An encoder sends \(M=f_n(X^n)\) in at most \(2^{nR}\) messages. Decision \(i\) is final using \(M,Y^{\min(n,i+d_n)}\). For \(R<1,\ 0\le d_n\le c\ln n,\ c>0\) and \(ca<2,\ a=-\ln(2\sqrt{p(1-p)})\), probability of getting every bit right tends to zero, including along any subsequence satisfying these bounds.

## Why it works

CHECKED. Divide into \(N\) blocks of fixed length \(s\) and \(\ell<s\) leftovers. Given message and true prefix, list block labels of probability above \(1/K\). Mark a start if mass outside is at least \(\tau\). The probability of at most \(uN\) marks is bounded by
\[
 \tau/u+2^{nR+N+N\log_2K+2usN+\ell-n+2s}.
\]
Markov controls excess unmarked misses. Otherwise encode the missed positions, literal missed blocks and list indices sequentially.

Take \(u=(1-R)/4\), then small \(\tau\), large \(K\) and still larger \(s\) with \(1+\log_2 K\le us\). At a mark restrict to unlisted labels. Two independent continuations collide in label with probability at most \(1/(K\tau)\), and their expected Hamming distance in \(L=s+d_n\) bits is at most \(L/2\). Choose \(\theta>0\) with \(ca(1/2+\theta)<1\). For large enough \(K\) a positive fraction differ in label at distance at most \((1/2+\theta)L\). The central binomial term gives noisy overlap at least \(\sqrt{p/(1-p)}e^{-a(1/2+\theta)L}/(L+1)\). Charge half that overlap on such pairs, times the retained mass.

## Limits

Greedily select nonoverlapping marked windows. Given the message, true prefix and past noise their conditional error is bounded below by the preceding constant times the overlap. The joint event of at least \(k\) selections and no errors costs at most \((1-P_{\min})^k\). Never condition in advance on future marks. With \(k\) of order \(n/L\) the exponent diverges. Send \(\tau\) to zero last. I did not check the optimal coding constructions. At \(R=1\) the source can be sent verbatim.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED · No direct use. A finite rate loss and independent future channel noise have no identified Wilson counterpart.
