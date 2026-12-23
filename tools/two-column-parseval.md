---
name: Two-column Parseval with varying moduli
does: Bounds an oscillatory bilinear sum by two frequency multiplicities and two collision counts.
use_when: Two factors of a level vary separately and one complete sum couples their inverse residues.
kind: bound
field: Analytic number theory
status: proved
checked: Codex checked the grouped Parseval estimate and square-divisor average
source: https://hexagonmath.org/2612.05865v1 §§4–6, Lemma 5.1 and equation (5.2), pp. 8–12
found: 2026-12-22
---

## Statement

PROVED in the Kloosterman setting · CHECKED general form. Let a finite index set \(Z\) carry maps \(f_i:Z\to\mathbb Z/q_i\) with fibers at most \(F_i\), \(i=1,2\). Let \(r_i:U_i\to\mathbb Z/q_i\) have fibers at most \(M_i\), and put \(S_i(z)=\sum_{u\in U_i}w_i(u)e^{2\pi i r_i(u)f_i(z)/q_i}\) on finite \(U_i\). Then
\[
 \left|\sum_{z\in Z}S_1(z)S_2(z)\right|
 \le\prod_{i=1}^2\left((F_i q_i M_i)^{1/2}\|w_i\|_2\right)
\]
For \(f(z)=a(hz+l z^{-1})\) on units modulo \(q\), \(a\ne0\) integral, the source bounds its fiber by \(O_\epsilon(q^\epsilon |a|\gcd(h,l,q)d_*(q))\), \(d_*(q)=\prod_{p^\nu\parallel q}p^{\lfloor\nu/2\rfloor}\).

## Why it works

CHECKED · Cauchy in the shared variable, group by \(f_i\), use full Parseval, then Cauchy within each residue bucket of \(r_i\). In the paper \(r_i\) are inverses on preassigned congruence classes. Fix these classes before separating columns. The fiber equation becomes a quadratic on units. Strip common content prime by prime, invert if the constant alone is a unit, and complete a square for a unit leading term (at two use modulus \(2^{\nu+2}\)). With both ends nonunits the primitive linear term lifts uniquely.

For squarefree \(b\), \(\sum_{n\le T}d_*(bn)\le T\sum_{d\le\sqrt{bT}}\gcd(d,b)/d\) since \(d_*(m)\le\sum_{d^2\mid m}d\). Expanding the gcd gives at most \(T\,\tau(b)(1+\log\sqrt{bT})\). This saves over worst-case fiber bounds.

## Limits

Correlated column weights must first be separated. The source holds the Fourier modulation fixed across levels. I did not check all coprimality decompositions, CITED spectral estimates or the resulting exponent range.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · No direct use seen. Nonabelian character sums lack these two scalar residue maps. Counting representation multiplicities alone loses phase cancellation.
- Elliott–Halberstam conjecture · ARGUED · Test on dispersion sums with two free factors. The regular spectral terms still constrain the exponent in this paper.
