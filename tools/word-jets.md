---
name: One matrix substitution for all acyclic word representations
does: Detect a nonzero free polynomial of bounded representation size in the first column of one explicit evaluation.
use_when: You know a state bound for ordered word coefficients but cannot afford to enumerate the words.
kind: construction
field: Noncommutative algebra
status: proved
checked: CHECKED by Codex — reconstructed independence by residues and pole orbits, checked operator order and the common denominator. No complexity audit.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/One-Rational-Matrix-Hitting-Point-for-Noncommutative-Formulas-September-24-2026/One-Rational-Matrix-Hitting-Point-for-Noncommutative-Formulas-September-24-2026.pdf §§2–5, especially the multiplicity theorem and Taylor matrices. https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Uniform-Matrix-Hitting-Points-in-Every-Positive-Characteristic-October-4-2026/uniform-matrix-hitting-points-positive-characteristic.pdf §§2–5, shift construction and descent
found: 2026-12-26
---

## Statement

**PROVED.** Fix \(n,m\ge1\), a field \(F\), and a free polynomial \(f=\sum_w f_w x_w\) on \(n\) letters with \(f_w=u B_{i_1}\cdots B_{i_\ell}v\) for \(w=i_1\cdots i_\ell\). The row, column and strictly upper triangular \(m\times m\) matrices \(B_i\) are over \(F\). The empty product is the identity. The following tuples depend only on the bounds and characteristic. In either case \(f\ne0\) implies \(f(T)e_0\ne0\), indexing coordinates from zero.

* In characteristic zero use size \(d=(n-1)\binom m2+m\). Put \((T_i)_{rq}=(-1)^{r-q-1}/(r i^{r-q})\) for \(0\le q<r<d\), zero elsewhere, with \(1\le i\le n\).
* In characteristic \(p>0\), set \(N=1+n\binom m2,\ E=1+\binom N2+n(N-1)\). Use size \(NE\). For \(0\le q<r<N\) use the block of multiplication by
\[
 (1+t)^{i(r-q-1)}/(t^r-1)
 \quad\text{on }\mathbb F_p[t]/(t^E)
\]
in ascending monomial basis, with zero blocks elsewhere. Here \(e_0\) is the unit in the first block.

## Why it works

**CHECKED.** Start at \(h_\emptyset=1\). Prefix \(i\) by taking the zero-constant primitive of \(h_w/(z+i)\) in characteristic zero. In the shift case work first over \(F(t)\), with \(\sigma z=tz\), and solve
\((\sigma-1)h_{iw}=z h_w/(1-(1+t)^i z)\) with zero constant. Each construction raises order and its truncated coefficient matrix is exactly the one above.

To see independence, minimize the maximal word length in a rational relation, then the number of top terms. Make one top coefficient one. Differentiate, or shift and subtract. By minimality the new coefficients all vanish, the top coefficients are constant in \(z\), and each group of top words with the same suffix would give a rational primitive or antidifference of a combination of the letter kernels. Derivatives have zero simple residues. For shifts the poles \((1+t)^{-i}\) are on disjoint infinite orbits by orders at \(t=0,-1\), whereas a rational difference with a pole in such an orbit has both extreme poles. Thus every top coefficient vanishes. This gives an algebraic check of the first paper's loop argument too.

Put \(H=\sum B_w h_w\), a finite matrix with constant term \(I\). Differentiation gives \(H'=\sum_i B_i H/(z+i)\). **CITED and reproved in the first paper** (Moura): with common denominator degree \(n\), nonzero at zero, and numerator degrees \(\le n-1\), any nonzero constant component \(uHv\) has order at most \((n-1)\binom m2+m-1\). Indeed derivative row \(j\) has denominator the \(j\)-th power and numerator degree \(\le j(n-1)\). For \(k\) independent components the Wronskian order is the sum of distinct echelon orders minus \(\binom k2\). The least maximal-minor order is unchanged by \(H\) and the first \(k-1\) orders total at least \(\binom{k-1}2\).

For shifts, \(\sigma H=(I+\sum_i zB_i/(1-(1+t)^iz))H\). Apply [shifted minors](shift-minors.md) with \(\nu=n\). **CHECKED.** Strictly increasing row indices in every product use each denominator at most once. The common product over \(1\le r<N\) clears all entries with resulting degree at most \(E-1\), since the jumps telescope. A nonzero cleared first column survives modulo \(t^E\), and multiplication on the unit reads it back up to an invertible factor.

## Limits

These substitutions are nilpotent on letters. They cannot handle arbitrary inverse gates. The shift must precede reduction. Formula size can give the state bound by acyclic paths, but an arbitrary compact circuit need not give such a bound.

## Tried on

- **ARGUED — SU(2) Wilson theory (2026-12-26), failed for group identities.** A free-word residual could test symbolic loop bookkeeping before imposing group relations. Already \(U^2-\operatorname{tr}(U)U+I=0\) for a fundamental link whereas a free letter is unconstrained. This cannot test Wilson smallness.
- **ARGUED — Black-box identity testing for commutative circuits (2026-12-26), open.** A lift must preserve commutative zero. The two-letter commutator kills the direct substitution.
