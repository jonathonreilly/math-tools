---
name: Integral divisibility from highly ramified character tests
does: Recover divisibility of bounded power series from rational divisibility on a family of torsion fibres.
use_when: The possible denominator is regular in an auxiliary variable after reduction and the lost precision varies with the test.
kind: algebraic
field: Iwasawa theory
status: proved
checked: CHECKED by Codex using triangular changes of variables, a free remainder module and explicit counterexamples. No arithmetic character tests were replayed.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Exact-Birch-Swinnerton-Dyer-Formula-from-Low-Selmer-Corank-October-7-2026/exact-bsd-low-selmer-corank.pdf (§3, high-character division. Dyadic version in the two-primary companion §3, Lemma 3.10) https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Exact-Birch-Swinnerton-Dyer-Formula-from-Low-Selmer-Corank-October-7-2026/build/sections/03-models.tex#L538-L599
found: 2026-12-26
---

## Statement

**PROVED** Let \(\mathcal O\) be the integer ring of a finite extension of \(\mathbb Q_p\) or a complete mixed-characteristic integer DVR as in the paper, with uniformizer \(\pi\). In \(R=\mathcal O[[t,u_1,\ldots,u_m]]\) take \(B,L\) with \(\bar L=L\bmod(\pi,t)\ne0\). For every sufficiently high order \(p\)-power root of unity \(\zeta\), suppose
\[
 B(\zeta-1,\mathbf u)\in L(\zeta-1,\mathbf u)\,
 \mathcal O[\zeta][[\mathbf u]][1/p]
\]
(using the complete extended integer ring if needed). Then \(B\in LR\). The power of \(p\) cleared can depend on \(\zeta\). Test a whole product as \(L\) to retain multiplicities.

## Why it works

The paper uses multiplicative coordinates. **CHECKED** For divisibility alone, take the lexicographically first exponent \(\alpha\) of \(\bar L\). Set \(w_m=1\) and recursively \(w_j> \sum_{i>j}w_i\alpha_i\). Then \(\alpha\) is uniquely least in weighted degree. Substitute \(u_m=x,\ u_j=v_j+x^{w_j}\) for \(j<m\). This is invertible and makes \(L\) regular in \(x\). With no auxiliary variable the hypothesis already makes \(L\) a unit.

Divide by the distinguished Weierstrass polynomial. At each test the degree stays fixed and the quotient by the polynomial is free over the remaining coefficient ring, hence has no \(p\)-torsion. The remainder thus vanishes integrally there. For each coefficient in the other variables, the first index of minimum valuation dominates uniquely when \(v(\zeta-1)>0\) is sufficiently small. This rules out any nonzero remainder.

## Limits

**CHECKED** Without residual regularity use \(L=t,B=1\). Without bounded denominators on the fibres use \(L=u-t,B=1\). The latter divisor is a unit in the unrestricted fraction-field series ring after each test. Neither divides 1 integrally. Divisibility by each of two equal factors separately also misses multiplicity.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26), no direct use. Testing complex twists gives neither a discrete valuation nor a bound on a real logarithm. Already a nonzero constant of arbitrary magnitude passes every test with divisor 1.
- **ARGUED** Higher-rank Birch–Swinnerton-Dyer leading terms, open. Test determinant quotients only after proving residual regularity. This step alone cannot show the quotient is a unit.
