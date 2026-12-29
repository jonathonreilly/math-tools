---
name: Ingleton deficit as a posterior log gain
does: Locate atoms with a large posterior advantage over the competing observation.
use_when: Two observations can be combined under a conditionally independent surrogate.
kind: bound
field: Information theory
status: proved
checked: CHECKED by Codex by expanding the four logarithms and bounding the tail
source: https://hexagonmath.org/2612.09559v1 pp. 20–24, Definition 5.1, Propositions 5.3 and 5.7
found: 2026-12-28
---

## Statement

**PROVED.** For finite \(U,V,A,B\) put \(q_u(a,b)=p(u)p(a|u)p(b|u)\), \(Q=\sum_u q_u\), \(\sigma_{ab}(u)=q_u(a,b)/Q(a,b)\) on the support. Write \(P=\log[\sigma_{AB}(U)/p(U|V)]\) on positive atoms. With \(\Delta=I(U;V)-I(U;V|A)-I(U;V|B)-I(A;B)\),
\[
 P\le-\log p(U|V),\quad
 EP=\Delta+I(U;A|V)+I(U;B|V)+D_{\rm KL}(p_{AB}\Vert Q).
\]
If each \(v\) permits at most \(K\) values of \(U\), then for \(h\ge0,s\ge1\),
\[
 \Pr(P\ge h)\ge(\Delta-h-Ks e^{-s})/s .
\]

## Why it works

**CHECKED.** Expand the numerator into the prior and two conditional factors. The expectation is \(-H(U)-H(A|U)-H(B|U)+H(A,B)+D_{\rm KL}+H(U|V)\). Expand the conditional informations to recover the claim. The posterior is at most one. Conditional atoms of probability below \(e^{-s}\) contribute at most \(s e^{-s}\) each to the entropy tail. The remaining contribution to \(EP\) is at most \(h+s\Pr(P\ge h)\).

## Limits

The surrogate need not describe the actual joint law. The upper bound is on the information density, not an upper bound on support size. I did not check all later simultaneous typicality constants.

## Tried on

- **ARGUED** Yang–Mills (2026-12-28) — Untested. For discrete boundary summaries test whether two conditionally independent interiors give a large posterior gain over an opposite slice. Reject if the required support cap grows so fast that \(s\) must be cutoff-dependent. A large gain detects dependence only.
