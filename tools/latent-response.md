---
name: Directional score bound for latent resampling
does: Bound resampling variance by the response in directions seen by the observable.
use_when: The conditional density is an exponential tilt or a smooth normalized family.
kind: decay-and-gaps
field: Bayesian probability
status: proved
checked: Dec 18 scan derived the projected separator variant (6)–(7)
source: 2612.29319v1 [Syamantak Kumar, Purnamrita Sarkar, Kevin Tian and Yusong Zhu, Proposition 3, (13)–(14), (20)–(21)](https://arxiv.org/html/2612.29319v1) [2026-12-18 L184–222](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-18-astra63.md#L184-L222)
found: 2026-12-18
---

## Statement

Draw $w\sim\nu$ with Poincaré gap $\lambda>0$, then $x$ with density proportional to $e^{s(w)\cdot T(x)}$ over a common base. Assume finite normalizers and $\mathrm{Cov}_v(T)\preceq BI$ at every tilt, $\|Ds\|\le G$. For square-integrable $f$, $\mathrm{Var}(f)\le(1+BG^2/\lambda)E\mathrm{Var}(f|w)$. More locally, for $m=E(f|w)$ in the form domain of an ergodic gradient Laplacian $H$, $\mathrm{Var}(m)\le\|1_{(0,\tau)}(H)m\|^2+E|\nabla m|^2/\tau$, $\tau>0$.

## Why it works

Differentiate the normalized mean to obtain $Ds^T\mathrm{Cov}(T,f|w)$. Apply directional Cauchy–Schwarz and total variance, or split the spectrum before bounding the gradient.

## Limits

The retained low projection needs an independent estimate. A single centered statistic $h(w)$ gives the lower test $|\mathrm{Cov}(f,h)|^2/\mathrm{Var}(h)$.

## Tried on

- Yang–Mills mass gap (2026-12-18): Open. Keep both old pins and the square-root diagonal outer law. For $b^3$ links and comparable direction count, inverse cutoff $O(b^q)$ and comparable tail, RMS response $b^{-\alpha}$ needs $\alpha>3+q/2$. No rate was obtained.
