---
name: Directional cap gain for maximal segment integrals
does: Gain a frequency denominator after averaging maximal line integrals over a spherical cap.
use_when: Both endpoints of the segment depend on the direction and the base point.
kind: bound
field: Harmonic analysis
status: proved
checked: CHECKED by Codex by the primitive estimate, dyadic summation and equatorial integration.
source: https://doi.org/10.5281/zenodo.25645757 Layer 5, file 05, §5.3, Lemmas 5.2–5.3, PDF pp. 187–188.
found: 2026-12-28
---

## Statement

**PROVED.** For \(F\in L^2(\mathbb R^3)\), \(e\in S^2\), \(\sigma\ge1,\tau>0\), let \(O\subset\{|\omega-e|\le2/\sigma\}\) be measurable with surface measure \(d\omega\). Define \(N_\omega F(x)=\sup_{I\subset[-2\tau,2\tau]}|\int_I F(x+t\omega)dt|\) over intervals. With unitary Fourier transform and \(\log_+ u=\max(0,\log u)\),
\[
 \int_O\|N_\omega F\|_2^2d\omega
 \le C\tau\int|\widehat F(\xi)|^2
 \min\left(\frac{\tau}{\sigma^2},\frac{(1+\log_+(\tau|\xi|))^3}{\sigma|\xi|}\right)d\xi .
\]
Take the first branch at zero. \(C\) is absolute.

## Why it works

**CHECKED.** Along one line partition starting locations into cells of length \(\tau\) and enlarge each by \(2\tau\) on either side. At frequency \(|\zeta|\sim2^i/\tau\), \(i\ge1\), the primitive has \(L^2\) norm at most \(2h\|f_i\|_2\), \(h=2^{-i}\tau\). On intervals of length \(h\), its squared supremum is bounded by twice the sum of its local squared norm divided by \(h\) and \(h\) times the local squared derivative norm. Summing gives \(O(h\|f_i\|_2^2)\) for the sum of squared maximal integrals over enlarged cells, by bounded overlap. The low band costs \(O(\tau\|f_0\|_2^2)\) by Cauchy–Schwarz.

Summing bands with weights \((1+i)^{-2}\) and integrating starting positions costs a squared logarithm and a factor \(\tau\). Plancherel transversely sets \(\zeta=\xi\cdot\omega\). The resulting frequency weight inside that factor is bounded by \(C\tau\) at every frequency, since \((1+i)^2 2^{-i}\) is bounded. This gives the first branch after taking cap area. On \(|(\xi/|\xi|)\cdot\omega|\le1/2\) each latitude meets the cap in angular length \(O(1/\sigma)\). Integrating \(1/|\zeta|\) down to \(1/\tau\) adds the third log. Away from the equator use the cap area.

## Limits

The supremum stays inside the direction average. This cannot bound a direction chosen adversarially at each point. Curved rays require a separate approximation argument.

## Tried on

- Yang–Mills (2026-12-28), ARGUED. No direct use for fixed-axis noncommuting transports. The scalar estimate also holds in an abelian theory.
- Kakeya maximal estimates (2026-12-28), ARGUED. Test variable truncations after frequency localization. A required supremum over directions would kill this direct application.
