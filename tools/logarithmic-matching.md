---
name: Matching a constant tail with a logarithmic resonance
does: Choose a scale-dependent multiple of a resonant forcing so a four-dimensional radial corrector is small at the matching radius.
use_when: A core inverse produces a constant tail while the inverse of the scaling mode grows logarithmically.
kind: multiscale
field: Critical nonlinear waves
status: proved
checked: Codex checked an elementary particular solution, the logarithmic coefficient and matching. Translated remainder not checked.
source: https://arxiv.org/pdf/2612.37563v1 pp. 22–28, (4.23), Lemma 4.2 and radial part of Lemma 4.4, (4.50), (4.60)–(4.62)
found: 2026-12-31
---

## Statement

PROVED radial step. In dimension four write $W=(1+r^2/8)^{-1}$, $T=W+rW'$, $H=-\partial_r^2-3r^{-1}\partial_r-3W^2$. Fix $0<\ell<1$, $A=6(1-\ell^4)/\ell^2$, $0<\nu<10^{-2}$ and $b=A/(12|\log\nu|)$. A regular solution of
$$H\phi=AW^2+bT$$
obeys, for $r\ge2$,
$$\phi(r)=\frac A3\frac{\log(\nu r)}{|\log\nu|}
+O_\ell\big(r^{-2}\log r+|\log\nu|^{-1}\big).$$
A uniformly bounded multiple of $T$ may be added. In particular at $r\asymp\nu^{-1}$ the tail is $O_\ell(1/|\log\nu|)$.

## Why it works

CHECKED independently. Direct differentiation gives $HT=0$ and the particular solution $A(T-1)/3$ for $AW^2$, preserving the regular zero value at the origin. Take the regular solution $HU=-T$ with $U(0)=0$. The radial Wronskian gives
$$r^3(TU'-UT')=\int_0^r s^3T(s)^2\,ds=64\log r+C+O(r^{-2}).$$
Beyond the zero $\sqrt8$ of $T$, divide by $r^3T^2$ and integrate $(U/T)'$ using $T=-8r^{-2}+O(r^{-4})$. This gives $U=-4\log r+C'+O(r^{-2}\log^2r)$. Hence $\phi=A(T-1)/3-bU$ has the stated sign and coefficient. The odd forcing is simpler since $y_1W^2=-4\partial_1 W$.

## Limits

The smallness is at the matching annulus. Do not integrate $1/T^2$ straight through its pole. CHECKED a scope discrepancy in v1 — Lemma 4.4 on p. 26 allows $|a|\le\nu$, while Step 2 on p. 28 invokes $|a|\le\nu/|\log\nu|$. The radial calculation has no translation parameter. I did not verify the translated estimates in that larger range, the energy bootstrap or the blowup conclusion.

## Tried on

- Yang–Mills (2026-12-31). ARGUED, no direct use. A scale mode with these two inverse tails and a uniform complementary estimate would be needed. The focusing scalar sign supplies no Wilson comparison.
- Soliton resolution for critical waves (2026-12-31). ARGUED, untested for general data. Project the interaction onto the scaling mode first. A zero projection removes the advertised balance.
