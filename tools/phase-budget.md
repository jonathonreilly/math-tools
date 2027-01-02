---
name: Charging imaginary determinant growth to jumps of the argument
does: Control an averaged log determinant under selective imaginary regularization by a phase variation budget.
use_when: A periodic Hermitian family is monotone between low-rank resets and coercivity holds on selected coordinates.
kind: bound
field: Spectral theory
status: proved
checked: CHECKED here, derivative signs, rank-one argument changes and the regularization cost
source: https://arxiv.org/pdf/2612.36474 Lemma 6.2 and App. D, pp. 21 and 39–41, equation (D.1)
found: 2026-12-27
---

## Statement

PROVED in the diagonal sampling case. CHECKED finite matrix form. Let $H(x)$ be Hermitian and piecewise Lipschitz on the unit circle with finitely many cuts. Let $W(x)\ge0$ be piecewise constant there. Suppose $H'\ge aW$ almost everywhere with $a>0$. Decompose all jumps in a period into $r$ Hermitian rank-one increments of $H$ and $m$ signed rank-one increments of $W$ with intermediate $W$ nonnegative. With $E\in\mathbb R,\delta>0,\eta\ge0$ set $Z_s=(E+i\delta)I-H+isW$. Then
$$0\le\int_0^1\log\frac{|\det Z_\eta(x)|}{|\det Z_0(x)|}\,dx\le \frac{\pi\eta}{a}(r+m/2).$$
For $N$ shifted monotone samples with one wrap each and $W$ the diagonal indicator of one positive-slope interval, $r=N,\ m\le2N$.

## Why it works

CHECKED. Take the sum $\Theta$ of upper half-plane eigenvalue arguments, including multiplicity. This is a periodic single-valued lift of the determinant phase on accretive-imaginary matrices. Put $B=-\Im Z_s^{-1}=(Z_s^{-1})^*(\delta I+sW)Z_s^{-1}>0$. On smooth pieces
$$\partial_x\Theta=\operatorname{Tr}(BH')\ge a\operatorname{Tr}(BW)=a\partial_s\log|\det Z_s|.$$
For a real rank-one change the determinant ratio follows a segment $1+t c v^*Z^{-1}v$, $c$ real, hence its continuously followed argument costs at most $\pi$. Orient an imaginary change positively, reversing if necessary. Its ratio has real part at least one, costing at most $\pi/2$. Periodicity pays the continuous increase from these jumps. Integrate in $s$.

## Limits

The regulators and positivity of the derivative are load-bearing. The bound is extensive when cuts proliferate. Removing $\delta$ in infinite volume requires additional control.

## Tried on

- Yang–Mills (2026-12-27) — ARGUED, untested. For a determinant after blocking, look for a phase deformation with a low-rank reset on winding modes only. Stop if the negative derivative part has bulk rank or the number of boundary resets grows with the cutoff.
