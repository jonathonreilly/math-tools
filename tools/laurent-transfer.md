---
name: Recovering one missing central value through a Laurent factor
does: Compare central values at two characters by matching only the potential poles of a multiplier and one numerator coefficient.
use_when: You have a common integral identity before specialization, but only the individual quotients are regular at the desired point.
kind: algebraic
field: Iwasawa theory
status: proved
checked: Codex checked the intersection argument, both valuation losses and the number of tests. Arithmetic construction of the identity remains separate.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-pointwise-2-converse-for-elliptic-curves-with-rational-two-torsion-October-7-2026/paper.pdf §3.1, Fourier intersection and §5.5, transfer through a bounded factor
found: 2026-12-26
---

## Statement

**PROVED** Let \(G=\mathbb F_2^b,\ \Lambda=\mathbb Z_2[[t]],\ \mathcal O=\varprojlim_m(\mathbb Z/2^m)((t))\). Use \(x\) for the character \(g\mapsto(-1)^{x\cdot g}\), so \(0\) is augmentation. Suppose \(f,d\in\mathcal O[G]\), and for every character \(u_x\in\Lambda[1/2]\) with \(f_xu_x=d_x\). Assume \(f_0\in\Lambda,\ c=v_2(f_0(0))<\infty\). At precision \(M>c\) suppose all \(f_x\bmod 2^M\) have no powers below \(-L\), \(L\ge0\) an integer. If
\[
 b>(L+2)(2^M-1),
 \qquad\text{then some }x\ne0\text{ has }\quad
 v_2(u_x(0)-u_0(0))\ge M-2c.
\]
Consequently a bound \(v_2(u_x(0))\le B\) for every \(x\ne0\) forces \(u_0(0)\ne0\) if \(M>B+2c\) as well.

## Why it works

**CHECKED** Each specified Laurent coefficient of a character family is a sign evaluation with integral 2-adic coefficients. Apply [binary congruence](binary-congruence.md) to the \(L+1\) coefficients of \(f\) in degrees \(-L,\ldots,0\) and \([t^0]d\). This also permits the sharper dimension bound there. At the chosen character the entire negative tail of \(f_x\) is divisible by \(2^M\) and its constant term has valuation \(c\). Thus the minimum coefficient valuation of \(f_x\) is at most \(c\). Integrality of \(d_x\) gives \(v_{\mathcal O}(u_x)\ge-c\), also at zero. The constant convolution converges because negative-tail coefficients tend 2-adically to zero. Hence
\[
 [t^0]d_x\equiv f_0(0)u_x(0)\pmod{2^{M-c}}.
\]
Compare with the exact identity at zero and divide, losing \(c\) again.

**PROVED** A useful easier case is \(u\in\mathcal O[1/2][G]\) with \(2^Cu\in\mathcal O[G]\) and every \(u_x\in\Lambda[1/2]\). Fourier inversion puts the group coefficients in \(\Lambda[1/2]\). Intersecting with \(\mathcal O\) after multiplication by \(2^C\) puts them in \(\Lambda\) since the minimum coefficient valuation is nonnegative. No additional \(|G|\) remains in the denominator.

## Limits

Evaluation at \(t=0\) on \(\mathcal O\) is invalid. No control of the negative support of \(d\) is needed. In a growing family \(c,B,L(M)\) must permit the order of choices \(M\) then \(b\). [Simultaneous block elimination](block-poles.md) controls \(L(M)\) in one important case. The proof does not supply the arithmetic factorization.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26), no use seen. Finite congruences have no such implication for positive real traces. For Birch–Swinnerton-Dyer beyond the paper's rank-one case, first test central nonvanishing of the clearing factor independently of all new primes.
