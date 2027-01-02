---
name: Adaptive third lag for a hidden symmetric block
does: Recover a compressed semigroup from two initial lags and a rank-dependent third reading.
use_when: The generator couples both observed directions but its exponential can lose coupling rank.
kind: algebraic
field: System identification
status: proved
checked: Codex · expanded paths of length five and verified the two hidden diagonal recoveries
source: https://hexagonmath.org/2612.09414v1 §11, third reading chosen from two options
found: 2026-12-29
---

## Statement

PROVED · Let $L$ be a real symmetric nonpositive $4\times4$ matrix in two visible and two hidden coordinates. Suppose the off-diagonal $2\times2$ block of $L$ is invertible. For $h>0$ observe the visible block $C_j$ of $P^j$ for $P=e^{hL}$. Read $A=C_1$, $C_2$, and set $S=C_2-A^2$. Read $C_3$ if $S$ has rank two, otherwise $C_5$. This determines $L$ up to hidden orthogonal change.

## Why it works

CHECKED · Write $P$ in blocks $A,B,B^T,H$. Then $S=BB^T$. For invertible $B$ choose $B=\sqrt S$ and recover $BHB^T=C_3-A^3-AS-SA$. Rank zero contradicts the symmetric logarithm. For rank one use $B=[f,0]$, $S=ff^T$ and $H=\left(\begin{smallmatrix}p&q\\q&r\end{smallmatrix}\right)$ with $q\ge0$. Then $q>0$ and $Af$ is not parallel to $f$ since either degeneracy leaves a hidden or visible eigenvector for $L$.

Subtract the visible fifth power of the block matrix with $H=0$ from $C_5$. Grouping walks by hidden stays leaves
$$p(A^2S+ASA+SA^2+2S^2)+k(AS+SA)+jS,$$
where $k=p^2+q^2$, $j=p^3+2pq^2+rq^2$. Choose $0\ne x\perp f$. Pair successively with $(x,x),(x,f),(f,f)$, subtracting known terms. Pivots are $(x^TAf)^2,(x^TAf)\|f\|^2,\|f\|^4$. Solve for $q,r$ and take the symmetric logarithm divided by $h$.

## Limits

The observation curve must admit the symmetric model. Small nonzero pivots make recovery unstable. No guarantee of nonnegative physical jump rates follows.

## Tried on

- ARGUED · Yang–Mills (2026-12-29) No exact four-mode closure is known here. Check rank of the block moment matrix through degree two before trying a truncation. Rank above four rules out this model. Untested.
