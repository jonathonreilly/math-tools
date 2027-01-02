---
name: A positive bandlimited envelope without real zeros
does: Dominate a quadratic resolvent tail using a nonnegative compactly supported Fourier multiplier.
use_when: A finite frequency window is available but isolated zeros of a Fejér kernel miss spectral atoms.
kind: bound
field: Analytic number theory
status: proved
checked: Fourier pair and strengthened lower envelope by Codex (hand check)
source: https://hexagonmath.org/2612.09529v1 §5, quadratic twists, lemma on the even bandlimited majorant
found: 2026-12-29
---

## Statement

PROVED. With $s(t)=\sin(\pi t)/(\pi t)$, $s(0)=1$, put
$$K(t)=s(t)^2+\tfrac12s(t-1/2)^2+\tfrac12s(t+1/2)^2.$$
For the transform with phase $-2\pi i t\xi$, $\widehat K=(1+\cos\pi\xi)(1-|\xi|)_+$. The paper gives $K(t)\ge4/[9\pi^2(1+t^2)]$.

CHECKED stronger version. For every real $t$,
$$K(t)\ge\frac1{\pi^2(t^2+1/4)}.$$
Thus for any finite positive measure $\mu$ and $a>0$,
$$\int\frac{d\mu(x)}{x^2+a^2}\le\frac{\pi^2}{4a^2}\int_{-1}^1\widehat K(\xi)\operatorname{Re}\widehat\mu(\xi/(2a))\,d\xi.$$

## Why it works

CHECKED. The half shifts exchange sine and cosine squares. The mean of the two reciprocal squared denominators is at least the reciprocal of their mean $t^2+1/4$. The unshifted denominator is smaller still. Add the complementary numerators and extend by continuity. The transform follows by convolving interval indicators and translating. Apply Fourier inversion at $x/(2a)$. The tail constant $1/\pi^2$ cannot increase since $t^2K(t)$ tends to it.

## Limits

Power-law tails still demand integrability. Nonnegative Fourier weights allow upper estimates on the real transform. A nearby vacuum atom can dominate. The paper's arithmetic applications depend on additional hypotheses which I did not verify.

## Tried on

- Yang–Mills (2026-12-29), ARGUED, untested. Probe a vacuum-subtracted positive spectral measure of a smeared observable through a real-time window. Reject if only Euclidean-time data are controlled, or if the spectral mass bound grows under refinement. Bounded resolvent averages alone cannot exclude arbitrarily small weights at low energy.
