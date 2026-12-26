---
name: Monotone pairwise encoding of clipped gates
does: Encode even a reversing gate with increasing functions of coordinate differences and decode from approximate reference comparisons.
use_when: The available interactions are monotone but the required fixed point contains negation.
kind: construction
field: Fair division and computational complexity
status: proved
checked: CHECKED by Codex via a change of coordinates and clipping error bounds.
source: https://arxiv.org/pdf/2612.40895v1 §3.2 Lemmas 1–2, pp. 7–8, and §3.6 p. 13
found: 2026-12-26
---

## Statement

PROVED. Take a finite circuit whose nonreference variables each occur once as outputs of NOR or a two-output purification gate. Add index zero, $d$ total indices, $x\in[0,8]^d$, $x_0=0$. Write $y_i=x_i-2$ for circuit indices and $P$ for clipping to $[0,1]$. For NOR inputs $u,v$ set $Q_i=3-4y_u-4y_v$. For purification input $u$ use $4y_u-1$ and $4y_u-2$ for its two outputs. With $\tau=2^{-14}$ set
\[
 R_i=y_i-P(y_i)+\tau(y_i-Q_i),\quad R_0=0,\qquad f_i=32+x_i-\bar x+R_i/d
\]
where $\bar x$ averages all coordinates. Each $f_i$ is a constant plus a sum over $j\ne i$ of continuous piecewise affine functions of $x_i-x_j$ with integral breakpoints and slopes in $[1/(2d),3/d]$. If $|f_i-f_0-x_i|\le\tau/(16d)$ throughout, decode $P(y_i)\le1/4$ as zero, $\ge3/4$ as one, otherwise undefined. NOR gives one on two zeros and zero on any one. Purification copies a defined input twice and always produces at least one defined output.

## Why it works

CHECKED. In row $i>0$ put $t_j=x_i-x_j$. Then $y_u=t_0-t_u-2$. The only kink is in $t_0$. In $df_i$ the mean subtraction supplies slope one in every difference, the clipping residual adds zero or one, and the gate perturbs by at most $9\tau$. The extra term disappears in $f_i-f_0-x_i=R_i/d$.

For $z=P(y)$, $|y_i-Q_i|\le60$ gives $|y_i-z_i|<1/100$. Since $P(Q_i(y)+R_i/\tau)=z_i$, we obtain $|z_i-P(Q_i(z))|\le1/16+8/100<1/4$. Splitting the purification input at $1/2$ ensures one clipped output is an endpoint.

## Limits

Reference accuracy scales as $1/d$. The cancellation requires subtracting the coordinate as well as the common reference. I did not check all chores, rounding or bit-complexity estimates of the hardness reduction.

## Tried on

- Yang–Mills (2026-12-26). ARGUED, no direct use. A monotone surrogate for a signed block relation would have to remove the added term exactly. Even here monotonicity of the comparisons gives no contraction for the decoded system.
