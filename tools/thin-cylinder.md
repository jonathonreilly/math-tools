---
name: Sharp two-pass propagation on a thin cylinder
does: Use a logarithmic moment of a radial potential to propagate nonnegative supersolutions between two parts of a shrinking cylinder.
use_when: Interior control is available only near a thin inner wall and the transverse dimension is two.
kind: bound
field: Elliptic estimates
status: proved
checked: CHECKED by Codex, radial change of variables, kernel bound and sharp counterexample
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Local-smoothing-for-the-Euclidean-wave-equation-October-25-2026/paper.pdf §6, first lemma and following sharpness remark
found: 2026-12-22
---

## Statement

**PROVED** Assume $0<b<1/4$, $D=\log(3/b)$, $V\ge0$ continuous on $[b,3]$,
$$
 \int_b^3 s\log(s/b)V(s)\,ds\le M,\qquad
 \sup_{1/2\le s\le3/2}V(s)\le M.
$$
Let $E\ge0$ be smooth for $T\in\mathbb R$, $b\le|\tau|\le3$, $\tau\in\mathbb R^2$, with $\Delta_{T,\tau} E\le V(|\tau|)E$ in the interior. Write $H(T,s)$ for its circular average at radius $s$. For $b\le r\le1$,
$$
 H(0,r)\ge c(M)\frac{\log(r/b)}{D^2}\int_1^2 H(T,b)\,dT
$$
with $c(M)>0$ independent of $b$. The powers cannot improve for this class even at $V=0$.

## Why it works

**PROVED** Integrate the circular inequality against $\sin(\pi T/3)$ on $[0,3]$. The endpoint values enter with favorable sign. Compare the resulting radial supersolution to the solution with the same inner value and zero outer value at 3. At radius 1 this retains a fraction $\gtrsim_M 1/D$. A local mean inequality turns this integral into a pointwise lower bound at radius 1 for $|T|\le1$ (multiply by a positive cosine in an extra coordinate on a small interval to obtain a superharmonic function). Return from radius 1 with zero inner data by comparison to a radial solution times $\cos(\pi T/2)$, paying $\gtrsim_M \log(r/b)/D$.

**CHECKED** For $s=b e^x,\ A=\log(S/b)$, the radial equation is $\psi''=s^2(V+\kappa^2)\psi$, with $(S,\kappa)=(3,\pi/3)$ or $(1,\pi/2)$. For initial data $0,1$, $\psi(x)\ge x$. In the integral equation for $\psi(x)/x$ the kernel $t(x-t)/x\le\min(t,A-t)$. The same bound works from the other end. The $V$ integral costs at most $M$ and $\int_0^A(A-t)b^2e^{2t}dt\le S^2/4$. Grönwall bounds the final ratio by $e^{M+\kappa^2 S^2/4}$.

## Limits

**CHECKED** Set $p=\log(3/s)/D,\ g=s^2(1+\log(3/s))/(4D),\ L=p g(b)+(1-p)g(3)$. Differentiating gives $\Delta_\tau g=p$, so the harmonic interpolant $L\ge g$. Then $E=(1-\cos T)p+L-g\ge0$ has $\Delta E=(\cos T-1)p\le0$, inner trace $1-\cos T$, and $E(0,r)\le9\log(r/b)/(4D^2)$ since $g$ increases. For fixed positive $r$ one logarithm is lost, and at $r=2b$ two are lost. I did not check all constants in the local covering by balls.

## Tried on

- **CHECKED** Yang–Mills (2026-12-22), failed as a uniform propagation estimate. In a proposed two-dimensional auxiliary annulus with $b$ proportional to the spacing, the example has fixed positive inner data on $[1,2]$ but observation at $2b$ tending to zero. Any uniform argument must exclude this profile. This tests the scalar reduction alone.
