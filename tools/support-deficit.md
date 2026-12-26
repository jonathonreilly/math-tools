---
name: A sharp parity correction for missing marginal mass
does: Find a supported subset whose omitted marginal mass is at most the integer bipartition bound divided by the ground-set size.
use_when: Averaging bounds a cost by n/4 but the optimum needs the missing quarter-unit in the numerator for odd n.
kind: bound
field: Hypergraph scheduling
status: proved
checked: Codex checked the two quadratic estimates, the strict inequalities at the endpoints and the extremizer.
source: https://arxiv.org/pdf/2612.40553#page=31 Theorem 43, PDF pp. 31–32, especially the odd ground-set argument
found: 2026-12-26
---

## Statement

**PROVED** inside Theorem 43. Let \(A\) have any probability law on subsets of \([n]\), \(n\ge1\), with \(y_i=\Pr(i\in A)\). Some set of positive probability satisfies
\[
 C(A)=\sum_{i\notin A}y_i\le c=\lfloor n^2/4\rfloor/n.
\]
**CHECKED.** Uniform subsets of size \(\lfloor n/2\rfloor\) attain equality. For even \(n\), average \(C\) to get \(\sum y_i(1-y_i)\le n/4\). For \(n=1\) take the full set when possible.

## Why it works

Let \(n=2m-1\ge3,\ h=m-1,\ a=h/(2n)\), so \(c=h/2+a\). Suppose every supported cost exceeds \(c\). Write \(e_i=y_i-1/2,\ s=\sum e_i\). Then
\(0<EC-c=1/(4n)-\sum e_i^2\), hence \(\sum|e_i|<1/2\).
This forces \(|A|\le m\) and \(E|A|>m-1\). For a supported \(m\)-set the omitted sum \(t\) of deviations exceeds \(a\), and \(2t-s<1/2\), so \(-1/(2n)<s<1/2\).

**CHECKED.** Put \(P=(1/2-s)(s+1/(2n))>0\). Splitting Cauchy–Schwarz over the set and complement gives
\[
 EC-c\le 1/(4n)-t^2/h-(s-t)^2/m
 <1/(4n)-a^2/h-(s-a)^2/m=P/m
\]
since the subtracted quadratic minimizes at \(hs/n<a\). Conversely, for \(k=m-|A|\ge1\), the omitted deviation exceeds \((s-1/2)/2\), so \(C-c>(k-1)/2+(s+1/(2n))/2\ge k(s+1/(2n))/2\). At \(k=0\) use the assumption. Average using \(Ek=1/2-s\) to get at least \(P/2\), impossible.

## Limits

The cost must use the law's own marginals. For maximal scheduling normalize optimal duration to one, sample an optimal active set and delete its highest-demand member, preferring a fixed global maximizer in ties. The remaining set omits that maximizer. Time spent entirely inside the original set is bounded by its last finisher's demand, all other time by outside demands. Replacing the latter marginals by deletion marginals costs at most one minus the maximal demand. This gives \(1+c\) with \(n=N-1\). No check of the separate planar interference inequalities.

## Tried on

- Yang–Mills (2026-12-26) — No direct use. ARGUED, failed for a generic block choice since the guaranteed loss grows linearly in the number of blocks. The existence of one favorable subset does not bound an exponential average.
