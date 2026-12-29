---
name: Forcing mass on a crossing by fresh sparse marks
does: Turns a protected local hit-to-mass estimate and high moments into superpolynomial suppression of a thin crossing.
use_when: Conditional moments fail after an exploration but high moments in the untouched measure are available.
kind: multiscale
field: Random currents and percolation
status: proved
checked: Codex checked the marking recursion, removal of conditioning from the large tail and the exponent choices. The switched-current comparison is model-specific.
source: https://doi.org/10.5281/zenodo.25646135 §5.3, pp. 10–11, (5.6) and Lemma 5.1
found: 2026-12-27
---

## Statement

**PROVED** (probability step with the local premise exposed). Fix \(\delta>0\). A random set \(C\) must hit each of \(k\ge cK^\delta\) successive shells to cross. Each shell is a union of at most \(C_0 K^{2\delta}\) patches \(U_i\) of bounded overlap over all shells, partitioned into a bounded number of colors. Hitting any patch on a shell entails hitting every earlier shell. Independently for each patch and each site in it, mark that site with probability \(1-e^{-1/v}\), independently of \(C\). Put \(X_i=|C\cap U_i|/v\), with \(v>0\).

On shell \(j\) let \(B_i\) mean that \(C\) hits \(U_i\), misses all earlier marks on previous shells and misses all earlier patches of its color on this shell. Assume
\[
\Pr(B_i)\le A\,\mathbb E[\mathbf1_{B_i} X_i],\qquad
\mathbb E X_i^m\le C_m
\]
uniformly for arbitrarily large even integers \(m\). Then for fixed \(D<\infty\) the probability of crossing with \(|C\cap\bigcup U_i|\le Dv\) is \(O_N(K^{-N})\) for every fixed \(N\).

## Why it works

**CHECKED** Put \(b_j=\Pr(\text{reach shell }j\text{ and miss its and all earlier marks})\), \(b_0=1\). With \(B=K^{\delta/2}\), use
\(x\le2B(1-e^{-x})+B^{1-m}x^m\) for \(x\ge0,\ B\ge1\).
On \(B_i\) the fresh-hit probability given the set and prior history is exactly \(1-e^{-X_i}\). The first successes are disjoint within a color and each costs part of \(b_{j-1}-b_j\). Drop the restriction entirely on the high-moment term. Thus
\[
b_j\le C B(b_{j-1}-b_j)+C_m' K^{2\delta} B^{1-m}.
\]
Iteration gives \(b_k\le e^{-ck/B}+C_m' K^{2\delta}B^{1-m}\) after adjusting constants. Choose \(m\) after the desired power. On the small-mass event the conditional probability of missing every mark is at least \(e^{-D\,(\text{overlap bound})}\), so the same decay holds there.

## Limits

**PROVED** In the source two current rows are initially conditioned on a connection. To get the restricted first-moment inequality the proof first protects a ball from the components of earlier tests and reconditions on the latter. The high moments are taken before that reconditioning. An unconditional hit bound alone would not suffice. The local estimates and external correlation hypotheses were not rebuilt.

## Tried on

- **ARGUED** Yang–Mills (2026-12-27), no direct use seen. One would need a positive crossing ensemble and a protected first-moment estimate conditioned on earlier failures. A signed character expansion does not supply that premise.
