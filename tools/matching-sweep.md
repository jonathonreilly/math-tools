---
name: Paired determinants for a moving free site
does: Factor a transfer between alternating matching spaces by working on the complements during the forward and reverse sweeps.
use_when: One unconstrained site moves across a matching and deletion identifies the two complementary blocks.
kind: algebraic
field: Statistical mechanics
status: proved
checked: CHECKED by Codex by computing the inverse complementary block and both change-of-basis factors.
source: https://github.com/ElBumdeminGo/potts-strip-determinants/blob/ba209e0da573131272e883bacf8f3fc1827f4df0/note.pdf §§2 and 4, pp. 2 and 4, equation (7)
found: 2026-12-28
---

## Statement

PROVED. For odd $L=2m+1\ge3$ and $0\le d\le L$, use the vector space on noncrossing partitions of $L$ sites followed around a disk by $d$ roots in distinct blocks each touching a site. Joining adjacent sites is $J_{ij}$. Detaching site $i$ into an unmarked singleton is $D_i$, paying $q$ if already such a singleton. Merging roots or orphaning a root gives zero. Let $H_o,H_e$ be products of $I-J$ over disjoint consecutive pairs starting at odd and even positions respectively, $V=\prod_i(D_i-I)$. Then on $\mathrm{im}\,H_o$,
\[
 \det(H_o V H_e V)=(q-1)^{(L+1)h_{L-1}}(q-2)^{(L-1)h_{L-2}},
\quad h_s=\sum_{j=0}^{\lfloor s/2\rfloor}(-1)^j\binom{\lfloor s/2\rfloor}j Z_{s-j},
\quad Z_a=\binom{2a}{a+d}-\binom{2a}{a+d+1}.
\]
Out-of-range binomials vanish. The ballot count for $Z_a$ is CITED.

## Why it works

Update right to left. At a free site the paired forward and return determinant contributes $(q-1)^{2h_{L-1}}$. At a matched middle site $b$ switch the constraint from $ab$ to $bc$. Freeze all other pairs. The complementary images of the two joins are both copies of the space $Y$ with $b$ deleted, via duplicating the corresponding neighbor. Set $r=\dim Y$.
 
CHECKED $U=D_b-I$ has inverse $D_b/(q-1)-I$ since $D_b^2=qD_b$. In the complement coordinates its inverse block is $(q-1)^{-1}I-J_{ac}$ because detaching removes the duplicate, while joining across it identifies the neighbors. This idempotent join has rank $h_{L-2}$ by contraction. Jacobi's complementary minor formula gives the desired shift determinant as the mixed-basis determinant times $(q-1)^{-r}(2-q)^{h_{L-2}}$. On reversing, basis factors cancel and the full determinants give $(q-1)^{2r}$. There are $m$ such pairs of shifts and $m+1$ paired free updates.

## Limits

Compute generically then specialize the polynomial identity. Even widths lack the traveling free site. I did not check the external transfer convention or run the supplement.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED the product of eigenvalues cannot control the required sums of powers. For instance spectra $(1,a,a)$ and $(1,1,a^2)$ have the same determinant for $0<a<1$ but different top multiplicities. This direct transfer fails.
