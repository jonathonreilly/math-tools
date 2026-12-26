---
name: Two consecutive readings of a filtered exponential sum
does: Recover the largest exponential rate in the presence of phase ties and bounded noise.
use_when: A finite collection of equal-modulus complex modes defeats a single scalar reading.
kind: bound
field: Analytic number theory
status: proved
checked: CHECKED by Codex by separating real parts and inverting the two-column matrix
source: https://hexagonmath.org/2612.08352v1 · §03 Theorem B, with the boundary caveat in §01 and §09
found: 2026-12-26
---

## Statement

PROVED (mode argument). Let $f_m=\sum_{z\in S}b_z z^m+O(1)$ be real with a finite set of distinct modes closed under conjugation, nonzero conjugate-compatible coefficients, $D=\max(\{1\}\cup\{|z|\})$. Fix real $B>D$. With forward shift E let $T=(B-E)/(B+1)$ and choose integers $h_m\to\infty$, $h_m=o(m)$. Set $U_m=|(T^{h_m}f)_m|^2+|(T^{h_m}f)_{m+1}|^2$. Then $(1+U_m)^{1/(2m)}\to D$. If $D>1$ the pair energy diverges, otherwise it stays bounded.

## Why it works

CHECKED. The filter has coefficient absolute sum one and multiplies each mode by $\tau(z)=(B-z)/(B+1)$. Among the modes at radius $D>1$ maximize $|\tau|$ by minimizing real part. This leaves one real point or one conjugate pair. Divide by $D^m|\tau_*|^{h_m}$. Lower radii vanish exponentially and weaker ties vanish as a strict ratio to power $h_m$. The surviving two columns $(1,z),(1,\bar z)$ have determinant $-2i\,\Im z$, giving a fixed lower norm bound for the pair. A real singleton needs no inversion.

## Limits

Use the same filter order for both readings. Constants deteriorate at coalescence. A continuum of modes, subexponential errors instead of bounded ones, or changing the stage with m require new bounds. I did not verify the full prime estimates or addendum.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Failed as a direct Wilson criterion. A continuum of energies can accumulate at zero and positive transfer modes already avoid phase cancellation.
- Dirichlet GRH (2026-12-26) · The paper uses the test at arbitrarily large fixed stages. A fixed finite horizon cannot replace the tail condition. Its §09 changes amplitudes while retaining the prime support and adds a pole.
