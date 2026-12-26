---
name: Poisson matching with local avoidance
does: Construct distinct representatives avoiding sparse local failures while retaining relative upper bounds for joint outputs.
use_when: Greedy choices collide and conditioning on global success would overwhelm rare target probabilities.
kind: construction
field: Probabilistic combinatorics
status: proved
checked: CHECKED by Codex for the coupling of disjoint exploration leaves and the integrated target factor.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-hypercube-Ramsey-number-has-linear-order-September-23-2026/paper.pdf §3, clock lemma, steps 1–8
found: 2026-12-26
---

## Statement

**PROVED.** For a sequence of finite row systems let each output have a label in \([g]\) and optional finite side data, full law \(\widehat p_a\), label law \(p_a\), and \(\log g=O(n)\). For fixed \(B\ge1\) take sufficiently large constants \(A,P\) depending on \(B\). Assume \(p_a(y)\le n^{-A}\), \(\sum_a p_a(y)\le10^{-8}\). Each forbidden predicate reads at most \(n^B\) rows, each row occurs in at most \(n^B\) predicates, and each fails with probability at most \(n^{-P}\) under the independent laws. There is a random assignment with all labels distinct and all failures avoided such that any prescribed outputs on at most \(n^B\) rows have probability at most \((1+o(1))\) times their product probability, uniformly for fixed parameters and bound on \((\log g)/n\).

## Why it works

Remove outputs making an incident failure more likely than \(n^{-P/2}\) when pinned. This costs at most \(n^{B-P/2}\) per row. Equalize column masses to \(\theta=\lceil10^{-6}g\rceil/g\) with dummy rows. Put independent Poisson clocks of rate \(p_a(y)\) on row-label edges using the adjusted probabilities, mark with conditional outputs and accept a match if both ends are free. Run to \(T=K\log n\), choosing \(K\) large before \(A,P\).

Explore earlier arrivals backwards from a test, capping active vertices at \(\lceil n^{0.1K}\rceil\). Forbid bad terminal records, unmatched real rows and oversized explorations. **CHECKED.** Disjoint active sets can share only absence requirements. Delaying clocks to impose those absences preserves every already occurring distant record. Conditioning on avoiding such records cannot increase the tested record's probability. Decreasing arrival paths cost \(T^j/j!\) at length \(j\), with alternating outgoing rates \(1,\theta\). The paper uses inserted paths, the one-pinned trimming and concentration to bound bad-record mass touching each vertex by \(n^{-0.6K}\). A conditional local lemma then costs \(\exp(O(n^{B-0.5K}))\) on queried records.

For prescribed matches insert the required arrivals first, extracting their *full* marked product. Delete target endpoints and track free masses by \(z'=-zq,\ q'=-\theta zq,\ z(0)=q(0)=1\). **CHECKED.** Avoiding outside matches to each target until \(t\) contributes approximately \(\exp(-\int_0^t(q+\theta z))=z(t)q(t)\). Its time integral is \(1-z(T)\le1\). Even the tracking failure term carries the target product.

## Limits

No exact marginals. The constants allow much lower column load than [calibration](calibrated-injection.md). I did not verify the full exploration size tail or concentration under every short insertion.

## Tried on

- **ARGUED — Yang–Mills (2026-12-26), no direct use.** Clock deletion works because rejected arrivals become irrelevant forever. Heat-bath links can update repeatedly, so that deletion rule fails at the first revisit.
