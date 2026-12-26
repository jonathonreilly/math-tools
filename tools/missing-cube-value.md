---
name: Recovering a missing dyadic value on a sign cube
does: Transfer a valuation ceiling from a punctured binary cube to its origin using only finitely many denominator coefficients.
use_when: A growing character family has a bounded clearing factor but no usable bounds for the numerator's Laurent poles.
kind: algebraic
field: Arithmetic geometry
status: proved
checked: CHECKED by Codex by rederiving the Boolean digit degree and the two precision losses. Selmer complexes and arithmetic realizations were not verified.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Goldfelds-analytic-density-conjecture-and-the-2-converse-for-elliptic-curves-October-7-2026/paper.pdf (§11, binary transfer, Laurent coefficients and bounded clearing) https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Goldfelds-analytic-density-conjecture-and-the-2-converse-for-elliptic-curves-October-7-2026/build/sections/02-binary-algebra.tex#L1-L263
found: 2026-12-26
---

## Statement

**PROVED** Write \(\Lambda=\mathbb Z_2[[t]]\) and \(O=\varprojlim_M(\mathbb Z/2^M)((t))\), the completed localization at 2. Let \(G=\mathbb F_2^b\). For \(f,d\in O[G]\) write \(f_x,d_x\) for evaluation by \(g\mapsto(-1)^{g\cdot x}\). Suppose \(u_x\in\Lambda[1/2]\), \(d_x=f_xu_x\) for all \(x\), \(f_0\in\Lambda\), and \(c=v_2(f_0(0))<\infty\). Fix \(M>c\) integral. Suppose every \(f_x\bmod 2^M\) has no terms below degree \(-L\), \(L\ge0\) integral. If
\[
 b>(L+2)(2^{M-1}-1),
\]
some \(x\ne0\) satisfies \(v_2(u_x(0)-u_0(0))\ge M-2c\). In particular a ceiling \(B\) for valuations at all nonzero vertices transfers if \(M>B+2c\).

## Why it works

Any specified coefficient of a sign evaluation is \(A(x)=\sum_S c_S x_S\) with \(2^{|S|}\mid c_S\), by expanding the signs. Digit \(j\) is the coefficient of \(Z^{2^j}\) in \((1+Z)^{A(x)}\) modulo two. A nonconstant term for \(S\) costs at least \(2^{|S|}\) powers of \(Z\). Since \(|S|\le2^{|S|-1}\), digit \(j\ge1\) has Boolean degree at most \(2^{j-1}\). Digit zero is constant. Match the \(L+1\) denominator coefficients through degree zero and only the numerator constant. The indicator of the joint match has degree less than \(b\), hence sums to zero modulo two. The origin matches, so another point does.

**CHECKED** At this point the minimum coefficient valuation of \(f_x\) is at most \(c\). Multiplicativity follows by reducing the scaled series in the field \(\mathbb F_2((t))\). Thus \(u_x,u_0\) have coefficients of valuation at least \(-c\). Negative denominator degrees in the constant-term convolution cost at most \(c\) bits, and division by \(f_0(0)\) costs \(c\) more.

## Limits

The no-negative-powers condition on \(u_x\) is essential to this proof. A useful source of uniform \(L\) is a block diagonal matrix over \(\Lambda\) whose determinant on each block has residual order at most \(h\). An integral perturbation divisible by two gives inverse poles at most \(Mh\) modulo \(2^M\). Use the adjugate divided by the leading \(t^{h_j}\) times a unit as approximate inverse and a geometric correction of length \(M\). This is independent of block count. A product of all block determinants has no comparable automatic bound.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26), failed for real center-twist interpolation. The Walsh expansion \(2^{-b}\sum_g(-1)^{g\cdot x}\) is the isolated delta at zero. The real setting permits the very denominators the proof excludes.
- **ARGUED** Higher-rank Birch–Swinnerton-Dyer, open. Check whether the remaining complex after eliminating varying local blocks has bounded rank and fixed torsion cost.
