---
name: One-sided density normalization for signed tensor angles
does: Bound the angle between row and column types by local entropies minus global entropy with an explicit price for holes.
use_when: Full type projections act on a punctured tensor grid and two different line decompositions meet.
kind: bound
field: Representation theory
status: proved
checked: Checked both positive compressions, the support inverse and the row-by-row loss (Codex, by hand)
source: OpenAI 238 [§3, density lemma and one-sided angle theorem](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Signed-tensor-densities-and-diagram-budgets-for-coordinate-sweeps-September-26-2026/paper.pdf)
found: 2026-12-22
---

## Statement

PROVED. Take $s$ rows, $m$ columns and occupied cells $W$ of cardinality $p=sm-l$. At each cell put $V=\mathbb C^q\oplus\mathbb C^q$, $q\ge1$, with $G=U(q)\times U(q)$ acting on the two summands. In the graded convention swapping two odd letters changes sign. A type on $t$ slots is a pair of polynomial highest weights $(a,b)$ with at most $q$ rows each and total size $t$. Set $F(a,b)=\sum_{x>0}x\log(t/x)$ over their parts with repetition and $u(a,b)=\dim U_a\dim U_b$ for the unitary carriers. Use zero entropy and unit dimension on empty lines.

Let $P$ project to one full global $G$-type, $P_H,P_K$ to products of specified full diagonal $G$-types on occupied columns and rows respectively. Write $F,F_H,F_K$ for global entropy and the corresponding sums, $U_H,U_K$ for the corresponding products of dimensions. If row $i$ has $r_i$ occupied sites,

$$
 \|P_H P_K P\|^2\le
 \min\{1,e^{F_H+F_K-F}U_HU_K
 \prod_{r_i>0}(m/r_i)^{r_i}\}.
$$

The last product is at most $e^l$, and $U_HU_K\le(p+1)^{(s+m)q(q-1)}$.

## Why it works

CHECKED. Twirl the density with spectrum $(a,b)/t$ within the parity blocks. Its tensor power has highest weight eigenvalue $e^{-F(a,b)}$, so its average dominates the type projector divided by $u e^F$. Conversely any trace-one even density has tensor norm on that type at most $e^{-F}$ by maximizing the highest weight monomial. This uses CITED Schur–Weyl and highest weight formulas.

Apply domination to columns, with product $R$ of repeated densities $R_j$. Give empty columns arbitrary even densities and set $\bar R=m^{-1}\sum_j R_j,\ T=\bar R^{\otimes W}$. Since $T$ commutes with $P,P_K$, factor $R^{1/2}P_KP=R^{1/2}T^{-1/2}P_KP T^{1/2}$ on support. The last two factors give the global saving on squaring. Apply row domination to $A P_K A^*$ with $A=R^{1/2}T^{-1/2}$. For row density $S_i$ the squared cell norms are at most $\operatorname{Tr}(\bar R^{-1/2}R_j\bar R^{-1/2}S_i)$. Summing over all columns gives at most $m$. AM–GM on the retained entries yields the stated product.

## Limits

ARGUED. No commutation between the two line projections is required. An arbitrary subspace of a multiplicity space need not permit the same factorization. Large carrier costs can exhaust the entropy saving. I did not check every later hook decomposition. For a trace with two varying means see [quarter filters](quarter-filters.md).

## Tried on

- Yang–Mills (2026-12-22). ARGUED, open. Test a fixed-spin network with two transverse recouplings on one face. Check first that the physical projections commute with the identical support density on a row. If they do, compute whether global entropy actually exceeds both local costs plus the carrier logarithms. A zero entropy sector supplies no gain.
