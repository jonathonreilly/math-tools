---
name: Capping stop-loss transforms on a common scale
does: Replace independent offers by small finite supports while charging one shared additive budget for their expected maximum.
use_when: Several continuation values impose upper bounds at different abscissas and direct comparison would require many orderings.
kind: comparison
field: Optimal stopping
status: proved
checked: Codex checked the shifts, hull construction and label comparison by hand. Separate kernel check of the packed polynomial signs only.
source: https://github.com/yeohj0710/ai-found-math/blob/ccbc448282fb1845c0f7450de68fdf2ad5c1d6b1/studies/three-offers/paper/Three-Offer-Prophet-Inequality-EN-HJ-Yeo.pdf §§2–5, pp. 2–5, equations (1)–(7)
found: 2026-12-28
---

## Statement

**PROVED.** For three independent integrable nonnegative offers $X_i$, let $T_i(t)=\mathbb E\max(X_i,t)$, $m_i=T_i(0)$, and for distinct $i,j,k$ put
$$
 c_i=\max(T_j(m_k),T_k(m_j)),\quad V=\max_i T_i(c_i),\quad
 d_i=\min(V-c_i,m_i,c_j-m_k,c_k-m_j).
$$
Write $D=\sum d_i$, $r=V-D$, $b_i=r+d_i-m_i$, $C_i=V-d_i$. Then $0\le b_i\le r$. Sort so $x=d_0\le y=d_1\le z=d_2$. For each $i$ take the lower convex hull of the points
$$
 (0,r-b_i),\quad (m_j,r+d_j),\quad (m_k,r+d_k),\quad(C_i,C_i)
$$
omitting the point at $m_2$ for $i=0,1$ and keeping the lowest height at repetitions. Extend with slopes zero to the left and one to the right. Let independent $W_i$ have masses equal to the slope jumps. Map $W_0$ at $0,m_1,C_0$ to labels $0,y,y+z$, and $W_1$ at $0,m_0,C_1$ to $0,x,x+z$ respectively. Denote these labels by $L_0,L_1$, taking the lower label at coincidences. Then
$$
 \mathbb E\max X_i\le D+\mathbb E\max W_i\le V+\mathbb E\max(L_0,L_1)\le 5V/4 .
$$

## Why it works

**CHECKED.** Independence gives the backward recursion for the best prechosen order. The decreasing excess $T_i(t)-t$ at $c_i$ is bounded by each entry defining $d_i$, so $T_i(C_i)\le V$. Also $d_j\le c_k-m_i\le V-d_k-m_i$, proving the bounds on $b_i$. The plotted points majorize $T_i-d_i$ there. Their heights are at least both $t$ and $r-b_i$, so the hull slopes lie in $[0,1]$. Convexity and the decreasing excess give $T_i\le d_i+T_{W_i}$ everywhere. Replace one variable at a time by conditioning on the others. Finally $T_{W_2}(W_i)\le r+L_i$ for $i=0,1$ by both retained interior bounds and $C_i\ge C_2$. A nondecreasing function commutes with a maximum.

**CHECKED · Link to the finite calculation.** For $r=0$ use $\mathbb E\max X_i\le\sum m_i=V$ directly and $W_i=0$ almost surely. For $z=0$ the labels vanish. Otherwise set $u=b_0,v=b_1$. Write $A,B$ for the two successive polygon slopes for $W_0$ and $H,K$ for $W_1$. In the ordered label intervals cut by $0,x,y,x+z,y+z$, the maximum has cumulative probabilities $AH,AK,BK,B$. Thus the last inequality requires
$$
G=r+x-3(z+y)+4[BK(z-y+x)+(B+AK)(y-x)+AHx]\ge0 .
$$
Initially take $x>0$ and $u,v<r$. With $S=(y+u+z)/(r+y+z)$, the slopes are $A=\min((y+u)/(r+y-v),S)$ and $B=\max(z/(z+v),S)$. Swap $(y,u,v)$ for $(x,v,u)$ to get $H,K$. If the first middle point is inactive, reduce $v$ to $z(r-u)/(z+y+u)$. This makes it collinear, leaving $A,B$ fixed and weakly decreasing $H,K$. Do the same for the second row by decreasing $u$ to $z(r-v)/(z+x+v)$ if necessary. The first constraint stays active. Each change can only decrease $G$.

Scale to $z=1$, denote the rescaled $u,v$ by $p,q$, and write $r=p+q+w(y+p)$, so $w\ge q$. The slopes become $1/(1+w),1/(1+q),(x+q)/(x+q+w(y+p)),1/(1+p)$ in order. Set $T=X+J+K_0,\ x=X/T,\ y=(X+J)/T,\ q=q'/R,\ w=w'/R,\ p=U/(R+q')$. The variables are nonnegative with $R,T>0$. Put $Q=R+q', W=R+w', L=Q+U$ and $D_*=Q(RX+q'T)+w'(Q(X+J)+UT)$. Clearing by $RQLWTD_*>0$ gives the numerator in [the sign check](../work/2026-12-26/b32/Offers.lean) where the function arguments stand for $R,q',w',U,X,J,K_0$.

In detail write $Y=X+J$ and $P=(RU+q'Q+w'U)T+w'QY+RQ(X-3(T+Y))$. The cleared polynomial is
$$
\big[LWP+4R^2\{QW(T-J)+(LW+Q^2)J\}\big]D_*+4R^2Q^2L(RX+q'T)X .
$$
Use the following seven substitutions for $(R,q',w',U)$ with $a,b,c,d\ge0$.
$$
\begin{array}{c|cccc}
 &R&q'&w'&U\\ \hline
1&a&a+b&a+b+c&d\\
2&a+b+c&a&a+b+c+d&b\\
3&a+b&a&a+b+c&b+d\\
4&a+b+c+d&a&a+b&c\\
5&a+b+c+d&a&a+b+d&b+c\\
6&a+b+c+d&a&a+b&b+c+2d\\
7&a+b+c&a&a+b&b+2c+d
\end{array}
$$
Split first at $R\le q'$, then $q'\le R\le w'$ with $U$ below or above $R-q'$. In the remaining range set $s=R-w',t=w'-q'$ and break $U$ at $s,s+t,2s+t$. These intervals cover the domain. Apply [the coefficient test](quadratic-guards.md) to the quadratic in $X,J,K_0$. At boundary points approach with $r$ increased and $0<x\le y$. A zero denominator in the first interior slope forces $x=y=0$, so its coefficient vanishes. A zero denominator in the other forces $x=0$, again sufficient. The slopes stay bounded.

## Limits

The sorted labels have fixed order $0\le x\le y\le x+z\le y+z$ even if the actual means exchange order. The reduction would be invalid with dependent continuation values. The passage from the slopes to polynomial signs was checked by hand. The kernel checked the packed arithmetic only. I did not verify the separate sharpness examples.

## Tried on

- Yang–Mills (2026-12-28) · **ARGUED.** No direct use for dependent plaquette variables. The replacement requires control conditional on the other offers.
- Free-order prophet inequalities for four offers (2026-12-28) · **ARGUED, open in §6.** Test whether a fourth transform can preserve all interior caps while giving a fixed ordering of the other label supports. Failure of that ordering blocks this direct reduction.
