---
name: Two auxiliary vertices for free-to-wired comparison
does: Turns a two-cluster separation estimate into a boundary-condition comparison.
use_when: Wiring changes cluster counts but one can impose separation on a pair of added stars.
kind: comparison
field: Percolation
status: proved
checked: Codex counted the maximal configurations by old cluster and checked the FKG direction
source: https://arxiv.org/pdf/2612.37386 §2 Lemma 2.1 p. 3, using Theorem 1.2
found: 2026-12-29
---

## Statement

PROVED. For a finite random-cluster graph with \(1<q<2\), arbitrary edge parameters in \([0,1]\), vertex sets \(S,T\), free law \(P\) and law \(P^T\) identifying all of \(T\),
\[
P(S\not\leftrightarrow T)\le P^T(S\not\leftrightarrow T)^{((2-q)/500)^2}.
\]
A vertex is connected to itself. The argument works with any separation exponent available for these augmented graphs.

## Why it works

PROVED. Add two auxiliary vertices, both joined to every vertex of \(T\) by edges of odds \(w\). Only the auxiliary vertices have unit mass and the large threshold is one. Require the two to be disconnected. Apply the two-cluster separation bound to avoidance by \(S\).

CHECKED. Without conditioning, \(w\to\infty\) wires \(T\). Under disconnection at most \(|T|\) new edges open. To reach that degree in \(w\), each old cluster hitting \(T\) chooses one common star for all its contacts. There are two choices and one lost component per cluster. Thus the original law is reweighted by \((2/q)^{N_T}\) with \(N_T\) the number of clusters meeting \(T\). This factor and the avoidance indicator are both decreasing, so FKG (CITED) bounds the conditional limit from below by free avoidance.

## Limits

ARGUED. The equal choices per cluster are essential. With \(q>2\) the correlation comparison reverses. The separation estimate itself is a separate input.

## Tried on

- ARGUED · Yang–Mills (2026-12-29), no direct use. Count the weights induced by gluing a boundary to either of two frames. A dependence on relative holonomy already defeats the factor per component.
