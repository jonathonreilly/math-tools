---
name: Three square tests for norms on a Pell conic
does: Decides a rational two-square identity and reduces simultaneous identities to a finite obstruction.
use_when: A shift is parametrized by a Pell equation and more complicated rational functions might seem to help.
kind: rigidity
field: Arithmetic geometry
status: proved
checked: Codex checked the residue-field square classes, odd degree descent and Pell specialization.
source: https://github.com/jrusakie/erdos-675/blob/5894d927f5795fdaa49517155d4dd8c79fbf459b/675-conic.pdf pp. 1–2, Theorem 1 and §5 and https://github.com/jrusakie/erdos-675/blob/5894d927f5795fdaa49517155d4dd8c79fbf459b/675-sharp.pdf pp. 1–3, Theorem 1 and https://github.com/jrusakie/erdos-675/blob/5894d927f5795fdaa49517155d4dd8c79fbf459b/675.pdf pp. 1–2, Theorem 1
found: 2026-12-26
---

## Statement

**PROVED** For \(A,D>0\) rational and \(a>0\) an integral sum of two squares, \(a+AY^2\) is a sum of two squares in \(\mathbb Q(X,Y)\) subject to \(X^2-DY^2=1\) exactly when one of
\[
 Aa,\qquad Da/A-1,\qquad A/a-D
\]
is a rational square, zero allowed. Affine linear functions suffice. Odd-degree finite extensions give no further successes. The sequel proves that one choice can cover all represented positive \(a\le9\), and none can cover all seven positions \(1,2,4,5,8,9,10\).

## Why it works

**CHECKED** If \(Da=A\) the last two tests hold. Otherwise a zero with \(Y^2=-a/A\) is simple, since \(X\ne0\) and \(Y\ne0\). At this place a sum of two squares has even order unless the residue field contains \(i\), by dividing by the lesser power of a uniformizer. That field adjoins square roots of \(-a/A\) and \(1-Da/A\). The three nonempty products of their square classes are the only possible sources of \(-1\), giving the tests. Conversely use respectively \(a(1+(A/a)Y^2)\), \((A/D)(X^2+Da/A-1)\), \(a(X^2+(A/a-D)Y^2)\). In the middle case \(A/D\) is a norm as a quotient. From an extension of degree \(2h+1\), take the norm and divide by the norm of \((a+AY^2)^h\).

**PROVED** The sharp sequel writes \(A=sr^2\) with \(s\) squarefree and \(q=D/A\). Remove positions of class \(s\). The rest split at \(1/q\). A high position forces the squarefree part of the denominator of \(q\) to divide it, enabling a finite congruence sieve. Three low tests \(s(1/k-q)\) give square factors \(x,x+a',x+b'\) by differences and rescaling. A fourth test via ratios eliminates unknown \(s\). Five rational point bounds then exclude all cases.

**CHECKED** For \(A=36,D=17\), take \(X+Y\sqrt{17}=(33+8\sqrt{17})^j\) returning to \((1,0)\bmod34M\) by invertibility. Put \(c=(X-1)/17\), so \(Y^2=17c^2+2c\). The shift \(36Y^2\) preserves squares, represents 2 via \(X\pm Y\), 5 via \(6c+2,24c+1\), and 8 via \(6c-2,24c+2\) after translation. The remaining 3, 6, 7 stay excluded mod 8.

## Limits

The sharp exclusion concerns whole-function identities. It permits exceptional integral specializations. The sequel uses CITED complete descent, Mordell–Weil and reduction of torsion. I did not rebuild those theorems or the full point computation.

## Tried on

- Erdős 675(i) (2026-12-26) — PROVED a method limit at nine. Testing new \(A,D\) for a universal tenth position is unnecessary.
- Yang–Mills (2026-12-26) — ARGUED no use for the pressure bound. An algebraic norm obstruction does not bound an integral.
