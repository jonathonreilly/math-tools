---
name: Two-embedding Pell descent and integer digit recovery
does: Force a Pell solution to be a power of the given base and recover rational digits from its index.
use_when: A quadratic integer parameter grows at one place and confines the other, or the field is imaginary quadratic.
kind: rigidity
field: Diophantine equations
status: proved
checked: CHECKED by Codex on half-period reduction, both norm bounds and digit stripping.
source: https://hexagonmath.org/pdf/2612.08153v1 pp. 2–3 Lemma 2.2, p. 5 §2.4, pp. 9–10 §3
found: 2026-12-26
---

## Statement

PROVED. In a quadratic number field \(K\) take \(T\in\mathcal O_K\). In the real case suppose its embeddings satisfy \(|T_1|\ge5,\ 0<T_2<1,\ |T_1|(1-T_2)>16\). In the imaginary case assume \(|T|\ge5\). Every integral pair satisfying \(J^2-(T^2-1)X^2=1\) has
\[
 J+wX=\pm(T+w)^n,\qquad n\in\mathbb Z,\quad w^2=T^2-1
\]
as a coefficient identity in the quadratic algebra.

If in addition \(L\in\mathbb Z,\ |L|\ge2,\ T\equiv1\bmod L^4\), and \(X\equiv d_0+Ld_1+L^2d_2+L^3d_3\bmod L^4\) with algebraic integer digits of absolute value \(<|L|/4\) in both embeddings, then all four digits are ordinary integers.

## Why it works

Choose the square root giving \(r=|T+w|\ge1\) at the expanding place. Multiply by a power of \(T-w\) to bring the modulus into \([r^{-1/2},r^{1/2}]\). CHECKED. Subtract the inverse and use \(2|w|\ge r-r^{-1}\). The new ordinate has size at most \(1/(\sqrt r-1/\sqrt r)\). In the real case this is \(\le2/\sqrt{|T_1|}\), and the conjugate is bounded by \(1/\sqrt{1-T_2^2}\). Their product is less than one. In the imaginary case \(r+r^{-1}\ge2|T|\) forces \(r>9\), again giving norm below one. Thus the ordinate vanishes, leaving \(\pm1\).

At \(T=1\) the formal square of \(w\) is zero, so the ordinate modulo \(L^4\) is \(\pm n\), also for negative indices. Subtract the conjugate. The first digit difference is divisible by \(L\) and smaller than \(|L|\) at both places. Its divided norm forces zero. Divide out \(L\) and repeat.

## Limits

This is a descent for solutions, not a lift through an arbitrary conductor. The six-variable result uses the CITED Sun–Xie representation and separate size, sign, determinant and conductor arguments, which I did not audit. The inequalities can fail for a rational base in a real quadratic field.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No evident use. A small embedded real value has no norm gap without integrality and control of the other embeddings.
- Hilbert's tenth problem over rings of integers (2026-12-26). ARGUED. For uniform few-variable versions in higher degree, test whether the product of all conjugate bounds still falls below one.
