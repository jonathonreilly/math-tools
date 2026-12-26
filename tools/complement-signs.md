---
name: Charge wrong sign pairs across complementary graphs
does: Force large range in simultaneous low-energy potentials using their absolute overlap.
use_when: Two competing gap estimates split all unordered pairs and separate Cheeger bounds lose the interaction.
kind: decay-and-gaps
field: Spectral graph theory
status: proved
checked: Codex checked the joint penalty factor and the elimination of the fourth moment.
source: https://arxiv.org/pdf/2612.41195v1, §2, pp. 3–5, Lemmas 2.1–2.3
found: 2026-12-26
---

## Statement

PROVED. Let \(G,\bar G\) be connected complementary simple graphs on \(n\ge7\) vertices. Their normalized Laplacian gaps are at most \(0<s\le1/3\). Let \(x,y\) respectively minimize
\[
\frac{E_G(x)}{\min_c\sum_i d_i(x_i-c)^2},\qquad E_G(x)=\sum_{ij\in E(G)}(x_i-x_j)^2
\]
and its complementary counterpart over nonconstant vectors. Center using ordinary means and normalize to Euclidean length one. Put \(Q=\max\{(\max x-\min x)^2,(\max y-\min y)^2\}\), \(\ell=\sum|x_i y_i|\). Then
\[
\frac{2(1-s)}{sQ}(1+\ell^2)\le n-4+n\ell-(2-4/n)\ell^2 .
\]

## Why it works

For \(x\), charge \(P_x=\sum|x_ix_j|\) over same-sign nonedges and opposite-sign edges. Completing the two sign classes to cliques gives \(E_G(x)\le K(\|x\|_1^2-2-4P_x)\), \(K=s/[2(1-s)]\). Put \(z_i=|x_i y_i|,\ b=x\cdot y,\ w=\sum z_i^2\). CHECKED on pairs whose products \(x_i y_i\) have the same nonzero sign, exactly one graph pays at least \(2z_iz_j\), since neither pair product exceeds \(1/2\). The sign totals are \((\ell\pm b)/2\), hence \(2(P_x+P_y)\ge\ell^2+b^2-2w\).

The Gram norm for the columns \(|x|,|y|\) bounds the sum of squared one-norms by \(n(1+\ell)\). The CITED quartic identity, expanded in Lemma 2.2, gives \(1+nw+2b^2=\sum_{i<j}(x_i-x_j)^2(y_i-y_j)^2\le Q(E_G(x)+E_{\bar G}(y))\). Substitute, move \(4QKw\) left, use \(n-4QK>0\) since \(Q\le2,\ K\le1/4\), and insert \(w\ge\ell^2/n\).

## Limits

Concentration on a few coordinates makes the range bound weak. The adjacency penalties require a complementary pair. I did not verify the order-by-order classification or the leaf cases.

## Tried on

- Yang–Mills (2026-12-26) ARGUED, no use seen. Complementary boundary transitions would have to cover every pair with comparable weights. Sparse local link updates leave most pairs uncovered.
