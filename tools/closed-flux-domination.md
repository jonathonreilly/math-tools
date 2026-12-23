---
name: Gaussian domination with a closed Villain flux
does: Bounds every real curvature moment-generating function by that of white noise while retaining all flux sectors.
use_when: A compact bond integral has nonnegative Fourier coefficients and integer face variables satisfy an exact cocycle condition.
kind: bound
field: Abelian gauge theory
status: proved
checked: Codex checked the dual sign, annihilation of the continuous twist and summability by hand.
source: https://hexagonmath.org/pdf/2611.00321v2 Theorem 3.1, pp. 12–14, especially (3.2)–(3.3). Also https://github.com/marikgoldstein/qed3-mass-gap/blob/ae798153b56caf21b5efdfac843fa8aeece07744/paper/mass_gap_abelian_higgs_3d.pdf Appendix B.
found: 2026-12-22
---

## Statement

**PROVED · finite cochain version of the calculation.** Let $D:\mathbb R^b\to\mathbb R^p$, $E:\mathbb R^p\to\mathbb R^c$ be integer matrices with $ED=0$. Take $\gamma>0$, uniform $B$ in a product of periods $2\pi/\gamma$ and counting measure on $v\in(2\pi/\gamma)\mathbb Z^p$ with $Ev=0$. Give them density proportional to $H(B)e^{-|F|^2/2}$ where $F=DB+v$, $H$ periodic, nonnegative, integrable, nonzero in $L^1$ and all its Fourier coefficients real nonnegative. Then
\[
 \mathbb E e^{a\cdot F}\le e^{|a|^2/2}\quad(a\in\mathbb R^p),\qquad
 \mathbb EF=0,\quad {\rm Cov}(F)\preceq I .
\]
HP obtains $H$ by integrating positive radial weights times products of $e^{z_b\cos(\gamma B_b)}$, $z_b\ge0$, with source-independent radial penalties.

## Why it works

**CHECKED** Impose $Ev=0$ by integrating $t\in[0,1]^c$ against $e^{i\gamma t\cdot Ev}$. Complete the square and Poisson-sum each face. With $u=m-E^Tt$, $m\in\mathbb Z^p$, the remaining terms after removing $e^{|a|^2/2}$ are proportional to
\[
 e^{-\gamma^2|u|^2/2}\widehat H(-D^Tm)e^{-i\gamma u\cdot a}.
\]
Here $D^Tu=D^Tm$ is integral, so bond integration gives a nonnegative coefficient even for the twisted face sum. The Gaussian sum is uniformly bounded in the shift and $|\widehat H|\le\|H\|_1$. Drop the phase to obtain the untilted partition function. Differentiate at the touching point zero.

## Limits

**CHECKED** Restricting to one flux class changes the dual problem. A signed character coefficient or a nonlinear Bianchi identity breaks the displayed argument. The estimate is insensitive to a photon mass and gives no clustering.

## Tried on

- **ARGUED · Pure SU(2) Yang–Mills (2026-12-22), failed for the literal transfer.** Face logarithms obey a transported nonlinear identity. Check a cube of noncommuting links before assuming $ED=0$. The estimate is useful as an abelian control for compactness only.
