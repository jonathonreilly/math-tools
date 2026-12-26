---
name: Comparing two-point jets with diagonal rank
does: Turns one surjective Frobenius jet evaluation into a lower bound on the section count of a thick diagonal.
use_when: Weights on two factors collapse to the same twist on a fiber product but remain distinct off it.
kind: comparison
field: Projective geometry in positive characteristic
status: proved
checked: Reader checked the residue projection, common twist and both determinant order bounds. The spreading out, slope and birational inputs were not fully verified.
source: §6, two-slot jets and diagonal https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Numerical-Semiampleness-of-Nef-Adjoint-Divisors-October-3-2026/paper.pdf (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Numerical-Semiampleness-of-Nef-Adjoint-Divisors-October-3-2026/build/sections/frobenius.tex#L179-L311) | §6, determinant orders https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Numerical-Semiampleness-of-Nef-Adjoint-Divisors-October-3-2026/paper.pdf (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Numerical-Semiampleness-of-Nef-Adjoint-Divisors-October-3-2026/build/sections/frobenius.tex#L466-L569)
found: 2026-12-26
---

## Statement

PROVED · Let \(W\) be smooth integral projective of dimension \(n\) over an algebraically closed field of characteristic \(p>0\), \(F:W\to W'\) relative Frobenius, \(B,S\) Cartier, \(q\) a positive integer. Use \(Z=\mathbb P(\mathcal O(S_1)\oplus\mathcal O(S_2))\) on \(W^2\), with \(\pi_*\mathcal O(a)=\operatorname{Sym}^a\) of the displayed bundle. Suppose \(B_1+B_2+pq\,\mathcal O(1)\) generates jets modulo the \(p\)-th powers of all local parameters at one point off the axes.

CHECKED · Set \(s=p^n,\ R=s^2,\ E=F_*\mathcal O(B)\). At any fixed \(x'\in W'\), let \(d\) bound the orders at \(x'\) of all nonzero global sections of \((\det E)^s\otimes\mathcal O(mS')\) for integers \(0\le m\le qR\), where \(S'\) is the twist of \(S\). Then for \(\Delta_F=W\times_{W'}W\)
\[
h^0(\Delta_F,\mathcal O(B_1+B_2+pqS_1))\ \ge R-2d.
\]

## Why it works

PROVED · In a torus coordinate \(z\) the jet algebra over the two base Frobenius fibers has basis \(1,\ldots,z^{p-1}\), with \(z^p=z_0^p\). Projection to the constant coefficient retains precisely the weights \(pa\) with \(a+b=q\). Hence evaluations of \(H^0(B+paS)\otimes H^0(B+pbS)\), with source twists \((-aS',-bS')\), generically span \(E\boxtimes E\). On the diagonal all weights coincide because \(pS_1=pS_2\) as line classes on \(\Delta_F\). There the rank is at most the displayed section count.

CHECKED · Choose \(R\) generically independent columns. At rank \(r\) at \((x',x')\), constant row operations put \(R-r\) rows in the maximal ideal. The determinant thus vanishes to order at least \(R-r\). Its two external factors are among the lines tested above. Use bases adapted to order in each section space. The initial forms are independent within each bidegree, so cancellation cannot push any nonzero tensor above order \(2d\).

## Limits

PROVED · The paper obtains \(d/R\le40\epsilon+O(1/p)\) and diagonal dimension below \(R/4\), with \(80\epsilon<3/4\). This requires a fixed movable curve test and a uniform flag estimate before varying \(p\). Replacing the thick diagonal by its reduction loses the rank comparison.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no direct use. The identity of twists depends on Frobenius. Identifying two real boundary configurations does not produce the nilpotent fiber product or an upper order bound.
