---
name: Trace-adapted diffusion distance
does: Turn any positive-time trace profile into square-summable weighted spectral coordinates.
use_when: The short-time heat trace grows too quickly for a prescribed distance integral.
kind: bound
field: Probability and spectral theory
status: proved
checked: Codex checked the sharp scalar majorant and equality case by hand
source: https://arxiv.org/abs/2612.34790 §3, Theorems 3.8–3.9, pp. 11–12
found: 2026-12-22
---

## Statement

PROVED (spectral form). On a probability space let \(1,\nu_i\) be a countable orthonormal family of measurable functions, the nonzero semigroup modes, with multipliers \(1,e^{-t s_i}\), \(s_i\ge0\), and \(G(t)=1+\sum_i e^{-t s_i}<\infty\) for every \(t>0\). Use
\[
c_i=\int_0^\infty e^{-t-2ts_i}G(2t)^{-2}\,dt .
\]
Then \(\Phi(x)=(\sqrt{c_i}\nu_i(x))_i\) lies in \(\ell^2\) almost everywhere, separates different coordinate lists there, and \(\mathbb E\|\Phi\|^2\le1/4\). The norm of the difference gives a metric after identifying equal lists. With a finite measurable shared upper envelope \(B\ge G\), replacing \(G(2t)^{-2}\) by \(B(2t)^{-1}\) gives bound 1.

## Why it works

CHECKED. Tonelli reduces the first mean to the exponential average of \((G-1)/G^2\). Subtracting from \(1/4\) leaves \((G-2)^2/(4G^2)\). The identity semigroup on two atoms attains equality. Strictly positive weights preserve each coordinate. The cancellation takes place **inside** the time integral.

## Limits

An almost everywhere bound gives neither uniform diagonal control nor a lower bound on damping. The paper defeats fixed positive weights by tuning a spectrum to have harmonic Laplace coefficients. I did not check the chain realization of that spectrum or the Ray process construction.

## Tried on

- ARGUED — Yang–Mills (2026-12-22), failed as a gap detector. An additional zero mode saturates the very bound one might hope to use. It can still normalize a finite-volume spectral embedding.
