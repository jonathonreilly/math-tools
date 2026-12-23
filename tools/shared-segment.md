---
name: Shared interval labels by convex degeneration
does: Split a product of multiplication tensors into blocks readable simultaneously at selected inputs and the output.
use_when: Different tuples share a sum and cannot be separated by that sum alone.
kind: algebraic
field: Tensor complexity
status: proved
checked: Codex expanded the triangular product and checked the endpoint deletion order
source: https://hexagonmath.org/2612.05934v1 §6.2, Lemma 6.2 and (6.4), pp. 24–25
found: 2026-12-22
---

## Statement

PROVED finite step. Multiply polynomials in $X,Y$ with individual bidegree bounds $(n_i,m_i)$, $n_i\ge m_i\ge0$, output bounds the sums. Let nonempty $K$ comprise the indices with $m_i>0$. For each $i\in K$ split $[0,m_i]$ into the same number of consecutive segments with increasing integer endpoints $A_{i,0}=0,\ldots,A_{i,b}=m_i$. By integral basis changes, taking least-weight terms twice and restricting coordinates, one can keep blocks indexed by a common segment $l$. In each block multiply the interior labels $A_{i,l-1}<j_i<A_{i,l}$ by adding indices, in parallel with ordinary polynomial multiplication on indices $0\le h_i\le n_i+m_i-2A_{i,l}$ for $i\in K$, $0\le h_i\le n_i$ otherwise. Output records both sums. Empty blocks are ignored. Inputs outside $K$ are shared.

## Why it works

CHECKED. At total degree $t$, put $B_{j,t}=X^{a-j}Y^{t-a}(Y-X)^j,\ a=\min(n,t),\ 0\le j\le a-\max(0,t-m)$. Lowest X powers give an integral triangular basis. Products expand with output labels $\sum j_i+r$ by expanding $Y^\Delta=(X+(Y-X))^\Delta$ for $\Delta=\min(\sum n_i,\sum t_i)-\sum\min(n_i,t_i)$. Weight output label minus sum of input labels keeps $r=0$ with coefficient one. Then $h_i=t_i-j_i$ adds independently.

Give each input label convex piecewise linear cost with slope $l$ on segment $l$. Subtract the minimum cost at each output sum **before** deleting endpoints. Among interiors, unequal slopes admit a cost-decreasing unit transfer. Equal slopes certify minimality. Strictly between consecutive sums of endpoints the output reads the segment. Restrict reduced degrees to the common bounds stated above.

## Limits

This is a degeneration. Blocks need not be direct summands on unmarked legs. The paper uses entropy optimization and a mesh limit to prove concavity of an exponentiated price on ordered segments. I did not audit the entire spectral-space construction or subdivision programs.

## Tried on

- Yang–Mills mass gap (2026-12-22) · ARGUED. Open only for an additive sector of a spin network. Test two SU(2) fundamental inputs. Their tensor product also has a singlet, so keeping the highest summed label alone already discards a channel. No upper bound on the discarded terms follows.
