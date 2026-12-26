---
name: Log-optimal codegree weights for posterior bounds
does: Control a neighbor law on records where the original vertex is still diffuse.
use_when: Large exceptional common neighborhoods obstruct a uniform moment estimate after conditioning.
kind: concentration
field: Extremal graph theory
status: proved
checked: CHECKED by Codex with explicit constants using a distinct-tuple union bound
source: https://hexagonmath.org/2612.08357v1 · §3, neighbor-list score and observed-neighbor lemma
found: 2026-12-26
---

## Statement

PROVED in asymptotic form. CHECKED finite version. Fix a bipartite graph with right class C, all its degrees at least $j\ge2$. On ordered distinct j-tuples F of left vertices maximize $\sum_{b\in C}\log W(b)$ over laws, where W is the probability that F lies in $N(b)$. Given a fixed record, draw X from a left law π and then a neighbor Y from a kernel bounded by $1/d$, $d>0$. Write $\theta_b=P(Y=b)$ and $u_b(x)=P(E,X=x\mid Y=b)$ for any event E. Retain positive-probability b with mass $m_b=\sum u_b\ge\eta>0$ and $\max u_b\le\eta/[j(j-1)]$. Then
$$\sum_{\rm retained}\theta_b^j/W(b)\le 2|C|/(d\eta)^j.$$

## Why it works

Perturb the optimizer toward the atom F. The one-sided derivative gives $\sum_{b:F\subset N(b)}1/W(b)\le |C|$. CHECKED. In j draws from $u_b/m_b$ the collision probability is at most $\binom j2\max u_b/m_b\le1/2$. On distinct tuples multiply the bounds $\theta_b u_b(x)\le\pi(x)1_{x\sim b}/d$, divide by W and sum first over b. The remaining tuple probability is at most one. This avoids any assumption of independence after observing E.

## Limits

The record is fixed before sampling the step. θ is unrestricted. Event-conditioned transition probabilities may be much larger. I did not check the separate density ranges of the branch induction.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct gap bound. Continuous full-support Wilson kernels make adjacency vacuous without a cutoff-uniform decomposition.
- Bukh–Conlon balanced rooted tree conjecture (2026-12-26) · Open direction in §1. At an interior vertex lacking a root neighbor try a two-step label. Test whether its atom bound and the distinct-tuple mass survive conditioning on the intervening image.
