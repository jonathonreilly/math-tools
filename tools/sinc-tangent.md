---
name: A global supporting line for the first lobe of sinc
does: Two odd moments certify the initial sign of a sine transform for a sharp time interval.
use_when: An unbounded frequency tail prevents pointwise use of positivity of the sine.
kind: bound
field: Spectral analysis
status: proved
checked: CHECKED by Codex by differentiating in squared frequency and comparing tangents at the first zero
source: https://doi.org/10.5281/zenodo.25655908 §1.3 equation (1.4) p. 3
found: 2026-12-26
---

## Statement

PROVED. Let ν≥0 on [0,∞), with finite and strictly positive m₁=∫x dν and m₃=∫x³ dν. Put Ω=√(m₃/m₁). For 0≤T≤π/Ω,
\[
 \int\sin(Tx)\,dν\ \ge\ (m_1/\Omega)\sin(T\Omega).
\]
Equality is achieved by mass m₁/Ω at Ω.

## Why it works

CHECKED. Put f(y)=sin(√y)/√y, f(0)=1. With z=√y the numerator of 4z⁵f″(y) is (3−z²)sin z−3z cos z. It starts at zero and its derivative z(sin z−z cos z) is nonnegative up to π. For z≥π,
\[
 f(z^2)\ge-(z-\pi)/z\ge(\pi^2-z^2)/(2\pi^2).
\]
The last line is the tangent at π². By convexity it dominates every earlier tangent to the right of π². Thus the tangent at T²Ω² is a global minorant. Integrate at T²x² against x dν/m₁ and multiply by Tm₁.

## Limits

No strict sign at the endpoint. The single atom changes sign immediately afterwards. Spectral positivity and a third-moment bound are essential inputs to this argument.

## Tried on

- Yang–Mills (2026-12-26), ARGUED. A short-time sign of a response does not exclude a small low-energy atom. No gap estimate seen. The first check for a continuum response is whether the third moment remains bounded after smearing.
