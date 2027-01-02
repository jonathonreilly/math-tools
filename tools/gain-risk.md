---
name: Turning training gain into a lower bound for every full fit
does: A large empirical improvement plus a covering bound forces positive population error even at a fixed target.
use_when: A rich model can correlate with noise and the estimator nearly minimizes over the whole class.
kind: bound
field: Statistical learning theory
status: proved
checked: CHECKED here, exponential tilt and net transfer for arbitrary iid design
source: https://arxiv.org/pdf/2612.36453 Prop B.1 and Lemma B.2, p. 23
found: 2026-12-27
---

## Statement

PROVED, design-independent form of the argument. Take independent identically distributed inputs $X_i$, responses $Y_i=f(X_i)+\epsilon_i$, independent centered Gaussian noise of variance $\sigma^2>0$ independent of the inputs, and deterministic classes $\mathcal G_n$ with $|g|,|f|\le H$ for $H>0$. Assume measurable suprema and fits. Write $L_n$ for mean squared training loss. For $\log(en)\le\rho_n=o(n)$, fixed $A,b>0$, suppose
$$\log N(n^{-4}/2,\mathcal G_n,\|\cdot\|_\infty)\le A\rho_n,\qquad L_n(f)-\inf_{\mathcal G_n}L_n\ge b\rho_n/n$$
with the second inequality holding with probability tending to one. Every member within fixed $\kappa/n$ of the infimum then has $\mathbb E_X(g(X)-f(X))^2\ge c\rho_n/n$ simultaneously with probability tending to one, for some fixed $c>0$ and fresh $X$.

## Why it works

CHECKED. Put $u=g-f$, $I=L_n(f)-L_n(g)$ and $J=(\exp((2\sigma^2\lambda^2-\lambda)_+4H^2)-1)/(4H^2)$. For deterministic $g$ integrate the Gaussian linear term then bound the exponential in $u^2$ by its chord from zero to $4H^2$. Thus $\mathbb E e^{n\lambda I}\le e^{nJ\mathbb Eu^2}$. An internal $n^{-4}$ net obtained by choosing one member per occupied ball gives, with failure probability at most $e^{-\rho_n}$, $\lambda I\le J\mathbb Eu^2+(A+1)\rho_n/n$ on the net. Transfer to the class costs at most $n^{-4}(2\lambda(\overline{|Y|}+H)+4HJ)$. Choose $\lambda>\sigma^{-2}$ with $\lambda b>A+2$. The mesh and fit errors are negligible, so $c=1/(2J)$ works.

## Limits

The tilt constant can be very small after inversion. A single candidate's average gain does not imply the required probability statement. The full depth-selection result was not checked.

## Tried on

- Yang–Mills (2026-12-27) — ARGUED, no use seen. Noise fitted on finite samples would not certify a pressure inequality.
