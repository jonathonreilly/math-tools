---
name: Lorentzian amplification by real impedance and two deficits
does: Replace a resonant frequency average by a real boundary problem bracketed by weighted means.
use_when: A reciprocal lossless one-dimensional medium is uniform beyond a finite depth.
kind: comparison
field: Wave propagation
status: proved
checked: CHECKED flux, Wronskian, both square deficits, monotone comparison and constant profile (assistant)
source: https://mathpreprints.org/SMTNR.QVMTK/v2.pdf Theorem 1(a)–(b) and (d), (2.2)–(2.9), pp. 5–7 · Prior library source at https://hexagonmath.org/2612.08300v1 §2.1, scalar law parts (a)–(b)
found: 2026-12-26
---

## Statement

PROVED. Let measurable real $Z$ satisfy $0<Z_{\min}\le Z\le Z_{\max}<\infty$ on $\tau\ge0$, with $Z=Z_b$ for $\tau\ge T>0$. Solve $v'=-sf/Z,\ f'=-sZv$. For the forced solution take $f(0)=1,\ f(T)=Z_bv(T)$ and set $Y(s)=v(0)$. Separately at $s=-i\omega$ impose $f(0)=0,\ Z_bv(T)-f(T)=Z_b$ and write $A(\omega)=v(0)$. For $\eta>0$ and $\langle h\rangle=\int_0^\infty 2\eta e^{-2\eta\tau}h(\tau)d\tau$,
$$\frac{Z_b}{\langle Z\rangle}\le\frac2\pi\int_0^\infty\frac{\eta|A(\omega)|^2}{\eta^2+\omega^2}d\omega=Z_bY(\eta)\le Z_b\langle 1/Z\rangle.$$
Equality at either end requires $Z=Z_b$ almost everywhere.

PROVED monotone improvement. With $Z$ nondecreasing, $Z_bY(\eta)$ increases weakly from one, stays at most $Z_b/Z(0+)$ and $1/Y(\eta)\le\exp\langle\log Z\rangle$. For nonincreasing $Z$ these inequalities and monotonicity reverse.

## Why it works

CHECKED. The derivative of $\Re(v\bar f)$ is $-\Re(s)(Z|v|^2+|f|^2/Z)$. Thus $Y$ is positive real with no boundary poles and the conserved two-solution determinant gives $|A|^2=Z_b\Re Y$. At real $\eta$ the forced ratio $q=f/v>0$ satisfies $q'=\eta(q^2/Z-Z)$. Integration yields $\langle Z\rangle-q(0)=\langle(q-Z)^2/Z\rangle/2$. Apply the same identity to $1/q,1/Z$. This bounds $Y$ on the positive axis and removes the linear term from the CITED Herglotz representation, leaving the Poisson integral. Constant impedance gives one throughout.

CHECKED. Integrating the Wronskian gives $A=Z_b v_{\rm forced}(T)$ at imaginary frequency. Analytic continuation through the frequency axis excludes singular boundary mass. For nondecreasing $Z$, the backward solution $q$ stays above $Z$. Indeed a strict drop below $Z$ makes the forward derivative negative until the terminal datum, impossible. For $\eta_1<\eta_2$, the difference $q_1-q_2$ solves a linear equation with terminal zero and forcing $(\eta_1-\eta_2)(q_2^2-Z^2)/Z\le0$. Thus $q_1(0)\ge q_2(0)$. Integrate $(\log q)'=2\eta\sinh(\log(q/Z))\ge2\eta\log(q/Z)$ against $e^{-2\eta\tau}$ for the geometric bound. The zero-frequency limit follows from the means. Use reciprocal impedances for the reverse case.

## Limits

Loss can absorb flux and discrete spectral mass can be invisible to a boundary density. I did not check the multidimensional scattering, physical models or simulations.

## Tried on

- Yang–Mills mass gap (2026-12-26) · ARGUED · No direct use seen. A transfer resolvent average can miss a weak low-energy state. Insert an arbitrarily small positive spectral weight near zero to kill inference of a gap from one average. Failed for a single probe.
