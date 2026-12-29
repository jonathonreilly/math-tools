---
name: Relative mixing by revealing a separator in patches
does: Convert a bounded near-side likelihood and small mean increments on the far side into relative mixing of two extended events.
use_when: Even very rare assignments must be compared without dividing an absolute mixing bound by their probabilities.
kind: decay-and-gaps
field: Statistical mechanics
status: proved
checked: CHECKED by Codex by martingale orthogonality, conditional odds and the trace calculation
source: https://hexagonmath.org/2612.07015v1 §4, separating large sets by patches and Appendix B, separating large sets
found: 2026-12-26
---

## Statement

PROVED mechanism. CHECKED sufficient form. For finite-valued \(A=(A_1,\ldots,A_p), B,\Gamma=(G_1,\ldots,G_q)\) of full joint support assume \(A\perp B\mid\Gamma\). After any prefix of \(A\) is fixed use that conditional law throughout. For the next patch assignment \(D\) and the target \(B=b\), normalize both indicators to mean one, calling them \(W,F\). Let \(W_j,F_j\) be their conditional means given the first \(j\) patches of \(\Gamma\). Assume \(W_j\le C\) for all \(j\) and \(\sum_j E|F_j-F_{j-1}|\le\epsilon\), uniformly in those prefixes, assignments and \(b\). If \(C\epsilon\le1/2\), then
\[
\left|\log\frac{\Pr(A=a,B=b)}{\Pr(A=a)\Pr(B=b)}\right|\le2pC\epsilon .
\]

## Why it works

CHECKED. Conditioning on earlier \(A\) preserves the separation. Thus \(\operatorname{Cov}(W,F)=\operatorname{Cov}(W_q,F_q)=\sum_j E[\Delta W_j\Delta F_j]\). Nonnegativity gives \(|\Delta W_j|\le C\). This bounds the next conditional ratio minus one even for rare \(D\). Sum logs along the \(A\) chain. For a stationary chain with marginal \(\pi\) and lag kernel \(P^t\), a row ratio bounded above by \(e^b\) gives \(\operatorname{Tr}P^t\le e^b\) by summing the diagonal against \(\pi\).

PROVED in the Ising application. It suffices to control the two extreme \(B\) assignments if the odds of every \(a\) versus a bottom assignment are increasing in \(b\). Compare odds at the extremes, then sum over \(a\) to recover the denominator. This costs at most a factor four on the log bound.

## Limits

CITED near-side pinned cube ratio bound. The paper uses an unpinned large cube and monotonicity to pay for a mean increment even though earlier separator patches were exposed. Its \(p q e^{-\nu d}\) uses patches of correlation-length size. I did not audit the underlying exterior comparison. Counting cutoff-size patches leaves a divergent prefactor.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. Worth testing on fixed physical patches in the four rectangular Wilson transfers. For an order-free variant see [amplitude patches](amplitude-patches.md). For the original method kill the proposal if ordering of conditional odds fails or pinning costs grow with the cutoff. General Wilson traces lack the Ising sign property. No uniform patch estimate has been established.
