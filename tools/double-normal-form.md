---
name: Joint small-step and small-radius normal form
does: Factor the nonequivariant remainder into a sixth power of step size and a tenth power of radius.
use_when: A nearly identity rotation has small divisors and the normal gap also vanishes near a shrinking circle.
kind: multiscale
field: Fast-slow dynamics
status: proved
checked: Codex checked the nilpotent inverse, divisor order and error divided by the weak normal rate
source: https://hexagonmath.org/2612.05884v1 §5, control in step size and radius, and §6, balancing normal displacements
found: 2026-12-22
---

## Statement

PROVED (normalization step). Let a smooth real local family on $(w,Z)\in\mathbb C\times\mathbb R$ fix zero for every small real $\delta$, with
\[
 F_\delta(u)=u+\delta\,\Omega(|w|^2)Ju+O(\delta^2),\qquad
 Ju=(iw,0),\quad\Omega(0)\ne0
\]
for smooth real $\Omega$. After a smooth local conjugacy equal to the identity at $\delta=0$ the map is
\[
 (w A(|w|^2,Z,\delta),\,Z+\delta^2 B(|w|^2,Z,\delta))
     +\delta^6 R(u,\delta),
\]
where every spatial derivative of $R$ through order nine, including its value, vanishes at zero. The assertion is local with smooth parameter dependence where the frequency stays away from zero.

## Why it works

CHECKED. Write $S_t=e^{tJ}$ and $\mathcal D K=DK\,Ju-JK$. On the zero rotation-average part invert by integrating $(t-\pi)S_{-t}K(S_tu)/(2\pi)$ from zero to $2\pi$. For $W=\Omega Ju$ the homological operator is $L=\Omega\mathcal D-B_0$, $B_0K=d\Omega(K)Ju$. Since $B_0^2=0$ and it commutes with $\Omega\mathcal D$, $L^{-1}=A_0^{-1}+A_0^{-2}B_0$ for $A_0=\Omega\mathcal D$. Changes of order $\delta^{k-1}$ remove noninvariant parts at orders $k=2,\dots,5$.

Diagonalize the linear part after subtracting identity and dividing by $\delta$. For a degree two through nine monomial $w^p\bar w^q Z^l$ in output of weight $m$ remove it only if $p-q\ne m$. The divisor starts with $i\Omega(0)(p-q-m)\delta$. The change is $O(\delta^5)$ and conjugating an identity plus $O(\delta)$ preserves the $O(\delta^6)$ error. Average once more.

## Limits

For squared radius $s\le C\tau$ and normal rate comparable to $\delta^2s\tau$, thickness $\delta^2s^2$ makes angular variation $O(\delta^3s^2)$ and rescaled remainder $O(\delta^4s^3)$, both small relative to that rate for bounded $\tau>0$. This assumes the stated rate. I did not verify the oscillator interval certificates.

## Tried on

- Yang–Mills (2026-12-22). ARGUED · Untested. Try to eliminate angular terms of a smooth finite-dimensional block map only after checking a uniformly nonzero rescaled frequency. A marginal mode with zero frequency or a growing count of near resonances defeats this inverse.
