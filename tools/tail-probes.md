---
name: Interpolating infinite bases with prefix counts and tail extrema
does: Build incomparable families stable under balanced finite changes with an interpolation rule even at opposite infinite endpoint limits.
use_when: An infinite exchange construction needs maximal extensions inside every subset and finite swaps alone cannot give them.
kind: construction
field: Infinite matroid theory
status: proved
checked: Codex checked the stopping deletion, limiting lower endpoint and single-change Lipschitz bound by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Counterexample-to-the-Infinite-Matroid-Packing-Covering-Conjecture-September-24-2026/paper.pdf (§4, interpolation and positive pools) https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Counterexample-to-the-Infinite-Matroid-Packing-Covering-Conjecture-September-24-2026/build/sections/04-local-bases.tex#L19-L273
found: 2026-12-28
---

## Statement

PROVED. Partition a countable set into nonempty finite \(W_m,\ m\ge0\), with \(|W_m|\ge2\sum_{i<m}|W_i|\) for \(m\ge1\). Take \(T,T^c\) both of positive limsup block proportion. Work on the class of \(X\) differing from \(T\) by a set of vanishing block proportion. Put \(V_n=\bigcup_{m<n}W_m,\ c_n=|V_n|,\ d_m=(|X\cap W_m|-|T\cap W_m|)/|W_m|\) and
\[
 f_n(X)=|X\cap V_n|-|T\cap V_n|+c_n(\sup_{m\ge n}d_m+\inf_{m\ge n}d_m).
\]
Write \(\ell(X)=\liminf f_n(X)\). The rule \(-1<\ell(X)\le0\) selects an antichain invariant under balanced finite changes. If \(I\subseteq Y\) in this class satisfy \(\ell(I)\le-1,\ell(Y)>0\), the interval contains a selected set. Complementation replaces the rule by \(0\le\limsup f_n<1\) relative to \(T^c\).

## Why it works

Inclusion raises each probe by at least the added prefix count. A single change in the tail costs at most \(2c_n/|W_m|\le1\). Finite net change eventually shifts every probe by that exact integer. A finite endpoint can therefore be rounded into the half-open interval.

For opposite infinities descend from \(Y\). At stage \(j\), leave the set alone if some \(f_n\le0,\ n\ge j\). Else delete available points outside \(I\) from sufficiently late blocks in order until such a witness occurs. Start late enough that \(2c_j\sup_{m\ge M}|(Y\setminus I)\cap W_m|/|W_m|<2^{-j}\). Deleting everything eligible would reach a finite modification of \(I\). Each fixed probe is continuous along this process by the uniform tail bound of the gap, so a finite stop exists.

CHECKED. At a stopping deletion all probes with \(n\ge j\) remain at least \(-1\). For any sufficiently large \(n\), later stages \(j>n\) cost in total at most \(2^{-n}\). Witnesses persist by monotonicity. Thus the intersection has lower limit in \([-1,0]\). If it equals \(-1\), add one missing element to reach zero.

## Limits

The local antichain alone is not a matroid. For global maximality the paper also places complementary classes so that each infinite-gap interval has a basis below, inside, or above it. When the lower endpoint is independent these alternatives give respectively that endpoint, a basis between them, or independence of the upper endpoint. I did not replay the entire transfinite assembly.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, no use seen. The future supremum and infimum can dominate any finite prefix and provide no local positive transfer kernel.
- Infinite matroid intersection (2026-12-28) — PROVED use. To test an extension to more constrained matroids first check whether every balanced swap must be allowed. Dependence on a particular finite circuit spoils this rule.
