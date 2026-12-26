---
name: Amplitude-one witnesses for torsion spectra
does: Tests every primitive orbit and rational family of parallel frequency curves using bounded stationary samples.
use_when: To force a universal filter zero, tests must respect an integer alphabet and an open spectral exclusion.
kind: construction
field: Harmonic analysis
status: proved
checked: CHECKED by Codex by prime-power reduction and a covariance calculation on independent lines.
source: https://hexagonmath.org/2612.08192v1, The universal annihilator ideal and appendix Common existence and the all-stationary ideal, Necessity and sufficiency of the residual zeros
found: 2026-12-26
---

## Statement

PROVED. For $m>1$ let $f$ be the cyclic coefficient word of $\prod_{p\mid m,\ p\ \mathrm{prime}}(1-t^{m/p})\bmod(t^m-1)$. It has values $0,\pm1$, mean zero, and Fourier support exactly the primitive $m$th roots. For $\gcd(a,b,m)=1$ and uniform $U\bmod m$, $X_{j,k}=f(U+aj+bk)$ has support of its spectral measure exactly
$\{(\zeta_m^{ua},\zeta_m^{ub}):\gcd(u,m)=1\}$.

For a lattice basis $(v,w)$ and independent uniform $U_l$ use $X_{nv+lw}=f(n+U_l)$. Its spectrum has positive constant density on each circle $z^v=\zeta_m^u$ for units $u\bmod m$, and no other support. Both laws are stationary.

## Why it works

CHECKED modulo the full power $p^e\parallel m$, every other summand $m/q$ vanishes but $m/p$ does not. This recovers each subset of prime divisors from its exponent, so coefficients never pile up. At a root indexed by $k$ the product vanishes precisely if some prime factor of $m$ divides $k$. Uniform shift gives the squared Fourier weights. In the line model covariance between distinct lines is zero by independence and zero mean, leaving Haar measure transversely.

## Limits

For a spectral hole the whole orbit or every primitive circle must avoid it. A complex polynomial annihilating all such samples has to vanish at each supported point by positivity. A filter giving periodic outputs must kill all continuous circles, forcing the cyclotomic factor. These witnesses alone do not prove sufficiency for arbitrary laws. I did not reproduce the arithmetic orbit enumeration.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED no direct use. Discrete center values are available, but the Wilson law is fixed and cannot be exchanged for arbitrary stationary test fields.
