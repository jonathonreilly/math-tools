---
name: Resampling a near-optimal shortlist
does: Bounds bad events at adaptively selected indices using only a tail for the number of near minimizers.
use_when: Counting all possible sites is too expensive and conditioning on the selected site biases the environment.
kind: concentration
field: Random optimization
status: proved
checked: Codex checked the two inclusions and single-site independence
source: https://hexagonmath.org/2612.05859v1 §§1.5, 4.2, pp. 5, 13
found: 2026-12-22
---

## Statement

PROVED in the cut setting · CHECKED general version. Let \(d_j\) be random deficits on a finite set and \(N(a)=\#\{j:d_j\le a\}\). For each event \(E_j\) of probability at most \(p\), suppose a separately coupled vector \(d^{(j)}\) has the original law, is independent of \(E_j\), and satisfies \(\max_i|d_i-d_i^{(j)}|\le b\) almost surely. No joint independence between copies is needed. For \(D>0\),
\[
 \Pr(\exists j:d_j\le a,\ E_j)\le pD+\Pr(N(a+2b)\ge D).
\]

## Why it works

CHECKED · On the complement of the count tail, a selected \(j\) has new deficit at most \(a+b\), and the entire new list at \(a+b\) lies inside the old list at \(a+2b\). Factor out \(p\) before summing. By equality in law the sum remaining is \(E[N(a+b)1_{N(a+b)<D}]\le D\). The paper replaces up to \(2t\) letters, moving each of two optimal scores by at most \(2t\), hence \(a,b,a+2b=2t,4t,10t\).

## Limits

This needs a count at the enlarged tolerance and a simultaneous bound over all competitors for each edit. If the edit bound fails with probability \(\delta_j\), add \(\sum_j\delta_j\). I did not verify the multiscale cut count in §§8–10 or the final variance theorem.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · Open. Index candidate winding defects by coarse locations and resample one block from independent update randomness. Test if the number of near-minimal locations at enlarged tolerance stays below the inverse bad-event probability as the mesh shrinks. Directly refreshing interacting links independently changes the law. A conditional version needs a uniform conditional bad-event bound.
- Fluctuations of first-passage percolation · ARGUED · Try bounding bad edges on near-geodesics when a transverse cut admits few near minimizers.
