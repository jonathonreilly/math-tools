---
name: Limit laws for compensated overlaps ordered by size
does: Identify the jump intensity or critical Gaussian variance of bounded-shape Poisson tuples.
use_when: A leading response cancels and several large random grains must intersect to produce a fluctuation.
kind: concentration
field: Stochastic geometry
status: proved
checked: Codex checked the ordered Jacobian, connected-diagram exponents and half-log variance.
source: https://hexagonmath.org/2612.09430v1 §5 Bounded shapes lemma, §8 fixed-intensity grain application
found: 2026-12-29
---

## Statement

**PROVED.** Let a Poisson process on \(\mathbb R^D\times(0,\infty)\) have intensity \(dx\,l(r)dr\), locally finite away from zero, with \(l(r)\sim c r^{-1-\alpha}\), as r tends to infinity, c>0 and \(1<\alpha<2\). For an integer q≥1 order a tuple by increasing size. Use \(x_1=n^{1/D}a,\ r_1=r,\ x_i=x_1+r^{1/D}z_i,\ r_i=rw_i\). Restrict a to a fixed bounded measurable set and shape \(\omega=(w_i,z_i)_{i>1}\) to \(1<w_2<\cdots<w_q\le L,\ |z_i|\le L\) for fixed L>1. Put \(dM=c^q\prod_{i>1}w_i^{-1-\alpha}dw_i\,dz_i\) and \(\nu=1+q(\alpha-1)\). Integrate a deterministic real kernel K against the product of compensated measures off diagonals on this ordered region. Require \(|K_n|\le C_Lr\) and \(K_n/r\to k(a,\omega)\) almost everywhere whenever \(r\to\infty,\ r/n\to0\).

* If ν<2 restrict r to \([\epsilon,H]n^{1/\nu}\) with \(0<\epsilon<H<\infty\). After division by \(n^{1/\nu}\) the limit is the compensated Poisson integral of \(\rho k\) with intensity \(da\,\rho^{-1-\nu}d\rho\,dM\) on that ρ interval.
* If ν=2 restrict r to \([r_0,\sqrt n]\) for fixed sufficiently large \(r_0\). Division by \(\sqrt{n\log n}\) gives a centred normal limit of variance \(\tfrac12\int k^2\,da\,dM\).

## Why it works

**CHECKED.** The extra centres and sizes cost \(r^{2(q-1)}\), giving \(nr^{-1-\nu}\). Compensation removes singleton blocks. A connected diagram of h rows and v points at size B costs \(O(nB^{-1-v(\alpha-1)})\) before weights. On the jump band only v=q survives, and ordering gives a unique identification. At criticality the variance integrates dr/r only up to √n. Higher connected terms sum to \(O(n^{h/2})\) for h>2 and disappear after normalization.

## Limits

Removing the bands needs separate tail bounds. Extending the critical variance calculation up to n would double the coefficient. I did not audit all conditional insertion errors or the numerical example.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED · No direct use. Cancellation of a bulk term is suggestive, but a Poisson representation with independent disjoint regions and the stated tail geometry has not been supplied.
