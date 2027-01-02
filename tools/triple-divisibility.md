---
name: Divisibility from equality in a cubic matrix contraction
does: Turn a sharp averaged third-order tensor identity into a dimension obstruction on every partition.
use_when: Two quadratic marginal sums are scalar and a mixed contraction attains its lower bound.
kind: rigidity
field: Multipartite entanglement
status: proved
checked: Codex checked the square completion and eigenspace exchanges and derived the two-matrix case separately.
source: https://arxiv.org/pdf/2612.37243 Appendix C.4, (9)–(11), PDF pp. 9–10
found: 2026-12-29
---

## Statement

PROVED. Let $d,D$ be positive integers, $d\ge2$, and let $K_a$ be $D$-square complex matrices with $\sum_a K_a K_a^*=\sum_a K_a^* K_a=dI$, $1\le a\le d$. Put $T_{abc}=K_a K_b^* K_c$ and
\[
 f=\frac1{d^2D}\operatorname{Re}\sum_{a,b,c}\operatorname{Tr}(T_{abc}T_{cba}^*).
\]
Then $f\ge d(3-d)/(d+1)$. Equality forces $d$ odd and $\binom d{(d+1)/2}\mid D$. If a positive weighted average attains the bound, the same conditions apply to each contributing array.

## Why it works

CHECKED. With $S=(T_{abc}+T_{cba})/2$ and $H_{abc}=\delta_{ab}K_c+\delta_{bc}K_a$ sum the squared Frobenius norms over all three indices. Then $\|S\|^2=(d^3D+d^2Df)/2$, $\langle S,H\rangle=2d^2D$, $\|H\|^2=2d(d+1)D$. The residual square after projection onto $H$ is $d^2D(f-d(3-d)/(d+1))/2$.

At zero residual set $V_a=\sqrt{(d+1)/(2d)}K_a$. The resulting equations are $V_a V_b^*V_c+V_cV_b^*V_a=\delta_{ab}V_c+\delta_{bc}V_a$. Equal indices give partial isometries with initial and final projections $P_a,Q_a$. For $i\ne j$, $Q_iV_j=V_j(I-P_i)$. Multiply by $V_j^*$ on either side to see that the two projection families each commute. Each sums to $kI$, $k=(d+1)/2$, so $k$ must be integral. Joint eigenspaces are indexed by $k$-subsets. For $j\in U$, $V_j$ takes the input space $U$ unitarily onto output $U^c\cup\{j\}$ by the displayed identities and their adjoints. Returning through $V_i^*$ for $i\notin U$ exchanges one member. These moves connect all subsets, so all dimensions agree.

## Limits

Necessary conditions only. In particular $d=3$ and $D$ a power of three pass this test, requiring the paper's separate shadow calculation. I did not recheck that calculation. CHECKED stronger special case. For $d=2$, put $K_1$ in diagonal singular value form $\Sigma$ by common left and right unitaries. Then $K_2^*K_2=K_2K_2^*=2I-\Sigma^2$. Thus $K_2$ is normal and commutes with $\Sigma$, both are simultaneously diagonalizable in these coordinates and $T_{abc}=T_{cba}$. Hence $f=2$ identically.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED. Open as a test for a proposed balanced fundamental doublet at a cut. Verify both matrix sums are exactly $2I$ on the same square multiplicity space. If so, a proof requiring strict loss from interchanging the two outer factors fails by the diagonalization above. Higher spin or rectangular multiplicities escape this test.
