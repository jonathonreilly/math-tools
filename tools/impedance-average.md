---
name: Lorentzian averaging by a real impedance solve
does: Replace a broadband scattering integral by one real boundary response with exact square deficits.
use_when: Lossless one-dimensional scattering has a passive load and a conserved two-solution Wronskian.
kind: comparison
field: Wave propagation
status: proved
checked: CHECKED by Codex by flux balance, reciprocal Riccati equations and a homogeneous profile
source: https://hexagonmath.org/2612.08300v1 §2.1, scalar law parts (a)–(b)
found: 2026-12-26
---

## Statement

PROVED. Let measurable real \(Z\) be bounded above and bounded away from zero on \([0,\infty)\), equal to \(Z_b>0\) past \(T>0\). Solve \(v'=-sf/Z,\ f'=-sZv\) on \([0,T]\). With \(f(0)=1,\ f(T)=Z_bv(T)\), put \(Y(s)=v(0)\). Separately with \(f(0)=0,\ Z_bv(T)-f(T)=Z_b\), put \(A(s)=v(0)\). For \(\eta>0\) use \(\langle h\rangle=\int_0^\infty2\eta e^{-2\eta t}h(t)\,dt\). Then
\[
 \frac{Z_b}{\langle Z\rangle}
 \le \frac2\pi\int_0^\infty\frac{\eta|A(-i\omega)|^2}{\eta^2+\omega^2}\,d\omega
 = Z_bY(\eta)\le Z_b\langle Z^{-1}\rangle .
\]
Either equality in the inequalities requires a constant profile almost everywhere.

## Why it works

The forced solution has flux derivative \((\Re\bar v f)'=-(\Re s)(Z|v|^2+|f|^2/Z)\), excluding poles on the closed right half-plane and giving positive real mobility. The Wronskian with the second solution gives \(A=Z_b v_{\rm forced}(T)\), hence \(|A|^2=Z_b\Re Y\) on the imaginary axis. CITED half-plane Herglotz representation now applies. Local continuation through the axis excludes singular boundary measure and the real bound below kills the possible linear term.

At real \(\eta\), \(\zeta=f/v>0\) for the forced solution continued by the decaying mode. Since \(\zeta'=\eta(\zeta^2-Z^2)/Z\),
\(\langle Z\rangle-\zeta(0)=\tfrac12\langle(\zeta-Z)^2/Z\rangle\).
Invert both \(Z,\zeta\) to get the other bound.

## Limits

CHECKED. Differentiating \(e^{-2\eta t}\zeta\) produces the factor \(1/2\). Zero deficit forces \(\zeta'=0\). A uniform line gives \(Y=1/Z_b\) and unit modulus. Loss or discrete surface poles require extra terms. I did not check the matrix extensions, data or sharpness examples.

## Tried on

- Yang–Mills (2026-12-26) — A positive average can hide arbitrarily small spectral weight near zero. A single such bound does not distinguish a gap. No direct use.
