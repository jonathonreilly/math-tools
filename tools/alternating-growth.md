---
name: Alternating growth with a population cap
does: Turns conditional fresh arrivals in alternating layers into a simultaneous hit bound for many targets.
use_when: One layer can shrink, the next expands, and growth saturates before a final target test.
kind: concentration
field: Random hypergraphs
status: proved
checked: CHECKED by Codex by composing the two clipped maps and recomputing the conditional tail bounds.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000030-fhe-from-sparse-lpn/tex/weight.tex#L50-L84 (uniform success proof, Steps 1–3).
found: 2026-12-22
---

## Statement

**PROVED** in note 30 in a random hypergraph model. **CHECKED** conditional form isolating its probability argument. Let $1\le s\le n/4$, $s/n\le\theta\le1$, $D\ge64$, and $r\ge1$ an integer with $(D^2/16)^r s\ge n/4$. Define
\[
 a_i=D/\theta\ (i\ {\rm odd}),\quad a_i=D\theta\ (i\ {\rm even}),\qquad
 f_0=s,\quad f_i=\min(n/4,a_i f_{i-1}/4).
\]
Start with at least $s$ points. In each of $2r$ layers, conditional on any past meeting all earlier thresholds, let the new count dominate $\min(n/4,X_i)$ in distribution, with $X_i$ binomial of mean at least $a_i f_{i-1}/2$. For example, before saturation, each of $m$ trials can have conditional probability at least $a_i f_{i-1}/(2m)$ of producing a new point. This example requires a feasible probability.

In the last layer $2r+1$ assume, given all thresholds and no previous hit in this layer, that each of $m\ge1$ trials has hit probability at least $a_{2r+1} f_{2r}s/(2nm)$. For $H$ specified targets each satisfying these hypotheses, the probability of any failure (missed threshold or missing final hit) is at most
\[
 H\big[2r\,e^{-Ds/64}+e^{-Ds/8}\big].
\]
The guarantee includes a target chosen from this family after seeing the randomness.

## Why it works

**CHECKED.** Starting at even indices, two clipped steps equal
\[
 f_{i+2}=\min(C,D^2 f_i/16),\qquad C=\min(n/4,D\theta n/16)\ge s.
\]
Thus each even threshold is at least $s$ and $f_{2r}=C$. An odd step has $a_i f_{i-1}\ge Ds$, an even step has $a_i f_{i-1}\ge\min(D\theta n/4,D^2s/4)\ge Ds/4$. The last odd step starts with $a_{2r+1}C\ge Dn/4$. This last inequality is stronger than the bound used in intermediate layers.

**CITED** binomial Chernoff lower tail at half the mean gives $e^{-a_i f_{i-1}/16}$ per growth step. The trial example follows by using the same uniform random number for an actual arrival and a lower-probability independent coin, up to saturation. Multiply conditional miss probabilities for the final layer and sum over the first failure time and targets.

## Limits

**CHECKED.** A lower bound on the mean alone allows the entire layer to vanish with fixed probability. A product of two large growth factors alone also fails if the first is clipped and the second drops below the required absolute size. The loss is $\log H$ in the exponent. The specific hypergraph application is outside this check.

## Tried on

- **Yang–Mills (2026-12-22) · ARGUED, no direct use.** The fresh-trial hypothesis would need a conditional supply of new independent locations across scales. A deterministic incidence pattern or repeated exposure of the same links gives no such supply. Counting all lattice subsets also makes $\log H$ diverge. No bound on a torus ratio follows.
- **Percolation on layered graphs (2026-12-22) · ARGUED, untested.** Useful for simultaneous crossings through alternating wide and narrow levels if one can expose disjoint randomness. A shared bottleneck defeats the conditional tail.
