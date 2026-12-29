---
name: Counting occupied scales by rational height
does: Bound how many dyadic scales can see any bounded-height linear combination of a fixed real vector without a Diophantine assumption.
use_when: Tiny divisors occur at unpredictable scales and the rational coefficients can change at every step.
kind: counting
field: Harmonic analysis and linear algebra
status: proved
checked: CHECKED by Codex, integer minors, factor separation and geometric tail
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-L3-bound-for-the-trilinear-Hilbert-transform-October-5-2026/paper.pdf §3, rational heights and occupied scale ranges
found: 2026-12-26
---

## Statement

**PROVED** Let \(d\ge1,\ B\ge2,\ \xi\in\mathbb R^d\). Write \(\mathcal A\) for the set of rational \(d\)-vectors with each entry \(p/q,\ |p|,q\le B,\ q\ge1\) in integers, and put \(E=\{|a\cdot\xi|:a\in\mathcal A,\ a\cdot\xi\ne0\}\). Put \(H=d! B^{d^2+d},\ R=4dH\). The positive magnitudes lie in at most \(d\) intervals \([s,Rs]\). For \(r_n=r_0 2^{-n},\ r_0>0,\ n\in\mathbb Z,\ l=1,2,\ 0<\alpha\le\beta\), at most
\(d(2+\log_2(R\beta/\alpha)/l)\) indices have some \(r_n^l v\in[\alpha,\beta]\), \(v\in E\). For \(u>0\),
\[
 \sum_n\max(\{r_n^l v:v\in E,\ r_n^l v\le u\}\cup\{0\})
 \le4d(2+\log_2R)u .
\]

## Why it works

**CHECKED** A minimal dependence involves at most \(d+1\) vectors. Clear denominators separately in each, multiplying by at most \(B^d\). Each integer entry is at most \(B^d\) using the product of the other denominators. Signed maximal minors in independent rows give nonzero coefficients at most \(d!B^{d^2}\). Undoing the scaling gives integer coefficients at most \(H\). In a list of evaluations separated successively by factors greater than \(R\), the largest term in a minimal dependence beats the other \(d\) terms together. Thus greedily taking the least uncovered magnitude stops by rank \(d\). Count indices on the logarithmic line. In each unit dyadic bin the eligible maxima have a geometric majorant summing to at most \(4u\).

## Limits

**CHECKED** This counts occupied scales. The first may be arbitrarily remote, for instance \(\xi=(1,1+2^{-m})\). The same vector must serve at every scale. Allowing a fresh vector of dimension one at each scale permits a hit every time.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26) · No direct use seen. Renormalized coupling data change with scale. A fixed finite vector of bare parameters is insufficient without the bounded-height representation of the tested combinations.
- **ARGUED** Small divisors in quasiperiodic dynamics (2026-12-26) · Test one bounded Fourier order at a time. The estimate controls a sum of clipped maxima, not the product of repeated divisors.
