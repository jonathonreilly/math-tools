---
name: Finite-transform pole proposals and a moment veto
does: Use a fitted decay rate as a hypothesis that positive moments can refute.
use_when: Only a short equally spaced Euclidean time series is observed.
kind: computation-to-proof
field: Inverse problems
status: tested-only
checked: Scan author checked the removable singularity and necessary matrix inequality
source: 2612.32610 [Aliberti et al., §2.1, eqs. (4)–(6)](https://arxiv.org/pdf/2612.32610#page=3) [2026-12-22 L394–404](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-22-astra63.md#L394-L404)
found: 2026-12-22
---

## Statement

For $C_n=\int_0^1 q^n d\mu(q)$ with finite positive $\mu$, support in $[0,q_*]$ implies $[C_{i+j+1}]\preceq q_*[C_{i+j}]$ at every available order. A proposed energy edge $E_*$ corresponds to $q_*=e^{-E_*\Delta t}$. The source fits rational functions to the finite transform on circles with small truncation terms, keeps recurring real poles in the unit interval and refits amplitudes in time.

## Why it works

Test each matrix difference on a polynomial and integrate $(q_*-q)|p(q)|^2$. A single component contributes $(1-(q/z)^N)/(1-q/z)$ to a length-$N$ transform. The apparent pole at $z=q$ is removable, so persistence of a fitted pole concerns an extrapolation.

## Limits

The matrix test is necessary. The fit is empirical. Adding $\epsilon q_{\rm slow}^n$ above the proposed edge changes each measurement by at most $\epsilon$ while changing the asymptotic rate.

## Tried on

- Yang–Mills mass gap (2026-12-22): Open. Remove backward propagation from circle data and use the correct limiting reflected stress correlations. One rigorous negative direction can exclude a proposed edge.
