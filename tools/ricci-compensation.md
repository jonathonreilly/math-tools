---
name: Lift a zero Ricci direction with two bounded warps
does: Reduce strict positivity of a perturbed rotational metric to four scalar inequalities with a common margin.
use_when: One background Ricci eigenvalue is zero and a first warp changes its sign in different regions.
kind: construction
field: Riemannian geometry
status: proved
checked: Codex checked the determinant margin, axis limit and cubic completion. The global derivative bounds were not all audited.
source: https://arxiv.org/pdf/2612.41208v1, §§4–5, pp. 12–15, 21–28, Theorem 4.1 and (5.6)–(5.18)
found: 2026-12-26
---

## Statement

PROVED. Take \(g=dr^2+h^2dz^2+f^2d\theta^2\) in cylindrical coordinates, \(h=1-a,\ f=f_0(1-b),\ f_0=r(1+r^2)^{-1/4}\). Suppose \(a,b\) smooth in \((r^2,z)\), zero at the axis, \(0\le a,b\le1/2,\ a_{rr}(0,z)>0\). Write \(w=f_0'/f_0,\ K=-f_0''/f_0=(6+r^2)/(4(1+r^2)^2)\). At every \(r>0\) require
\[
L=a_{rr}+wa_r+b_{zz}>0,\quad |a_{rr}|+|b_{rr}+2wb_r|\le K/16,
\]
\[
(a+b)|a_{rr}+wa_r|+|a_rb_r|+2|a_zb_z|\le L/2,\qquad
(|b_{rz}+wb_z|+|a_rb_z|)^2\le KL/64 .
\]
Then Ricci curvature is strictly positive everywhere.

## Why it works

Scale the orthonormal Ricci matrix by \(h^2(1-b)\). In order \(r,z,\theta\), the first diagonal is at least \(K/16\), the second differs from \(L\) by at most \(L/2\), the third is at least \(K/16+L/2\). Only the \(rz\) off-diagonal survives. CHECKED the minor is at least \(KL/64\). At zero the diagonal limits are \(3/2+3b_{rr}+a_{rr},2a_{rr},3/2+3b_{rr}+a_{rr}\), with off-diagonal zero.

The paper takes \(v=\sqrt{1+z^2},\ u=v/\sqrt{1+r^2},\ y(t)=(1+t)^{-1/2}\), \(a=\epsilon[y(u)^3-y(v)^3]\), \(b=8\epsilon r^2(1-y(u))^3/(1+r^2)\). The cube compensates a term linear in \(u\) after two derivatives and stays bounded at infinity. With \(y=y(u)\), the sign check in (5.8) uses \(2+2y-29y^2+35y^3=35y(y-1/2)^2+6(y-9/16)^2+13/128\).

## Limits

Smallness must be relative to the vanishing margin L, including far from the axis. The construction uses sufficiently small positive epsilon. The elementary amplitude cap alone does not suffice.

## Tried on

- Yang–Mills (2026-12-26) ARGUED, no direct use. The curvature is spatial and has no uniform positive floor. A configuration-space Ricci argument needs a different estimate.
