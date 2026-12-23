---
name: Odd digit phases and tensor interpolation
does: Extend a sharp binary digit approximation bound to correlation at every real frequency.
use_when: Mixed extreme frequencies preserve the top polynomial and disjoint copies preserve the degree constraint.
kind: bound
field: Boolean analysis
status: proved
checked: Codex verified the signed endpoint mixture, digit coefficient and removal of the prefactor.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000207-mod-three-correlation-bound/mod-three-correlation-bound.pdf (§§2–3, pp. 3–6, Theorems 2.3 and 3.1)
found: 2026-12-22
---

## Statement

**PROVED.** Let \(D\ge2\) be a power of two, \(P\) a polynomial over \(\mathbb F_2\) of degree below \(D\), \(x\) uniform on \(n\) bits, and \(\delta=\operatorname{dist}(\theta,D^{-1}\mathbb Z)\) for real \(\theta\). With \(e(t)=\exp(2\pi it)\),
\[
 |\mathbb E (-1)^{P(x)}e(\theta|x|)|\le\cos^n(\pi\delta).
\]
A symmetric polynomial of degree at most \(D/2\) attains at least \(2/\pi\) times this upper bound.

## Why it works

**PROVED, using CITED Wilson inclusion-matrix ranks.** Multiplication by the difference between the degree-\(D\) elementary symmetric function and \(P\) has rank equal to the error count on the cube. Its degree-jump-\(D\) blocks are inclusion matrices. Their ranks sum to the binomial mass outside alternating white stripes of width \(D\), with central white stripe \(( (n-D)/2,(n+D)/2]\). Fourier expansion of that pattern bounds the signed digit average by \(D\cos^n(\pi/(2D))\).

**CHECKED.** For odd integer weights \(c_i\), the digit of \(\sum c_ix_i\) worth \(D\) still has this top form. Reduce weights modulo \(2D\) and take the coefficient of \(z^D\) in \(\prod_i(1+x_i((1+z)^{c_i}-1))\). Every product of \(D\) distinct linear terms has coefficient one. Expand the lower-digit phase in its \(D\) sign characters. All mixed odd frequencies therefore cost at most \(D^2\cos^n\tau\), \(\tau=\pi/(2D)\).

By conjugation take \(\theta=j/D+\delta\). For \(s=\pm1/2\), write \(e(\delta s)=a e(s/(2D))+b e(-s/(2D))\), with \(a+b=\cos(\pi\delta)/\cos\tau,\ a-b=\sin(\pi\delta)/\sin\tau\). Both are nonnegative. Center each bit to get the odd numerators \(2j\pm1\), paying \((a+b)^n\). XOR of \(k\) disjoint copies still has degree below \(D\), so taking \(k\)-th roots removes \(D^2\). For the lower bound, average shifted signs of the bit worth \(D/2\) of \(s-j|x|\) over integer shifts with a fundamental Fourier weight. Its magnitude factor is \(2/(D\sin(\pi/D))\).

## Limits

This needs closure under disjoint XOR and uniform *mixed* endpoint estimates. Identical-frequency endpoints alone are insufficient. I did not reprove Wilson's formula.

## Tried on

- **Yang–Mills (2026-12-22), ARGUED.** No immediate use. Passing to independent copies does not preserve a single interacting periodic Wilson box.
- **Exact symmetric extremizers for modular correlation (2026-12-22), ARGUED, open in the note.** The loss is in realizing the nearest complex phase by a sign. Check equality in the interpolation for a single stripe period.
