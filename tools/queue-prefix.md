---
name: Local inversion of finite FIFO blocks
does: Recovers the arrival law below a time horizon from departures below that horizon, including simultaneous arrivals.
use_when: The observation alternates a maximum with independent additive noise and global transforms lose the truncation.
kind: rigidity
field: Queueing and information theory
status: proved
checked: CHECKED by Codex for local inversion, the off-diagonal rectangles and the residual diagonal.
source: https://hexagonmath.org/2612.07639v1 §5, Lemma 5.1 and Proposition 5.2, p. 9
found: 2026-12-28
---

## Statement

**PROVED.** Let \(0\le R_1\le\cdots\le R_n\) have a finite signed input measure, and let independent i.i.d. nonnegative services of law \(F\), independent of the input, have lower support endpoint zero. Set \(D_0=0,\ B_i=\max(R_i,D_{i-1}),\ D_i=B_i+S_i\). If the joint output measure of the departure vector vanishes on \(D_n<H\) for \(H>0\), the input measure vanishes on \(R_n<H\). Hence the full output determines the full input.

## Why it works

**CHECKED.** First, if \(\sigma*F=0\) below \(H\), the Laplace moments of \(\sigma\) at integers \(\ell\) have magnitude at most \(\|\sigma\|_{\rm TV} e^{-\ell(H-\delta)}/F([0,\delta])\) for \(0<\delta<H\). For the pushforward by \(x\mapsto e^{-x}\), these are ordinary moments. The Laurent series of its Cauchy transform continues to \(|z|>e^{-(H-\delta)}\), real on the positive real portion. Poisson inversion there gives zero measure, then let \(\delta\downarrow0\).

Apply this to the last coordinate with arbitrary prefix-output events fixed, recovering zero joint law of the prefix and \(B_n\) below \(H\). For \(x<H\), impose \(B_n\le x,\ D_{n-1}<x\). This is the prefix experiment with \(R_n\le x\), truncated at \(x\). Induction makes its prefix marginal vanish on \(R_{n-1}<x\). Subtract at \(u<v<H\) on \(R_{n-1}<u\), recovering zero measure for \(u<R_n\le v\). Rational rectangles exhaust the strict part. Applying induction at \(H\) to the prefix with \(R_n<H\) now gives its zero marginal. The remaining set \(R_n=R_{n-1}\) is a graph, so its marginal identifies it.

## Limits

**CHECKED.** Independence of future services is essential to the convolution step. At positive service floor even the first horizon shifts. The theorem is injectivity without stability. The paper subsequently uses compatible finite inverses to force a regenerating schedule, which I did not verify in full.

## Tried on

- **Yang–Mills (2026-12-28), ARGUED.** No compatible ordered max recursion seen. In queueing, a quick falsifier of product departures is negativity of a recovered two-packet input measure.
