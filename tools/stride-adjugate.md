---
name: A short recurrence from neighboring stride congruences
does: Turns long divisible integer sums into a recurrence whose order depends on stride spread.
use_when: The individual quotients need not vanish but powers of a common stride dominate their elimination cost.
kind: rigidity
field: Integer-valued polynomials
status: proved
checked: CHECKED by Codex with a leading-block Vandermonde determinant proof and endpoint accounting.
source: https://hexagonmath.org/2612.08199v1, §3, Simultaneous stride tests, and §4 on the excluded degree interval
found: 2026-12-26
---

## Statement

PROVED. Take integers $p\ge1,d,\ell,H,W,Y\ge0$, $m=(\ell+1)(d+1)$ and $D=mdH$. Choose $m$ distinct integer offsets $h_i\in[0,H]$, and nonzero integer $a_0,\ldots,a_d$. For integer data $c$ on $[0,W+d(p+H)]$ require
\[
S_i(t)=\sum_{j=0}^d a_jc_{t+j(p+h_i)}\in(p+h_i)\mathbb Z,\quad |S_i(t)|\le Y\quad(0\le t\le W).
\]
If $m\,m!(1+H)^{\ell(m+1)}Y<p^{\ell+1}$ and $2D+p\le W+1$, put $U_{i,(j,u)}=h_i^u X^{jh_i}$, $0\le u\le\ell$, $0\le j\le d$, $0^0=1$. Then $Q=(\det U)^2\ne0$, $\deg Q\le2D$ and $Q(E)c_n=0$ for $0\le n\le W+dp-2D$, $E$ the forward shift.

## Why it works

CHECKED independently sort offsets. The largest exponent in the determinant assigns consecutive groups of $\ell+1$ rows to successive $j$ by strict rearrangement across unequal groups. The coefficient is up to sign a product of Vandermonde determinants.

Write $f=\det U,V=\mathrm{adj}(U), z_i=S_i/(p+h_i), v_j(t)=a_jc_{t+pj}$ and $T=\mathrm{diag}(h_i)$. Embed $v$ in layer $u$ by $L_u$. Then $U(E)L_uv=(p+T)T^u z$. After applying $V(E)$ the top layer of $V T^{u+1} z$ equals $-p$ times that of $V T^u z$ for $u<\ell$. The size bound forces the integral top layer of $y=Vz$ to vanish through $W-D$. Raising layers by $R$ now gives $URy=TUy$. Applying the adjugate again yields $f^2L_0v=(p+R)fy$. Descend from the zero top layer. CHECKED the last two shifts cost $dH+(D-dH)=D$, so the intervals $pj+[0,W-2D]$ have no missing integer.

## Limits

Primality is needed only in the example supplying tests by $(E^r-1)^d\equiv(E-1)^{rd}\bmod r$. There the polynomial degree must be strictly below $rd$. The factorial makes wide offset systems expensive. I did not recheck the asymptotic parameter choices or formal files.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED no direct use. Character multiplicities are integers, but the weighted sum over configurations is real and lacks the required neighboring moduli.
