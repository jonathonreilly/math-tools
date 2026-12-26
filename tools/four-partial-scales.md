---
name: Four exceptional scales for intersecting tree covers
does: Control the fragmentation of a central frequency window independently of the number of positive and negative covers.
use_when: Each coordinate has its own nested spatial intervals but every frequency window narrows at the same rate.
kind: multiscale
field: Time-frequency analysis
status: proved
checked: CHECKED by hand here, the scale contraction and the two extrema over all families.
source: https://arxiv.org/pdf/2612.39957 §10.3, Lemma 10.1, pp. 54–55, applied with Lemma 9.1
found: 2026-12-26
---

## Statement

**PROVED.** Fix \(x,a\in\mathbb R\) and consecutive dyadic scales \(T\). For each coordinate \(j\), let \(L_j(x,T)\) be nested dyadic intervals of length \(\beta_jT\) containing \(x\), with fixed dyadic \(\beta_j>0\). A tree of that coordinate with interval \(J\) and frequency \(b\) covers \((u,t)\) at scale \(T\) if
\[
 L_j(x,T)\subset J,\qquad t|u-b|\le10^4.
\]
Test on \(C_T=\{T\le t<2T,\ t|u-a|\le0.01\}\). Intersect the unions of any finite list of required finite tree families, excluding every tree in any finite list of forbidden families. Each family has one coordinate. The scales where the result covers all of \(C_T\) are consecutive, possibly empty. At most four scales have partial nonempty coverage.

## Why it works

**CHECKED.** Transfer one point to \(T'<T\) with \(t'=tT'/T\) and fixed \(s=t(u-a)\). Then \(s+t'(a-b)\) lies between \(s\) and \(s+t(a-b)\). Spatial containment persists. Thus meeting and full coverage are both downward closed for each union. One meeting gives \(|a-b|\le(10^4+0.01)/T\), so that same tree covers all at \(T'\le T/4\) by \(0.01+(10^4+0.01)/2<10^4\).

For the required families use the minimum of their last full scales and the minimum of their last meeting scales. These differ by a factor at most four. For exclusions use both maxima instead. Only these two transition bands can be partial, each containing at most two dyadic levels. Extend geometric scales below the tested range before taking extrema and ignore vacuous lists.

## Limits

**ARGUED.** Arbitrary holes in the admissible scales can destroy consecutiveness. This lemma assembles separately selected trees but supplies no norm estimates. I did not check the entire tree-selection proof.

## Tried on

- **Yang–Mills (2026-12-26), ARGUED, untested.** For a multiscale decomposition of momentum restrictions, test if all constraints share one frequency width after rescaling. A moving center or a nonnested block invalidates the four-exception conclusion.
