---
name: Simultaneous transversality to every ground-field subspace
does: One Lagrangian over a finite extension meets all old subspaces in the smallest possible dimension.
use_when: An uncountable collection of rank conditions comes from a fixed coefficient field and the minors have uniformly bounded degree.
kind: construction
field: Arithmetic geometry
status: proved
checked: CHECKED by Codex by a symplectic basis construction and a valuation argument. The lift to an abelian variety was not verified.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Milnes-rationality-conjecture-for-abelian-varieties-October-7-2026/paper.pdf (§4, bounded-degree avoidance, Lagrangian intersections and proof of the filtration theorem) https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Milnes-rationality-conjecture-for-abelian-varieties-October-7-2026/build/sections/03_filtration.tex#L87-L420
found: 2026-12-26
---

## Statement

**PROVED** Let \(K_0=\operatorname{Frac} W(\overline{\mathbb F}_p)\), \(k/K_0\) finite, with value group \(\frac1e\mathbb Z\) for \(v(p)=1\). For finitely many symplectic \(k\)-spaces \(M_i\) of dimensions \(2m_i>0\), one finite extension \(K/k\) admits Lagrangians \(L_i\) with
\[
\dim_K(L_i\cap W_K)=(\dim_k W-m_i)_+
\quad\text{for every }i\text{ and every }k\text{-subspace }W\subset M_i .
\]
Take \(b=\max m_i,\ r=\sum m_i(m_i+1)/2,\ N>b\) integral, a prime \(q>\max(e,b\sum_{j<r}N^j)\), and \(K=k(p^{1/q})\). Use symmetric graph coordinates in fixed symplectic bases.

## Why it works

In a graph chart the projection of \((I,T)^t\) to \(M/W\) needs rank \(\min(m,2m-\dim W)\). A witness minor has degree at most \(m\). The paper uses an incidence dimension count for existence.

**CHECKED** Alternatively put an \(a\le m\) dimensional \(W\) in symplectic normal form with \(h\) full pairs and \(a-2h\) isolated first vectors. Pair each full pair with one unused pair via the graph of an anti-symplectic isomorphism. Take the second vector on each isolated pair, and a line on every remaining pair. The direct sum misses \(W\). This open condition meets the graph chart by irreducibility. For \(a>m\) apply the result to \(W^\perp\) and use \(\dim(L\cap W)=a-m+\dim(L\cap W^\perp)\).

Fill the \(r\) entries with \(\theta^{N^j}\), \(0\le j<r,\ \theta^q=p\). Different monomials of degree at most \(b\) give distinct powers below \(q\), hence distinct valuations modulo \(v(k^\times)\). A nonzero polynomial has a unique term of least valuation. This also proves degree \(q\) using the first \(q\) powers. No enumeration of \(W\) enters.

## Limits

Over \(K\) itself one can choose \(W=L_i\) and break the conclusion. The extension degree grows rapidly. Vanishing is excluded with no real or complex conditioning estimate. In the paper an operator transports the chosen Lagrangian to the opposite block. Its test objects are stable under that operator. The filtration argument also needs the separate slope bound on each block.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26), failed as a quantitative bound. A symbolic choice of probes could enforce generic rank at one truncation. Multiplying one probe by an arbitrarily small scalar preserves rank and destroys any uniform lower singular value. No physical norm control follows.
