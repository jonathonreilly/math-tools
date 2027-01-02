---
name: Translated valuation diamonds for a common-zero Wronskian
does: Bounds simultaneous vanishing on a rational curve by fitting many Laurent monomials into a small pole budget.
use_when: Four boundary valuations occur in opposite pairs and positive characteristic threatens derivative independence.
kind: bound
field: Algebraic curves
status: proved
checked: Codex checked the translate count, independence over powers and Wronskian divisor balance
source: https://arxiv.org/pdf/2612.36937v1 §§4–5, Lemmas 4.1 and 5.1, pp. 9–10
found: 2026-12-28
---

## Statement

PROVED in the source quotient, stated with its geometric inputs exposed. Let \(k\) be algebraically closed of odd characteristic \(p\), \(L=k(z)\). Nonconstant \(U,W\in L\) have all zeros and poles among four distinct points with valuations of \(U^iW^j\) equal to \(\pm(ti+ej),\pm(ti-ej)\), respectively, for positive integers \(t,e\). Suppose \([k(U,W):k(U)]=2t\). For distinct nonzero \(\alpha_1,\ldots,\alpha_H\), let \(G\) be the sum off the boundary of minimum vanishing orders of \(1-W\) and \(\prod_l(U-\alpha_l)\). For integer \(N\ge1\) and real \(R>0\) with \(N+H\le2R^2/(te),\ R<te,\ 4R\le p\),
\[
 G\le 4HR/N+N-1 .
\]

## Why it works

Translate \(t|i|+e|j|\le R\) at random modulo the integer lattice. Expected count is area. Keep \(N+H\) points and shift one to zero. CHECKED. In a fresh variable \(Z\), no relation with coefficients in \(k(z^p)\) holds identically, since the \(W\)-width is at most \(2R/e<2t\) and extending constants by a transcendental preserves the degree. The total possible pole degree is at most \(2\lfloor2R\rfloor<p\), the sum of the two opposite widths. Thus no nonzero combination can vanish at \(Z=z\), a point of degree \(p\) over \(k(z^p)\).

Impose the \(H\) value constraints at \((\alpha_l,1)\), leaving \(N\) functions independent over the derivative constants. Their Wronskian is nonzero by dividing through by the first column function and inducting on derivatives of the ratios. As a differential of order \(s=N(N-1)/2\) it has degree \(-2s\). A common local factor contributes its order \(N\) times. In the boundary minors omit \(H\) columns, costing at most \(4HR\) in total since each full column has valuation sum zero. Derivatives cost \(s\) at each point. Thus \(-2s\ge NG-4HR-4s\).

## Limits

Width controls valuations, while the field degree prevents a relation before specialization. Neither condition replaces the other. I did not check the full quotient construction or optimization of parameters.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED. No use seen. The two independent valuation directions and low pole-degree criterion have no identified analogue for the transfer spectrum.
