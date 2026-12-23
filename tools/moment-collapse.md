---
name: Fourth moment collapse from a weighted flux identity
does: Upgrades weak fourth-power control to strong local convergence while allowing an energy defect measure.
use_when: A continuous primitive can multiply a flux balance and carry its defect unchanged.
kind: rigidity
field: Nonlinear PDE
status: proved
checked: CHECKED by Codex, product rule, centered fourth power and defect cancellation by hand
source: https://arxiv.org/pdf/2612.32945v1#page=31 (Appendix B, equations (B.10)–(B.13), pp. 31–32)
found: 2026-12-22
---

## Statement

PROVED in a rescaling limit. CHECKED implication. On an open time-space strip let real $w_n,w_n^2,w_n^3$ converge weakly locally in $L^4,L^2,L^{4/3}$ to $w,m_2,m_3$ and let $w_n^4$ converge as local Radon measures to $m_4$. Put $E=m_2/2$, $Q=m_3/3$. Suppose a continuous $F$ and a locally finite Radon measure $\mu$ satisfy in distributions
$$F_x=w,\quad F_t=-E,\quad E_t+Q_x=-\mu,\qquad
(FE)_t+(FQ)_x=m_4/12-F\mu.$$
Then $w_n\to w$ strongly in $L^4_{\rm loc}$.

## Why it works

CHECKED. Test the first flux law with a smooth compactly supported test times a local mollification of $F$. Its derivatives converge strongly in the conjugate spaces and the primitive converges uniformly on compacta. The product law thus has right side $-E^2+wQ-F\mu$. Comparing gives $m_4-4wm_3+3m_2^2=0$. Expand $(w_n-w)^4$. Its distributional limit is $-3(m_2-w^2)^2$, a nonpositive measure. Positivity forces zero. Cutoffs equal to one on compact subsets finish the claim.

## Limits

The two laws must contain the same $\mu$ with the indicated multiplier. Weak moment limits alone do not imply this identity. I did not check every viscosity remainder or the terminal-time passage.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, untested. For a projected scalar field try pairing a Ward identity with a smoothed potential. An additional contact term with uncontrolled sign defeats the square identity. Even scalar strong convergence would leave the full spectral estimate open.
- Inviscid limits of Burgers-type regularizations (2026-12-22) — check the fourth-moment law before attempting pointwise regularity.
