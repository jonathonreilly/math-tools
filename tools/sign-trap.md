---
name: Tensor amplification of a common sign-matrix trap
does: Makes a nonorthogonal sign matrix locally optimal for determinant and two Gram objectives throughout a linear Hamming ball.
use_when: Several search objectives agree at a candidate and you need a rigorous test of how much evidence that agreement supplies.
kind: counterexample
field: Combinatorial optimization
status: proved
checked: Codex checked the Gram block, the cross term, determinant bound and repair distance. The separate barrier and inequivalence results were not checked.
source: https://hexagonmath.org/pdf/2612.04791v1 §7 Lemma 7.1 and Theorem 7.2, pp. 31–33
found: 2026-12-22
---

## Statement

PROVED. Let $K$ be a real Hadamard matrix of order $s$, $P$ one of order 20, $H$ one of order 4, $N=20s$, $m=4s$. Choose each $B_r$ to be $P$ or $(J_5-2I_5)\otimes H$, using the latter at least once. Here $J$ is the all-ones matrix. Form the $N$ sign rows $Y_{r,i}=(B_r)_i\otimes K_r$, $1\le i\le20$, $1\le r\le s$. For $G=YY^\top-NI$ use $L=\sum |G_{ij}|$, $E=\sum G_{ij}^2$. Every change of $0<t<N/15$ signs strictly increases both $L,E$ and decreases $|\det Y|$. At most $10N$ changes improve all three, reaching a Hadamard matrix when just one group is defective.

## Why it works

CHECKED. Orthogonality between groups makes each bad Gram error block $m(J_5-I_5)\otimes I_4$. Thus $G\ge-mI$, $Y^\top Y\ge4mI$, each row of $G$ has at most four nonzeros and $Y_{ij}(GY)_{ij}\le2m$. Put $D=Y$ on changed positions and zero elsewhere, $U=Y-D$, $W=DU^\top+UD^\top$. The new error is $G-2W$. With $t_i$ changes per row, $|(DY^\top)_{ij}|\le t_i$, $|(DD^\top)_{ij}|\le t_j$. Thus $\|DU^\top\|_F^2\ge4mt-2t^2$. The cross product of $DU^\top$ with its transpose costs at most $\sum t_it_j=t^2$. Hence $\|W\|_F^2\ge8mt-6t^2$ and $\langle G,W\rangle\le6mt$. This proves the energy claim. Also $|W_{ij}|\le t$ and the absolute sum on the support of $G$ is at most $8t$, so the change in $L$ is at least $2(\|W\|_F^2/t-16t)>0$.

The inverse of $J_5-2I_5$ is $(J_5/3-I_5)/2$, giving $1/(6m)\le Y_{ij}(Y^{-1})_{ji}\le1/(3m)$. The matrix determinant lemma reduces the ratio to a $t$ by $t$ determinant with entries $\delta_{ab}-2Y_{i_a j_a}(Y^{-1})_{j_a i_b}$ for changed cells. Squared row norms are at most $1-2/(3m)+4t/(9m^2)<1$. Repair one group by replacing it by $P$ with signs chosen row by row so no more than half of each row changes.

## Limits

The lower bound concerns arbitrary flips below the specified radius. It says nothing about a structured move that changes an entire block. The construction uses exact orthogonality across the tensor groups.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED no direct transfer to continuous link updates. Local stability by multiple criteria is weak evidence for a global spectral assertion.
- Hadamard conjecture (2026-12-22) — PROVED negative control for search heuristics. Test a proposed move on one defective group before large searches.
