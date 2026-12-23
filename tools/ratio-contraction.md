---
name: Squared influence in two-component ratio coordinates
does: Beat self-avoiding path growth by contracting squared block derivatives.
use_when: Deleting one vertex changes several neighbor laws in a correlated system.
kind: decay-and-gaps
field: Statistical mechanics
status: proved
checked: Dec 11–12 scans note a Bernstein certificate without Lean verification
source: [arXiv 2612.15911](https://arxiv.org/abs/2612.15911) §§3–5 Lemma 3, [2026-12-11 L19–23](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-11-luna.md#L19-L23)
found: 2026-12-11
---

## Statement

Let $0<B\le A\le1$, $0<w\le1$, $k\le3$ and $r_j,s_j\in[0,2]$. For either $(a,b)=(A,B),(B,A)$ put $U=2w\prod_j(2+ar_j+bs_j)/(2+r_j+s_j)$. Transform all inputs and output by $\phi(u)=\operatorname{arsinh}\sqrt{cu}$ with $c=1$ if $A\le1/2$ and $1/4$ otherwise. If $L_j$ is the absolute row sum for child $j$ of the transformed derivative, $\sup\sum_j L_j^2<25/67$.

## Why it works

Change neighbor weights successively, using each updated law in the next ratio. A Bernstein sign certificate bounds the transformed derivatives. Cauchy–Schwarz against squared child errors then costs the path count only after squaring.

## Limits

The root of degree four needs a separate prefactor. An exponential path rate above the reciprocal contraction defeats this argument.

## Tried on

- Yang–Mills mass gap (2026-12-11): Open. The bare walk test reaches $0.7$ but its price fails by $0.8$. The distinct rooted estimate quoted Dec 12 reaches $0.816009490$ on even tori of periods at least 26. Test the four-dimensional branching and Haar recursion before targeting one.
