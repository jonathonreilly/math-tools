---
name: Essential spectral radius from one boundary threshold
does: Read the essential radius of a Hardy composition operator from the escape probability of boundary iterates.
use_when: High vanishing order suppresses a finite list of interior modes and the fixed point is inside the disc.
kind: decay-and-gaps
field: Complex analysis and operator theory
status: proved
checked: CHECKED by hand the subharmonic cutoff, order of limits and change of base point.
source: https://arxiv.org/pdf/2612.36771v1 Lemmas 2.5–2.6 pp. 12–13 and §4 Theorem B and Corollary 4.1 p. 18
found: 2026-12-29
---

## Statement

PROVED. Let $\phi$ be an analytic self-map of the unit disc, not an automorphism, fixing $p$ in the disc. On the Hardy space $H^2$ set $Cf=f\circ\phi$. For every fixed $0<t<1$,
$$r_{\rm ess}(C)=\lim_{n\to\infty}m\left\{\xi:\left|\frac{\phi_n^*(\xi)-p}{1-\bar p\phi_n^*(\xi)}\right|\ge t\right\}^{1/(2n)},$$
where $m$ is normalized circle length, $\phi_n^*$ the radial limit of the $n$th iterate.

## Why it works

PROVED. Conjugate to $p=0$, which changes boundary measure by bounded factors. For any iterate $\psi$ put $E=\{|\psi^*|\ge t\}$ and $R=(1+t)/2$. On $|\psi|=R$ the Poisson extension of $1_E$ is at least $1/2$ by subharmonicity of $(|\psi|-t)_+$. For unit $f\in z^q H^2$, the harmonic majorant of $|f\circ\psi|^2$ there is bounded by $(1+R)/(1-R)$ via the Poisson majorant of $|f|^2$ composed with $\psi$. Subtract $2(1+R)/(1-R)$ times the extension of $1_E$ from the least majorant. Extend its positive part inside $|\psi|<R$ by zero outside. Submean at zero gives
$$\|f\circ\psi\|^2\le 2(3+t)m(E)/(1-t)+R^{2q}/(1-R^2).$$
Send $q$ to infinity to bound essential norm, then take roots.

CHECKED reverse bound. Let $T_q=C|_{z^qH^2}$. The discarded finite rank does not change essential radius. Outside that radius any spectral point is an eigenvalue by Fredholm index zero. Its first nonzero Taylor coefficient forces modulus at most $|\phi'(0)|^q$. Now $t^{2q}m(E_n)\le\|T_q^n z^q\|^2$. Send $n$ to infinity before $q$.

## Limits

CHECKED. The affine contraction $p+(z-p)/4$ for $0<t<p<1$ is compact as a composition operator yet an uncentered threshold eventually counts the whole boundary. No check of all parabolic cases.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED failed for the full trace. Throwing away finite-rank modes may discard precisely the near-vacuum excitation.
