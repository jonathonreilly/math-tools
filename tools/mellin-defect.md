---
name: Selecting a Mellin weight by cancellation of the next moment
does: Find the unique transform weight for which a shifted dilation and a spin connection do not generate a second moment.
use_when: An affine frequency vector field acts on a Mellin kernel and includes an inverse-frequency correction.
kind: algebraic
field: Mathematical physics
status: conditional
checked: CHECKED by hand, shell identities and integration by parts for compactly supported data
source: https://arxiv.org/pdf/2612.35754v1 §§3.1–3.3, Eqs. 3.5–7, 3.42–50 and 3.55
found: 2026-12-26
---

## Statement

PROVED for the generator prescription of [§3.3](https://arxiv.org/pdf/2612.35754v1#page=19). Let \(m>0,\sigma=\pm1,\ s\in\mathbb Z\), and \(a(\omega,\phi)\) smooth, compactly supported away from both endpoints of \(0<\omega<\infty\), periodic in \(\phi\). Write \(F_\Delta a=\int_0^\infty\omega^{\Delta-1}e^{i\sigma(\omega+m)u}a\,d\omega\). For
\(D=e^{-i\phi}[-(\omega+2m)\partial_\omega+i\partial_\phi+2m\sigma s/\omega]\),
\[
 F_\Delta(Da)=e^{-i\phi}\{(i\partial_\phi+u\partial_u+\Delta+i\sigma mu)F_\Delta a
 +2m(\Delta-1+\sigma s)F_{\Delta-1}a\}.
\]
The lower weight disappears identically for all such inputs precisely at \(\Delta=1-\sigma s\).

## Why it works

CHECKED \(p^0=\omega+m,\ p^+=\omega e^{i\phi},\ p^-=(\omega+2m)e^{-i\phi}\) give \(p^+p^--(p^0)^2=-m^2\). Differentiating \((\omega+2m)\omega^{\Delta-1}\) yields the same lower power as the helicity connection. The unshifted generator alone misses this condition.

## Limits

The shell is complex. Without endpoint control add the boundary term \(-e^{-i\phi}[(\omega+2m)\omega^{\Delta-1}e^{i\sigma(\omega+m)u}a]_0^\infty\). ARGUED conditional for physical amplitudes. I did not verify the helicity frame, contour localization or removal of endpoint terms on scattering states.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED failed as a source of mass. The mass is inserted as a representation parameter before the test, even for a free particle.
