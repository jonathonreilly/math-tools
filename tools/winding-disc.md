---
name: Filling a disk by quantized Riesz mass
does: Produce a positive harmonic disk from a high center, local energy control and less than one unit of Laplacian mass.
use_when: A logarithm exists near good level circles but holes may obstruct an interior branch. Conversion of flux to winding is available.
kind: local-to-global
field: Complex dynamics
status: proved
checked: Explicit energy threshold and winding normalization by Codex (hand check)
source: https://hexagonmath.org/2612.09530v1 §3, level-band energy and centers lemmas
found: 2026-12-29
---

## Statement

PROVED mechanism, CHECKED with explicit constants. On a neighborhood of $\overline B(a,2r)\subset\mathbb C$, $r>0$, let $L\ge0$ be continuous, subharmonic and locally $W^{1,2}$. On $\{L>0\}$ require $L=\log|F|$ for a single-valued nonvanishing holomorphic $F$. Set $\mu=\Delta L/(2\pi)$. If $\mu(B(a,2r))<1$ and
$$L(a)>h+\sqrt{4\pi\int_{B(a,2r)}|\nabla L|^2\,dA},\qquad h\ge0,$$
then $L>h$ and $L$ is harmonic on $B(a,r)$.

## Why it works

CHECKED. Polar integration selects a radius $r<t<2r$ with absolutely continuous trace and circle energy at most the disk energy divided by $r$. Cauchy–Schwarz bounds oscillation by the displayed square root. The circle maximum dominates $L(a)$, so the circle is in the positive region. Its normalized normal flux equals $\mu(B(a,t))$ by Green's identity, using a smooth collar and distributional Laplacian inside. Cauchy–Riemann converts flux to the winding of $F$ on the circle. This integer is zero. Positivity of $\mu$ gives harmonicity inside, then use the minimum principle.

PROVED supply trick. For smooth nonnegative $\psi$ supported on positive levels choose $\Phi''=\psi$, $\Phi(0)=\Phi'(0)=0$. With a smooth nonnegative compact cutoff $\chi$,
$\int\chi\psi(L)|\nabla L|^2=\int\Phi(L)\Delta\chi\le\sup_{\mathrm{supp}\chi}L\,\|\Delta\chi\|_1\|\psi\|_1$.
This bounds how much gradient energy a narrow band can carry.

## Limits

A local harmonic conjugate on each small patch does not ensure integral winding around the whole circle. The paper's distortion, iteration and dimension estimates were not audited.

## Tried on

- Yang–Mills (2026-12-29), ARGUED, untested. A holomorphic finite-volume partition function permits a zero-exclusion test in complex coupling. Check normalized mass first. Dividing the logarithm by volume reduces each zero's mass to reciprocal volume, destroying the unit threshold. No bound on the real defect follows from zero exclusion alone.
