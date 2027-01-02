---
name: Certifying a continuous inverse with two projection errors
does: Use the smaller averaged residual at first order and the full residual only outside the inverse or at second order.
use_when: A finite inverse amplifies the absolute projection error too much for a one-step perturbation test.
kind: computation-to-proof
field: Computer-assisted analysis of fluid equations
status: proved
checked: Codex derived the scalar test and checked the continuation and a square-zero example.
source: https://hexagonmath.org/2612.09422v1 §13 inverse argument, lines 1920–2040, scalar norm specialization
found: 2026-12-29
---

## Statement

**PROVED.** On a Banach space X take contractions \(P:X\to Y,\ J:Y\to X\) with \(PJ=I_Y\) and Y finite-dimensional. Write \(T=JCP+L\) for bounded linear operators. Assume \(I-C\) invertible and bounds
\[
 \|C\|\le p,\quad\|(I-C)^{-1}-I\|\le r,\quad
 \|L\|\le f,\quad\|PLJ\|\le e,\quad\|L^2\|\le s .
\]
If \(Z=f+r(ep+s)<1\), then
\[
 \|(I-T)^{-1}\|\le\frac{1+r(1+f)}{1-Z}.
\]
This is the single-norm version of the paper's row inequalities. One may take \(s=f^2\).

## Why it works

**CHECKED.** Solve \(x=Jv+tLx+g,\ v=CPx\) along \(0\le t\le1\). With \(R=(I-C)^{-1}-I\), substitute the equation once more inside L to get
\[
 v=RP(g+tLg+tLJv+t^2L^2x).
\]
Now \(\|v\|\le p\|x\|\), giving the test. Invertibility starts at \(I+JRP\) for the inverse at zero. The bound on every solution gives a uniform Neumann continuation step at each invertible t, hence reaches one. For \(C=0.99,\ P(x,y)=x,\ Jx=(x,0),\ L(x,y)=(y/2,0)\) in sup norm, e=s=0. The test passes with Z=1/2 while the ordinary preconditioned error has norm 50.

## Limits

Keep the two errors distinct. A small PLJ says nothing alone about a tail eigenvector. The paper also separates the infinite tail row. Its interval tables and the nonlinear existence calculation were not replayed.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED · Open, worth testing. For a fixed physical time use a centred transfer compressed to invariant word spaces and let J include coarse observables. First test whether L has norm uniformly below one on the omitted modes. Then measure PLJ and the return through two steps. With orthogonal compression PLJ vanishes exactly, but the squared return can still consume the margin. Global fixed finite rank faces a volume obstruction. See the window test in coverage.
