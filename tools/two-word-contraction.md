---
name: Uniform projective forgetting by two alternative words
does: Bound pressure increments exponentially using blocks containing both orders of a pair of transfer matrices.
use_when: A strongly contracting product depends on a parameter but one short block contains every candidate.
kind: decay-and-gaps
field: Random matrix products
status: proved
checked: Codex checked the cross ratios, conditional moment bound and first successful block cost by hand.
source: https://hexagonmath.org/2612.07525v1 §4.1, pp. 6–7
found: 2026-12-27
---

## Statement

**PROVED** in the recorder application. **CHECKED** Sufficient stationary version. Let positive a,b satisfy a+b ≥ 1. Use matrices A = [[a,a],[0,1]]/max(1,a), B = [[1,0],[b,b]]/max(1,b). For a stationary binary word assume each disjoint block of L letters, conditional on its past, contains both adjacent patterns AB and BA with probability ≥ p > 0. Put G_n = 1ᵀ M_n⋯M₁ 1 with both entries of 1 equal to one, I_n = E log(G_{n+1}/G_n). Then I_n tends to lim E log G_n/n with error ≤ C(n+2)[1−p(1−q)]^{floor(n/L)}, q = (√3−1)/(√3+1), C depending only on p,L.

## Why it works

**CHECKED** Ratios of diagonal product to off-diagonal product of AB, BA are 1+1/b, 1+1/a. One is ≤ 3. In log ratio coordinates positive matrices of cross ratio R ≥ 1 have image diameter log R and maximal derivative (√R−1)/(√R+1) by differentiating the fractional linear action. All letters are nonexpanding and final log mass gain is 1-Lipschitz. Compare I_{n+1} to I_n by stationarity on a common suffix. With J ≥ 1 good blocks the difference of gains is ≤ log(3) q^{J−1}. For J = 0 use 1 ≤ G_k ≤ 2^{k+1}. The lower bound follows from preserving or increasing (a,b) when both are ≤ 1, a shared unit diagonal when only one is large, and column sums otherwise. Conditional expectation bounds E q^J by the displayed geometric factor. Sum the differences and use Cesàro convergence.

## Limits

**ARGUED** No independence needed. The order-two cone and the conditional block probability are essential here. This controls log growth, with no automatic bound on periodic traces or their multiplicities. I did not audit the recorder's reducible-class reduction.

## Tried on

- Yang–Mills (2026-12-27) — ARGUED, worth testing on a decomposition into positive transfer channels at fixed physical thickness. Demand a uniform diameter bound and a uniform chance of seeing a contracting word, then bound the trace tail. A lower probability vanishing with boundary area or a surviving abelian flux mode kills that version. Open.
