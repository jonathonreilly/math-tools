---
name: Two-scale reaction barrier for a bounded scalar with tensor blowup
does: Dominate a quadratic scalar source by first reducing its tensor exponent below one.
use_when: A radial reaction has a sharp outer inverse-square coefficient and a poorer but finite cap bound.
kind: comparison
field: Ricci flow
status: proved
checked: Codex differentiated both supersolutions and checked drift cancellation. The imported flow construction and global curvature records were not independently verified.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-closed-Ricci-flow-with-bounded-scalar-curvature-and-finite-time-curvature-blowup-September-24-2026/paper.pdf §3, radial heat operator, §§5–6, moving cylinders and inner barriers
found: 2026-12-22
---

## Statement

**PROVED** in the warped-flow setting. The comparison step uses $\delta=T-t$, $\theta=\delta^\sigma$, $\sigma>1/2$, $q>3$, $0\le z\le2$ and the geometric heat operator acting on radial functions by
$\mathcal D F=F_t|_r-zF_{rr}-(q-1+z)F_r/r$.
On smooth moving caps $0\le r\le\xi\sqrt\delta$ assume $r^2$ smooth across the interior pole, the heat comparison principle there, and continuous nonnegative $U$ smooth where positive with $\mathcal D U\le cU$ there. Suppose $cr^2\le A$ away from the pole, $c\theta^2\le B$ including the pole, $A,B\ge0$. Let smooth $V$ satisfy $\mathcal D V\le2U^2$. Choose $a,L,b>0$ with
\[
 e=a-L/\sigma\in(0,1),\quad L\xi^2<1,\qquad
 a(q-1)-2a^2-1>A+bB.
\]
Require bounded initial data on a late compact slice, $U=O(\delta^{L-a/2})$ and $V$ bounded above on the moving lateral boundary. Then uniformly at late times,
\[
 U\le C\delta^L(r^2+b\theta^2)^{-a/2}\le C' r^{-e}\quad(r>0),\qquad \sup V<\infty .
\]

## Why it works

**CHECKED.** Set $D=r^2+b\theta^2$, $H=\delta^LD^{-a/2}$. One has $D\,\mathcal D H/H\ge-LD/\delta+a(q-1)-a^2z$. The omitted time term is positive. Eventually $LD/\delta\le1$ and $cD\le A+bB$, so compare with a multiple of $H$. Split at $r=\theta$. For $\ell=2-2e$, $\mathcal D(-r^\ell)=\ell(q-1+\ell z)r^{-2e}$ and $\mathcal D(r^{-1})=(q-1-z)r^{-3}>0$. Use $C_1-C_2r^\ell+\epsilon/r$ on punctured caps, then let $\epsilon\downarrow0$ on each compact time slab.

**PROVED.** For $U=|\mathrm{Ric}|,V=R$, the source gets $A=2(q-1)+C\sqrt q$ by centering a cylinder of width $h=r_c/\sqrt q$ on $R_c' =-(q-1)/R_c$. In $r=R_c+hy$, the scaled large drift is $-(q-1)h^2 y/(rR_c)=O(1)$. Take $a=5/2$, then large $q$, then the high mode and finally small $b$ after the cap constant is known. The singular starting construction is CITED from Stolarski.

## Limits

**CHECKED.** At $e=1$ the bounded power barrier loses its coefficient. The argument uses large dimension and does not contradict the companion extension theorem in dimension four.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), no direct use.** A bounded scalar can coexist with tensor blowup. Test the displayed strict margin before attempting a radial comparison in four dimensions. The large-$q$ gain is unavailable there.
