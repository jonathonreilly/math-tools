---
name: Two-level secants for compatible transfer traces
does: Turns a purity bound on a single box into a gap and a bound on the entire excited trace in every sufficiently wide rectangle.
use_when: The target periods can be odd or have arbitrarily large aspect ratio and each axis admits a common positive transfer.
kind: decay-and-gaps
field: Statistical mechanics
status: proved
checked: Codex checked the secants and derived the row below by hand with integer budgets in work/Checks.lean.
source: https://zenodo.org/records/25678277/files/02_Technical_Reference.pdf pp. 7–11, Theorem 1 and https://zenodo.org/records/25653821/files/01_The_Yang_Mills_Mass_Gap.pdf pp. 8–11
found: 2027-01-01
---

## Statement

PROVED in the sources for their schedules. CHECKED separate sufficient constants here. Let $Z$ be positive and permutation symmetric on integer quadruples with sides at least two. At each fixed triple $Y$, require $Z(t,Y)=\sum_i\lambda_i^t$ finite with fixed nonnegative eigenvalues in decreasing order for every integer $t\ge2$. If for $S\ge256$
\[
 1-Z(2S,2S,2S,2S)/Z(S,2S,2S,2S)^2\le1/30 ,
\]
then every $Y_i\ge2S$ has simple top, $\lambda_1/\lambda_0\le e^{-1/(2S)}$ and $\sum_{i>0}(\lambda_i/\lambda_0)^u\le e^{-u/(2S)}$ for $u\ge\max Y_i$.

## Why it works

Set $F(t)=\log Z(t,Y)$, $\ell(y)=\log(1+e^{-y})$, $d_b(y)=\ell(by)/b-\ell(y)$. Call $y>0$ admissible when $F(t)/b-F(L)\le d_b(y)$ at $b=t/L<1$. With $w_i=\lambda_i^L/Z(L)$ this means $\sum w_i^b\le m^b+n^b$ for $m=1/(1+e^{-y})$, $n=1-m$. The maximum $M$ exceeds $1/2$ since $M^{b-1}\le\sum w_i^b<2^{1-b}$. Merging the remaining entries gives $M\ge m$. The secant of $z^{(v-1)/(b-1)}$ through $m^{b-1},n^{b-1}$ majorizes the function outside these abscissas for $b<v<1$, with positive slope. All positive $w_i^{b-1}$ are there. Average with weights $w_i$. Thus one may raise $t$ keeping $y$. For $v>1$ the function is convex decreasing so the secant minorizes there and its slope is negative. Hence $\sum w_i^v\ge m^v+n^v$. This allows raising $L$ to $vL$ at fixed $t$ and replacing $y$ by $vy$ by direct substitution.

Start with $L=2S,t=S,y=8$. Admissibility follows from $1/30\le2e^4/(1+e^4)^2$ using $1\le e^4<55$. At each stage take $t=\lceil L/2\rceil$, widths $\min(L,Y_i)$ and exponent $7+L/(2S)$. Put $Q=1+1/L$. For one width still growing from $L$ to $L+1$, power norms on this axis give $F_{\rm new}(t)\le Q F(t)$, while $F_{\rm new}(L)=F(QL)$ by permutation. The new defect is bounded by $Q\ell(by)/b-\ell(Qy)$ using the preceding secant. This expression is concave in $Q$. Comparing its tangent at one with the tangent of $d_b$ at $y$ shows that it suffices to decrease $y$ by $C/L$ where
\[
 C=\frac{\ell(by)/b+y/(1+e^y)}{1/(1+e^{by})-1/(1+e^y)}.
\]
Indeed $d_b$ is decreasing and convex over the whole decrement as checked next.

Spend $7/[3(L+1)]$ per axis, even if already fixed. Then $y\ge 8-7/513>399/50$ throughout and $1/2\le b\le513/1024$. Set $r=e^{-by}$ and $g=e^{-(1-b)y}$. Both are at most $1/49$ since $(1-b)y>39/10$ and $e^{39/10}>49$. Also $yg\le8/49$ by monotonicity beyond $399/50$. Now $d_b''=br/(1+r)^2-rg/(1+rg)^2>0$. Using $\ell(by)\le r$,
\[
 C\le\frac{(1+r)[(1+rg)/b+yg]}{1-g}
 \le\frac{50}{48}\left[2(1+1/2401)+8/49\right],\qquad
 3(513/512)C<7.
\]
Thus $C/L$ fits the budget. The two exponential comparisons follow by summing the positive series through degree 12 and, for 4, bounding the tail from degree 13 by a geometric series of ratio $4/14$.

Raise $L$ to $L+1$, then $t$ as needed. The exponent is at least $Q(7+L/(2S)-7/(L+1))=7+(L+1)/(2S)$. At $L=\max Y_i$, $M\ge m$ bounds the remaining weight relative to the top by $e^{-y}$. Raise the power by $u/L$ using the power sum inequality.

## Limits

Use one array throughout, including every intervening width. A trace known only at times beyond the largest width does not give a half-time test. A fixed bare coupling across periods is essential in the application.

## Tried on

- Wilson theory (2027-01-01), CHECKED. Starting at $p_s\le\log(7/6)$, $s\ge4$, the half-shift recurrence in a file of the mass-gap project (9) gives $S=64s$ and $Q(S)<1/30$. Hence every width at least $128s$ is covered with rate $1/(128s)$. Works also on U(1). No new coupling interval follows.
