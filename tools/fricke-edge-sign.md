---
name: Forcing new primes by a ramified edge polynomial
does: Use opposite real and residue signs of a homogeneous polynomial value to find a fresh inert or ramified prime.
use_when: A conjugate pair descends to a rational quotient coordinate although neither endpoint is real.
kind: construction
field: Arithmetic geometry
status: proved
checked: Codex checked the reciprocity, sign and specialization argument
source: https://hexagonmath.org/2612.08050v1 §5, The polynomial of horizontal edges, Placing the real root and Infinitude on two Fricke quotients
found: 2026-12-26
---

## Statement

**PROVED** Let \(d=2,3\), \(A=d^{6/(d-1)}\), \(h=x/y\in(-2A,2A)\) reduced, \(y>0\). For every finite set \(S\) of rational primes containing \(2,3\) and the prime factors of \(y(2Ay-x)\), one can find \(\ell,q\notin S\), primes, and an unordered horizontal degree-\(d\) isogeny of CM curves of maximal order in \(\mathbb Q(\sqrt{-\ell})\), with coordinate \(H\equiv h\) at a prime above \(q\). Here \(q=\ell\) or \(q\) is inert in that field. The coordinates are \(T=(\eta(\tau)/\eta(d\tau))^{24/(d-1)}\) with Dedekind eta, \(H=T+A^2/T\). Horizontal means the endomorphism ring is preserved.

## Why it works

**PROVED** Pick large \(\ell\equiv-1\bmod M\), with \(24\) and every prime of \(S\) dividing \(M\). The monic integral polynomial \(F\) of horizontal edge coordinates has odd degree \(n\), a unique real root which can be placed below \(h\), and \(F=(X-2A)R^2\bmod\ell\). The paper uses odd class number and pairing under inertia, excludes the other sign via a small-degree commutator, and places the root by choosing a prime element in a sector of \(\mathbb Q(\sqrt d)\).

**CHECKED** \(Z=y^nF(x/y)>0\) by the conjugate pairs. If \(\ell\nmid Z\), every prime in \(S\) is a square mod \(\ell\) by reciprocity, including 2 since \(\ell\equiv7\bmod8\). Thus \(Z\) has symbol \(-1\) from \(x-2Ay<0\). Some odd-multiplicity factor \(q\notin S\) has \((-\ell/q)=(q/\ell)=-1\). Otherwise take \(q=\ell\). The product \(\prod(x-yH_i)\) gives the collision. The lifts satisfy the same reduced quadratic \(T^2-hT+A^2=0\) with unit constant, so both endpoints specialize even for a double root.

## Limits

**CITED** CM reduction at nonsplit primes and the prime-in-sector theorem. I checked the deduction from the polynomial properties, not the full CM construction, the density argument or the finite parameter lists.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26). No use seen.
- **ARGUED** Infinitude of supersingular primes over imaginary quadratic fields. Test higher levels for a unique unpaired factor and movable real root before trying the sign argument. Open beyond the stated cases.
