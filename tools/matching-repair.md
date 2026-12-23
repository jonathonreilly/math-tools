---
name: Repairing edge deficits by matching marginals
does: Converts local fallback requirements into simultaneous probabilities using only small odd sets and row sums.
use_when: One candidate loses on some edges and a disjoint family can rescue them.
kind: construction
field: Combinatorial optimization
status: proved
checked: Codex checked the odd-set bound and augmentation event
source: https://hexagonmath.org/2612.05844v1 §§4.1, 4.4, Proposition 1 and Lemma 5
found: 2026-12-22
---

## Statement

PROVED in the paper's specialization · CHECKED in this general form. On a finite simple graph let \(m_e\ge0,\ W_i=\sum_{e\ni i}m_e\le1\). Fix an odd integer \(s\ge3\). Suppose
\[
 0\le p_{ij}\le\min\{m_{ij},(1-1/s)2m_{ij}/(W_i+W_j)\},
\]
with \(0/0=0\), and \(\sum_{e\subset S}p_e\le(|S|-1)/2\) on all smaller odd sets. For any designated matching \(F\), some distribution of matchings has marginals at least \(p_e\) everywhere and at least \(1-W_i-W_j+2m_{ij}\) on \(ij\in F\).

## Why it works

CHECKED · For positive edges \(2/(W_i+W_j)\le(1/W_i+1/W_j)/2\). Summing normalized weights inside a set of size \(r\) gives at most \(r/2\). For \(r\ge s\) the factor \(1-1/s\) pays the odd-set deficit. Degrees follow from \(m\). CITED · Edmonds' matching polytope theorem realizes the initial marginals exactly. Add free pairs of \(F\). Failure requires an initially occupied competing edge, giving the union bound. In the source \(s=7\), triples and five-sets have separate certificates, and the high-score pairs are disjoint.

## Limits

On a triangle with \(s=7\), equal \(m=1/2\) permit \(p=3/7\) on each edge under just the two pointwise bounds, impossibly totaling \(9/7\). I did not verify the bespoke five-set coefficients or numerical approximation factor.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · No direct use seen. A disjoint repair of excessive local responses would need additive gains under simultaneous changes. An adverse interaction between repairs could invalidate that reduction.
