---
name: Two extractions from a degree-weighted collision fibre
does: Turn truncated second and third difference energies into a large subset with small difference set.
use_when: One extraction pays for a fibre's size while another pays for its reciprocal.
kind: bound
field: Additive combinatorics
status: proved
checked: Codex checked the collision identity, discarded incidence budgets and cancellation exponents
source: https://arxiv.org/pdf/2612.35544v1 §§2–3, Corollary 2.4 and Lemmas 3.1–3.2, pp. 3–6
found: 2026-12-26
---

## Statement

PROVED. Let $X,S$ be nonempty finite subsets of an abelian group $G$, $|X|\le n$, $|S|=sn$. Set $W(d)=|X\cap(X+d)|$, and extend $\omega:X\to[0,1]$ by zero. Put
\[
 C_\omega(y,z)=\sum_{a\in X}\omega(a-y)1_X(a-z),\quad
 P(\Omega)=n^{-4}\sum_{y,z\in S,\ y-z\in\Omega} W(y-z)C_\omega(y,z).
\]
For $\Omega\subseteq G$ suppose $P(\Omega)\ge L>0$, $\sum W^3\le Bn^4$, $\sum_\Omega W^2\le Dn^3$, $\sum_\Omega W^3\le En^4$. Then some $Y\subseteq X$, $|Y|\ge Ln/(8D)$, has
\[
 |Y-Y|/|Y|\ll\min\{s^8 B^5 E^4/L^{11},\ (s^{16}B^4 E^5 D^6/L^{19})^{2/7}\}
\]
with absolute constant. If $d_b=|X\cap(b+S)|\ge\lambda n>0$ throughout $X$, choose $\omega(b)=\lambda n/d_b$. Then $P(G)\ge\lambda^2(\sum_b d_b/n^2)^2/s$, while $P(\Omega)\le\lambda n^{-3}\sum_\Omega W^2$.

## Why it works

CHECKED. With $S_d=S\cap(d+S)$ and $X_d=\{b\in X:b+d\in X\}$, the sum of $C_\omega(y,y-d)$ over $y\in S_d$ is $\sum_{b\in X_d}\omega(b)|X\cap(b+S_d)|$. This gives the upper bound. Square $\sum_{a\in X,x\in S}\sum_{y\in S}\omega(a-y)1_X(a-y+x)=\sum_b\omega(b)d_b^2$ by Cauchy–Schwarz, extend the inner square's $x$-sum to the group, then drop one weight to obtain the lower bound.

Write $Q=L^2/B$, $\delta=1/100$, $u=W(d)/n$, $m=|S_d|/n$, $U=r_{S-S}$. Ignore zero fibres. Drop $m<\delta Qu/E$. In each remaining fibre discard points with more than $mn/4$ partners of difference $r$ with $U(r)<hn$, $h=\delta Qm/(4s^2u^2)$. Both deletions cost at most $\delta Qn^4$ each in squared $W$ per incidence. For the second, a pair occurs in at most $U(r)$ fibres, and $4W(d)^2/(mn)<\delta Q n^2/(s^2U(r))$ there. Since $\sum C_\omega^2\le\sum W^3$, over half the mass survives. For some fibre the surviving set $T$ has
$a=\sum_{b\in X_d}\omega(b)|X\cap(b+T)|/(nW(d))\ge L(1/D+u/E)/4$.

One translate catches $an$ points. Two elements of $T$ share at least $mn/2$ good partners, so their difference has that many representations from the popular set of size $\le s^2n/h$. Ratio cost $\ll s^8u^4/(Q^2m^3a)$. Alternatively there are $\ge anW(d)$ incidences in $X\times X_d$ with difference in $T$. Corollary 2.4 gives size $\ge3an/4$ at ratio cost $\ll m^4/(a^6u^2)$. To see the latter, keep $b$ with $r(b)=|X\cap(b+T)|\ge7an/8$, so $\sum r^3\gtrsim (an)^3 un$. Set $\Lambda=\sum r^3/(|X|^2|T|^2)$. On each translate call differences with $W<c\Lambda |X|^2/r(b)$ bad. Each pair of offsets appears at most $W$ times. Hence $\sum r\,\#\mathrm{bad}\le c\sum r^3$. Pick a good translate, prune points with over a quarter bad partners, and use common partners again to get cost $O(\Lambda^{-2})$. The two costs to powers $4/7,3/7$ cancel $m$ exactly. For the first bound alone use the lower bounds on $m,a$ proportional to $u$.

## Limits

All moments use the same ambient $n$. A tiny minimum degree ruins the lower bound before pruning. The final geometric summation in Proposition 4.5 was inspected but not fully recomputed.

## Tried on

- Quantitative Balog–Szemerédi–Gowers (2026-12-26) · PROVED application in Proposition 4.5. For additive energy $\ge n^3/K$ the paper obtains size $\ge(1-\epsilon)n/\sqrt K$ with difference ratio $O_\epsilon(K^{157/43})$.
- Yang–Mills (2026-12-26) · ARGUED. No direct use. Noncommuting relative products and signed expansion weights invalidate the incidence count without further structure.
