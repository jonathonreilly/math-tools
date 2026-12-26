---
name: Two pivot passes for simultaneous boundary labels
does: Label all admissible near-face witnesses without iterating across a wide integer box.
use_when: A monotone map respects scalar shifts and a direct iteration has a cost proportional to the width.
kind: comparison
field: Stochastic and deterministic games
status: proved
checked: CHECKED by Codex for the translation signs, stopped pivots and mass changes
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Turn-Based-Stochastic-Mean-Payoff-Games-in-Deterministic-Quasipolynomial-Time-October-5-2026/stochastic-mean-payoff-games.pdf §§3–4, recursive simultaneous labeling and box shrinking | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Deterministic-quasipolynomial-time-mean-payoff-games-September-25-2026/paper.pdf §§2–5, translation and witness survival | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Randomized-quasipolynomial-time-mean-payoff-games-September-25-2026/paper.pdf §2, comparison principle
found: 2026-12-22
---

## Statement

PROVED · Take $n\ge1$, integral box $[A,A+D\mathbf1]$, positive rational vectors $a,b$. Use either of these maps.

* $F:\mathbb R^n\to\mathbb R^n$ monotone, $F(t+c\mathbf1)=F(t)+\gamma c\mathbf1,\ 0<\gamma<1$, with exact integer-input floor oracle. Here $D=h2^d,\ 128\le h\le255$, integers $h,d$, $d\ge0$.
* At each vertex of a finite total directed graph take a specified min or max of $w_{ij}+t_j$ over outgoing edges, with integer weights and no zero-weight simple cycle. Here $D=2^d,\ d\ge0$.

Write $u=A+D\mathbf1,\ P=D/32$. An integer $y$ in the box with $F_i(y)\ge y_i$ on $S=\{i:y_i>A_i\}$, $a(S)\le1$, claims plus wherever $y_i\ge u_i-P$. Dually $F_i(z)\le z_i$ on $\{z_i<u_i\}$ of $b$-mass at most one claims minus wherever $z_i\le A_i+P$. One deterministic labeling satisfies **all** claims. From $a_i=b_i=1/n$ it takes quasipolynomially many operations in $n+\log D+2$ counting oracle calls at unit cost.

## Why it works

PROVED · If all $a_ib_i>1$, label plus exactly where $b_i>1$. If $d<12$, iterate the clipped floor map from the top until stable, then label above the midpoint plus. Otherwise center at $c=A+D/2$, set $q=D/128,\ p=q/32$.

1. Starting at $k=c$, recursively label the width-$q$ box centered at $k$ with masses $(a,4b/3)$. Lower all minus coordinates by $p$, capped at $c-D/8$, until unchanged. Mark $I_-=\{k<c-P\}$.
2. From there use $(4a/3,b)$, raising plus coordinates by $p$ up to $c+D/8$ until unchanged. Mark $I_+=\{k>c+P\}$.
3. Label width $D/2$ about this last pivot with original masses. Multiply the provisionally matching mass at each coordinate by $4/5$, the other by $8/5$. Recurse on the original box with these masses. Override the marks by their signs, giving minus priority on overlaps.

CHECKED · If a plus witness has a claim, set $s=\max_i(y_i-k_i)\ge11D/32$. In width $r=q,D/2$ use $\max(k-r/2,y-s+r/2)$. Its shift is negative, so discounting helps. Only gaps $s-y_i+k_i<r$ survive, all in the old support. Gaps at most $r/32$ claim. The minus proof reverses signs. Thus a downward step freezes plus peaks and cannot overtake them. It cannot mark a plus claim minus. A remaining minus claim forces peak at least $7D/16$, away from the lower cap. At the stop, gaps below $q$ must carry more than $3/4$ minus mass or a peak would move. The upward pass preserves this set by inclusion and gets the dual bound. The wider call labels all this mass correctly. The new support cost is below $8/5-(4/5)(3/4)=1$.

Each pass has at most $1024n+1$ calls. Only the wider call leaves mass products unchanged and it halves width. Other children increase every product at least $32/25$, hence occur only $O(\log(n+1))$ times on a branch. Count positions and child choices for these exceptional steps.

## Limits

CHECKED · At a positive maximal subsolution-minus-supersolution difference $m$, discounting forces $m\le\gamma m$. In the graph case equality propagates on a common tight edge until a zero cycle appears. The identity map on a single coordinate shows why ordinary monotonicity and unit shifts alone fail. Labels away from claims can be arbitrary. I did not verify the stochastic discount bit bounds.

## Tried on

- Yang–Mills (2026-12-22), ARGUED · No present application. Logarithms of positive transfer maps have unit shift. Global rescaling of an eigenfunction already defeats strict comparison. A gauge choice and a quantitative contraction on the quotient would be extra input.
- Polynomial-time simple stochastic games, ARGUED · Count how many side calls can have distinct near-peak supports at a given width. The present branch count still permits quasipolynomial growth.
