---
name: Chebyshev filtering of local heat-bath projections
does: Bounds a static covariance in terms of the slow spectral weights of the two observables and their separation.
use_when: Local redraws preserve a physical subspace and distant supports need many updates to interact.
kind: decay-and-gaps
field: Probability and mathematical physics
status: proved
checked: Read the three-dimensional argument and derived the color and clique constants in four dimensions by hand. The observable-specific splitting is a hand corollary.
source: https://doi.org/10.5281/zenodo.25687462 §5.2, Lemmas 5.2–5.4 and Theorem 5.5, with credit there to Yates
found: 2026-12-27
---

## Statement

PROVED in the source for three-dimensional links. CHECKED by hand in the following form. Use an even rectangular periodic SU(2) Wilson lattice in dimension $m=3$ or $4$, with periods at least four, finite nonnegative plaquette couplings, and link redraws $E_e$ conditional on every other link. Write $H_b=\sum_e(1-E_e)$ and $P$ for the average of the $2m$ parallel redraws by direction and transverse parity. Let centered, gauge-invariant $F,G$ be square-integrable, with supports at graph distance $d$ when two links on a plaquette are adjacent. For $0<t<1$, $R=\mathbf1_{(t,1]}(P)$,
$$
 |\langle G,F\rangle|
 \le \|RG\|\|RF\|+\operatorname{sech}(d\operatorname{arcosh}(2/t-1))\|F\|\|G\|.
$$
If $H_b\ge\gamma>0$ on centered invariant functions, one may set $t=1-\gamma/[2m(\gamma+2(m-1))]$ and omit the first term.

## Why it works

Each update class reaches only neighboring links. Up to degree $d$ any polynomial of $P$ taking value one at one preserves the matrix element. Apply a normalized Chebyshev polynomial small on $[0,t]$, then split spectrally. For the gap version, each adjacent pair lies in one plaquette and each link in $2(m-1)$. Completing a square on every plaquette bounds the sum of squared class energies by $H_b(H_b+2(m-1))$ in form sense. Cauchy–Schwarz then gives $2m(1-P)\succeq H_b(H_b+2(m-1))^{-1}$.

## Limits

A heat-bath gap is distinct from a physical transfer gap. The filter pays both standard deviations. Slow weight concentrated in a single measured direction can defeat the bound.

## Tried on

- SU(2) two opposite electric cuts (2026-12-27), ARGUED, open. At equal couplings bound the slow projection of one seam action. A near-invariant trial with large overlap tests the budget in (7) of the scan. A volume-independent heat-bath gap has not been supplied.

