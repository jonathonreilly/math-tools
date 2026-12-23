---
name: Random sparse cover of orthogonal supports
does: Convert one uniform family of sparse projection bounds into a weighted sum over every small support.
use_when: Many supports share hubs and counting the supports separately loses too much entropy.
kind: counting
field: Probability and harmonic analysis
status: proved
checked: Codex checked a conservative integer version of the covering probabilities by hand
source: https://arxiv.org/abs/2612.35427 §5.2–5.3, Proposition 25, Lemma 27 and (5.3), pp. 15–16
found: 2026-12-22
---

## Statement

PROVED up to absolute constants, CHECKED with these choices. On \(N\) vertices let \(32\le D\le N\) be a multiple of 32, \(d=D/32\). For each simple edge set \(S\) choose an inclusion-maximal \(B\subset S\) of maximum degree at most \(d\), \(b_S=|B|\). Suppose \(w_S\ge0\) and for every \(D\)-degenerate graph \(R\) (some ordering has at most \(D\) earlier neighbours per vertex), \(\sum_{S\subset R}w_S\le M\). Then
\[
 \sum_{b_S\le D^2/2048}(D/(128N))^{3b_S}w_S\le M .
\]
In the paper \(w_S\) are squared norms in orthogonal support sectors.

## Why it works

CHECKED. Choose \(D/8\) hubs uniformly, include every incident edge, and independently let each vertex choose \(D/4\) other vertices uniformly without replacement. Put hubs first. Every induced nonhub graph has average degree at most \(D/2\), so successive deletion supplies the order. All edges missed by \(B\) meet a saturated vertex by maximality. At most \(2b_S/d\le D/32\) vertices are saturated, and the probability all are hubs is at least \((D/(16N))^{2b_S/d}\). Orient \(B\) arbitrarily. Requiring each tail to choose its heads costs a probability at least \((D/(8N))^{b_S}\) by the falling-factorial ratios. Multiply and average the assumed estimate.

## Limits

One common set of weights is essential. In the source a single retained submeasure passes local conditional-density tests for every allowed parent set. Backward integration then works in any degeneracy order. I did not check the timing estimates needed to retain that mass. Large \(b_S\) still needs separate damping.

## Tried on

- ARGUED — Yang–Mills (2026-12-22), untested. Use only if an orthogonal expansion indexed by coupled patches admits one common marginal bound. Kill on a star if conditioning changes the retained law with the ordering, or if damping fails to pay the \(3\log(128N/D)\) cost per selected edge.
