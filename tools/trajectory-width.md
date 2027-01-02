---
name: Chain packing by counting marked intervals
does: Convert a short code for constrained intervals of a dependent trajectory into a tail bound for the number of increasing chains.
use_when: Blocks with two ordered endpoint labels can share a region if both labels increase strictly.
kind: concentration
field: Dynamics and surface geometry
status: proved
checked: Codex checked the path count with ties, the union bound and the logarithmic scales.
source: [Simple elevations of closed curves: typical degree and prescribed winding](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.11/simple-elevations.pdf) · §2.1 Lemma 2.2, §2.2 Proposition 2.3 and §2.3 pp. 6–7, especially (**)
found: 2026-12-29
---

## Statement

PROVED counting step in abstracted form. Choose uniformly among at least $c e^{\sigma T}/T$ trajectories, each with $m$ disjoint ordered blocks of duration $b$ in $[0,T]$. Assign a type among $B$ types and a cell in $[M]^2$ to each block, incorporating any fixed colours into the type. Suppose that prescribing a type and one cell at each of any $j$ positions leaves at most $C^{j+1}e^{\sigma(T-jb)}$ trajectories. For strict increase in both coordinates within each type, the probability some type has width at least $j$, $1\le j\le m$, is at most
$$\frac{CT}{c} B\,4^M\left(\frac{2e C m M e^{-\sigma b}}{j}\right)^j.$$
Outside that event at most $B(j-1)$ chains suffice.

## Why it works

CHECKED. An antichain's later occupied columns have maximum row no higher than each earlier column's minimum. Thus all its cells lie on a down-right corner path of fewer than $2M$ cells. Repeats cost positions but no new path. Sum over at most $4^M$ paths, $\binom mj$ choices and $(2M)^j$ cell lists. Apply Dilworth (CITED) within type.

PROVED use. For primitive closed geodesics on a fixed closed negatively curved surface in a sufficiently short fixed length window, record endpoints in lifted tiles. Convexity of distance controls synchronous closeness and injectivity radius gives unique free homotopy. Pay a constant per **free interval** (at most $j+1$), never per unmarked block. With $x=\log T$, $e^{\sigma h}=x$, $e^{\sigma k}=T/x^3$, $b=k+2h$, one has $m=O(T/x)$, $M=O(x)$, $B=O(T/x^3)$. For any fixed $A>0$, $j=\lceil Kx\rceil$ gives failure $O(T^{-A})$ for large enough $K$, hence $O(T/x^2)$ chains. Reversing one endpoint order and spacing labels keeps lifted segments disjoint. Paying $O(x)$ per chain plus $O(m)$ yields the sheet bound.

## Limits

A single-block marginal cannot replace the joint record bound. With identical random cells at all positions one can have uniform marginals and width $m$. I did not check the cited orbit asymptotics or finite-cover completion.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED, untested as a counting aid for marked winding paths. Test the cost of prescribing many repeated holonomy labels after conditioning on the intervening strips. A loss per unmarked plaquette or near-deterministic repetition kills the saving. Even success needs a separate nonabelian weight bound.
