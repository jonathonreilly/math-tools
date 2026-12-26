---
name: Window rigidity from the two ends of a matching expansion
does: Locate the first unfixed term in a periodic binary transfer trace from window counts and pair data.
use_when: The low-degree logarithm is local and high-degree matchings leave few uncovered sites.
kind: rigidity
field: Discrete spectral theory
status: proved
checked: Codex checked the sign, parity and boundary coefficient algebra
source: https://hexagonmath.org/2612.08393v1 Lemma 2.1, pp. 7–9
found: 2026-12-26
---

## Statement

PROVED. For binary words $w,v$ read cyclically with common length $N\ge1$ and integer $k\ge1$, assume equal multisets of directed length-$k$ windows and equal $\sum_i w_i w_{i+j}$ for every lag $j$. Write $T_w$ for the trace of the ordered product of $\left(\begin{smallmatrix}X_i&-1\\1&0\end{smallmatrix}\right)$ with $X_i=x+(y-x)w_i$. For $N\le2k+3$ the trace polynomials coincide. For $N=2k+4$ they coincide if weight is odd, and otherwise
\[
 T_w-T_v=(y-x)^3(y+x)(J_w-J_v),\qquad
 J_w=\sum_i w_iw_{i+k}\sum_{j=1}^{k-1}w_{i+j}.
\]

## Why it works

PROVED. For $N\ge3$, set $P=\prod X_i$, $g_i=(X_iX_{i+1})^{-1}$ and $F(t)=\sum_M t^{|M|}\prod_{i\in M}g_i$ over cycle matchings. Then $T=PF(-1)$. The formal logarithm has connected supports. Up to order $k-1$ each lies in a measured window. Matchings leaving at most two vertices uncovered are counted from the weight and the odd-separation pairs, including the two perfect matchings when applicable.

CHECKED. For $s=N-2k=3,4$ only order $k$ remains. The new path of $k$ edges in $\log F$ has coefficient $(-1)^{k-1}$ by iterating the last-edge recurrence, hence sign minus in $T$. At a fixed interior word the two flanking bits have fixed margins, so their count difference is a checkerboard. Sum the $11$ differences at interior weight $h$ into $c_h$. With total weight $W$ the trace difference is
$-x^{s-2}(y-x)^2\sum_h c_h(y/x)^{W-2h-2}$.
The lag-$k$ count says $\sum c_h=0$. Polynomiality at both ends leaves only powers $0,\ldots,s-2$ of parity $W$. When powers zero and two survive their coefficients are opposite, and $\sum h c_h=J_w-J_v$ gives the stated sign. Lengths one and two follow by direct multiplication. A window spanning the cycle already determines it up to rotation.

## Limits

No inference for longer words from this lemma. The paper's next odd layer and detailed phase tables use separate certificates that I did not replay.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct transfer. A Wilson surface expansion has no maximum matching order leaving a bounded number of uncovered vertices. Test that structural requirement before trying to reconstruct a pressure from local data.
