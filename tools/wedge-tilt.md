---
name: Opposed stream-function tilts with a separable overlap budget
does: Perturbs two covering families so their first-order errors cancel and the projection gain pays for second-order overlap.
use_when: A dividing surface has two parametrizations, with tangency required along wedge walls.
kind: construction
field: Convex geometry
status: proved
checked: Codex checked the wall factors, square surplus, cutoff exponents and both limiting area coefficients
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Slope-field-perturbations-of-the-two-cylinder-covering-September-27-2026/main.pdf §§2–3 and 5, A rational field and two choices of padding and A singular power-law field
found: 2026-12-26
---

## Statement

**PROVED.** Put $a=1/2,H=\sqrt2$ and $K=\{(x,y,Ht):0\le t\le1,\ |y|\le t,\ |x|\le1-t\}$. Fix $1<p<(\sqrt{51}-5)/2,\ 1<\gamma<1/(2-p)$. For small $c>0$ take $d=c^\gamma$ and
\[
\psi(b,r)=\tfrac12(r/a)^{p-2}(b^2-r^2),\quad (P,Q)=(-\psi_r,\psi_b),\quad
\delta(b)=b^2P(b,a).
\]
Use labels $d\le r\le2,\ |b|\le r,\ r\le a+c^2\delta(b)+c^{5/2}$. The sweeps $(y,t)=(b,r)+cx(P,Q)$ with $|x|\le1$ and $(x,1-t)=(b,r)-cy(P,Q)$ with $|y|\le1$, together with the tips $t\le2d$ and $1-t\le2d$ inside $K$, cover $K$. Their finite cylinder realizations can have total perpendicular area at most
\[
 H/2+2Hc^2 a^4(2p^2+10p-13)/(30p)+o(c^2)
\]
by choosing the approximation error $o(c^2)$ after fixing the tilt. The coefficient is negative.

## Why it works

**CHECKED.** The derivative has trace zero and determinant $(r/a)^{2p-4}(p-1)((2-p)(b/r)^2-p)/2<0$. The cutoff makes $c\,d^{p-2}=o(1)$ and $d^2=o(c^2)$ simultaneously. For target $(B,T)$ with $2d\le T\le1,\ |B|\le T$, invert by contraction in the ball of radius $T/4$. The identities $Q\pm P=(r\pm b)(r/a)^{p-2}((2-p)b/r\pm p)/2$ preserve wall signs.

If both inverse heights exceed $a$, they are first $a+O(c)$ and then $a+O(c^2)$ because $Q(b,a)=b$ cancels the mixed term. Their sum becomes $1+c^2[x^2P(y,a)+y^2P(x,a)]+O(c^3)$. Since $P(b,a)=ap/2+(2-p)b^2/(2a)$ the surplus of the separate ceilings is $(2-p)(x^2-y^2)^2/(2a)$ in the coefficient. The $c^{5/2}$ padding covers the remainder. Integrating the ceiling gives $2a^4(p+3)/15$, while half the integral of $P^2+2Q^2$ on $0<r\le a,\ |b|\le r$ gives $a^4(2p^2+2p+13)/(30p)$. Subtract. **CITED** the companion's square approximation applies at each fixed $c$ and two axis-parallel triangular cylinders pay for the tips.

## Limits

The powers must be chosen in order. Setting $p=1$ in this proof loses the cutoff interval. **PROVED** smooth alternative in edge-one coordinates $(x,y,ht)$, $h=1/\sqrt2$, $|x|\le(1/2+t)/2,\ |y|\le(1/2-t)/2$. Put $r=1/2-T$, $\psi=(Y^2-r^2/4)/(4(r+d))$, $(A,B)=(-\psi_T,\psi_Y)$ with fixed $d>0$. Use $(y,t)=(Y,T)+\epsilon x(A,B)$ and $(x,-t)=(Y,T)-\epsilon y(A,B)$ with axial parameter of modulus at most $1/2$. Require $2|Y|\le r,\ T\ge\max(-1/4,\epsilon^2 A(Y,0)Y^2/(1+2d)-\epsilon^{5/2})$. The determinant is $-d^2/[16(r+d)^4]$. The same square surplus gives overlap. As $d\downarrow0$ the normalized per-family padding and projection coefficients tend to $16/15360$ and $17/15360$. Fix a favorable $d$ before sending $\epsilon$ down.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No direct use. The mixed-term cancellation is algebraic and survives an abelian substitution. A physical application needs a separate signed second variation in the Wilson measure.
- Sharp cylinder covering constant (2026-12-26) — ARGUED, open. Test a general tangential stream function by minimizing the integral of the two separate ceilings subject to the mixed inequality before discretizing.
