---
name: Support functions for Gaussian rank-reveal times
does: Bound the first simultaneous improvement time by comparing a sum of truncated disks with the random starting costs.
use_when: Independent Gaussian action lists are revealed in order of one coordinate, while success requires two crossed inequalities.
kind: bound
field: Probability and bargaining theory
status: claimed
checked: CHECKED by Codex for the counterexample and disk support calculation. The asymptotic argument is new here and has no external review.
source: https://arxiv.org/pdf/2612.40942v1 §2 (14), (16)–(17), pp. 11–13, Appendix A (A.1)–(A.13), pp. 20–22
found: 2026-12-26
---

## Statement

ARGUED here. For each of two players draw a list of $N$ independent pairs $(U,D)$ of independent standard real Gaussians, independently across the lists. Sort each by increasing $U$. At indices $i,j$ the costs are $U_{Ai}+D_{Bj}$ and $U_{Bj}+D_{Ai}$. Let $T$ be the first $m$ for which some $i,j\le m$ strictly lower **both** costs from $(1,1)$, setting $T=N$ on failure $F$ (no such pair at all). With $\beta=(2-\sqrt2)^2$,
\[
 \Pr(F)=N^{-\beta+o(1)},\qquad E T=N^{1-\beta+o(1)}.
\]
The paper gives the exponents heuristically. The following separate argument targets the first improvement only.

CHECKED defect in Appendix A. With both lists $[(0,0),(1,-1/2)]$ except that A's second damage is $-2$, the initial total can be reduced by changing A. Changing A alone hurts A, changing B alone hurts B, and changing both raises A's cost by $1/2$. No strict joint improvement exists. This persists on an open set. Coincident private and social minimizers on both lists suffice for failure but are not necessary. Also $F$ contributes a **lower** bound $N\Pr(F)$ to the mean with this convention.

## Why it works

ARGUED. Normalize actions to $(X,Y)=-(U,D)/\sqrt{2\log N}$. The starting actions are $(a,c),(b,d)$ with $a,b$ the largest first coordinates. The target to exceed coordinatewise is $z=(a+d,b+c)$. A candidate sum has coordinates $(X_A+Y_B,Y_A+X_B)$.

**Available actions.** Fix $1/2<s<1$, $r=\sqrt{1-s}$. To any fixed accuracy the first $\lfloor N^s\rfloor$ points of each list cover the circular cap $K_r=\{(x,y):x^2+y^2\le1,\ x\ge r\}$, except with probability smaller than every inverse power. Indeed choose a finite net of small open balls with closures strictly inside the cap and centers approximating the whole cap. Each has probability at least $N^{-1+\delta}$ for some $\delta>0$ by the scaled density $(\log N)N^{-x^2-y^2}/\pi$. All points in these balls have $x\ge r+\epsilon$ for fixed $\epsilon>0$. The expected number above that cut is at most $N^{1-(r+\epsilon)^2}$, so a binomial tail bound puts them all in the first ranks. For $s=1$ all points are available and the same inner net works at $r=0$.

**Margin.** The downward closure of $K_r+\mathrm{swap}(K_r)$ contains the Euclidean ball about $(1,1)$ of radius
$m_r=\min(2-\sqrt2,1-r)$. CHECKED by separation. Only nonnegative unit normals matter. Write one as $(u,v)$ with $u\ge v$ by symmetry. Since $u\ge1/\sqrt2>r$, the excess support over the center is $2-u-v$ if $v\ge r$. Otherwise it is
\[
 1-(1-\sqrt{1-r^2})u-(1-r)v
 \ \ge\ \sqrt{1-r^2}-r(1-r)\ \ge\ 1-r.
\]
Thus if $\|(z-(1,1))_+\|<m_r-\epsilon'$ for fixed $\epsilon'>0$, add a small positive vector to the coordinatewise maximum of $z$ and $(1,1)$ and use a sufficiently fine net. Both strict inequalities are then achieved.

**Tail cost.** Except with superpolynomially small probability $a,b\ge1-\eta$ for any small fixed $\eta>0$ by a Gaussian tail integral. The event $\max(c,d)>1$ costs at most $2N^{-1}$ since selecting by $X$ leaves $Y$ independent. Otherwise
\[
 \|(z-(1,1))_+\|^2\le a^2+c^2+b^2+d^2-2+4\eta .
\]
Indeed for $a\ge1$ the cross term $2(a-1)d_+$ is at most $2(a-1)$, and for $1-\eta\le a<1$ the deficit $1-a^2$ is at most $2\eta$. Use the same estimate for $b,c$. For any fixed pair of list entries the two squared radii are independent exponentials of rate $\log N$. Union bound over $N^2$ pairs at sum $2+t$ costs at most $(1+(2+t)\log N)N^{-t}$. Send the fixed slacks to zero after taking log exponents. This bounds the probability of no improvement by rank $N^s$ by $N^{-m_r^2+o(1)}$. In particular $s=1$ bounds $F$.

**Mean and reverse bound.** Since $r^2+(1-r)^2\ge1/2>\beta$, $s-m_r^2\le1-\beta$. Split $T$ into a fixed fine grid of powers $N^s$ starting just above $1/2$. Charge each interval its upper endpoint times the preceding survival probability, then send the mesh to zero. The initial interval costs at most $N^{1/2+o(1)}$ in the limiting exponent. For a lower bound, on each list require one point in a small box just above $(1+\delta,\sqrt2-1+\delta)$ in both coordinates and every other point below both $X=1+\delta$ and $X+Y=\sqrt2+\delta$. The latter event has probability tending to one by Gaussian tails. The distinguished point can be chosen in $N$ disjoint ways. Integrating the density on the box, then shrinking the box and $\delta$, gives probability at least $N^{-(\sqrt2-1)^2-o(1)}$ per list on the logarithmic scale. These points maximize both private and summed scores. Joint failure follows, giving the matching exponent and the lower bound for $ET$.

## Limits

This is a hand argument for logarithmic exponents. It gives neither a prefactor nor the time to complete successive renegotiations. Correlated lists or dependent coordinates change the cap and the tail cost. The paper’s comparison of the full failure probability with early survival cannot supply the upper bound as written.

## Tried on

- Yang–Mills (2026-12-26). ARGUED, no direct use. Independent Gaussian caps alone do not describe correlated nonabelian link variables. Replacing the Wilson measure by independent Gaussian modes loses the group distinction.
