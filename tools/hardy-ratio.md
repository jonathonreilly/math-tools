---
name: A determinant ratio for a common singular inner factor
does: Recovers the common inner mass at the origin from nested finite interpolation problems.
use_when: Tests for interior zeros miss a possible singular factor at the boundary.
kind: algebraic
field: Hardy spaces
status: proved
checked: CHECKED here, reversed Schur minimum and nested constraints, using classical Hardy factorization
source: https://arxiv.org/pdf/2612.41445v1 §2.8, Theorem 2.8.1, pp. 42–43
found: 2026-12-26
---

## Statement

PROVED. For square-summable Taylor series \(f,g\) on the unit disc with \(f(0)\ne0\), let \(T_N\) denote multiplication modulo \(z^N\) in the monomial basis and
\(D_N=\det(T_N(f)T_N(f)^*+T_N(g)T_N(g)^*)\), \(D_0=1\). With normalized circle measure \(dm\) and \(L=\exp\int\log(|f|^2+|g|^2)\,dm\), one has
\[
 D_N/(LD_{N-1})\nearrow|\Theta(0)|^2,
\]
where \(\Theta\) is the greatest common inner divisor including singular factors. For \(g=0\) take the inner factor of \(f\).

## Why it works

CHECKED. Factoring \(\Theta\) out multiplies \(D_N\) by \(|\Theta(0)|^{2N}\) by triangularity and leaves \(L\) unchanged. Reduce to coprime inner factors. Take the last Schur complement and reverse-conjugate coordinates. The ratio before normalization minimizes \(\|u\|_2^2+\|v\|_2^2\) with \(u(0)=f(0)\) and \(ug-vf=0\bmod z^N\). Indeed \(u,v\) truncate to \(pf,pg\) with \(p(0)=1\) by invertibility of \(f\) modulo \(z^N\). These constraints nest. Outer cyclicity for \(|Q|^2=|f|^2+|g|^2\) gives upper bound \(L\) by approximating \(Q(0)\) with \(pQ\). Weak limits of minimizers satisfy \(ug=vf\) coefficientwise. CITED inner factorization forces the inner factor of \(f\) to divide that of \(u\), so \(\int\log|u/f|\ge0\) by the value at zero. Apply geometric mean to \((|f|^2+|g|^2)|u/f|^2\) for the reverse bound.

## Limits

Each finite ratio gives a lower bound on the limit. No uniform rate or location of the singular measure follows. The normalized determinant can tend to zero even when the ratio tends to one.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no use identified. The successive degrees encode nested polynomial constraints. Spatial doubling of a periodic box lacks that nesting.
