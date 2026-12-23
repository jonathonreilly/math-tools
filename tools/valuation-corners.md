---
name: A common valuation from an upper envelope
does: Finds one prime at which every nonzero signed sum in a list has a unique lowest-valuation term.
use_when: Each support splits into a few chains whose internal order is independent of the chosen direction.
kind: algebraic
field: Integer matrix semigroups
status: proved
checked: Reader checked the tie count, simultaneous selection and nonunit test. The counter machine and continued-fraction constructions were not replayed.
source: Matrices and path identity https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000191-matrix-mortality-undecidable/tex/two-by-two.tex#L97-L123 | Good indices https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000191-matrix-mortality-undecidable/tex/two-by-two.tex#L128-L153 | Arbitrary products https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000191-matrix-mortality-undecidable/tex/two-by-two.tex#L168-L216
found: 2026-12-22
---

## Statement

PROVED · Abstract form of the four-prime argument. Fix distinct primes \(p_j\) indexed by distinct integer slopes \(j\in J\) and an integer \(k>0\). Write \(h_j(y)=y_1+jy_2\) on \(\mathbb Z^2\). For each of finitely many nonempty supports \(S_i\) use nonzero integer coefficients \(c_i(y)\) of absolute value less than every \(p_j\). Suppose \(S_i\) is covered by \(s_i\) chains, each strictly ordered the same way by all \(h_j\). If \(\sum_i(s_i-1)<|J|\), one \(j\) works simultaneously for all \(i\):
\[
v_{p_j}\left(\sum_{y\in S_i} c_i(y)\prod_{l\in J}p_l^{-kh_l(y)}\right)=-k\max_{y\in S_i}h_j(y).
\]
In particular none of the sums vanishes.

## Why it works

CHECKED · Only each chain's largest member can win. For one support the maximum of their at most \(s_i\) affine functions of slope parameter has at most \(s_i-1\) corners. Distinct points tied at the top give distinct slopes and hence a corner. Avoid their union. At the surviving prime the largest height has uniquely smallest valuation, so cancellation is impossible.

PROVED · The note uses \(k=8\). A separate congruence forces three phase switches in an entire candidate product. Breaking into paths then costs at most three bad indices altogether. Incompatible neighboring paths leave a fractional linear map with four unit entries. For an input of strictly positive or negative valuation its numerator and denominator have the same valuation, so it outputs a unit. Distinct valuation residues for the next affine path then prevent a return to zero.

## Limits

CHECKED · Combine repeated locations before testing coefficients. Coprimality to all chosen primes suffices in place of the size bound. Counting paths instead of changes of order loses the useful uniformity. One tie can already spoil the leading valuation.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED, no direct use. Exact nonvanishing over the rationals does not bound the size or sign of a real sum of spin amplitudes.
