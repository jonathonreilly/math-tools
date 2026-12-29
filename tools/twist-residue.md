---
name: Protecting a pole with a quadratic twist
does: Turn one upper bound on a filtered prime sum into exclusion of zeros in a rectangle.
use_when: Several logarithmic derivatives may cancel and only one sign of a discrepancy can be bounded.
kind: bound
field: Analytic number theory
status: conditional
checked: Codex checked the Mellin integral, signs and boundary argument by hand. Twist density and arithmetic upper estimate not audited.
source: https://doi.org/10.5281/zenodo.25654200 (§§16.5–16.7, pp. 157–160 and Thm. 17.1, p. 161)
found: 2026-12-26
---

## Statement

PROVED as an implication. Fix \(M\ge1\), prime \(d\equiv7\bmod8\) coprime to \(M\), quadratic character \(\chi_d\), \(0<\beta<1\), height \(Y\ge0\). For all Dirichlet characters \(\xi\bmod M\) suppose \(L(s,\xi\chi_d)\) has no zeros for \(\beta<\Re s\le1,\ |\Im s|\le Y\). Write \(\Lambda(p^j)=\log p\) for \(j\ge1\), zero otherwise, and
\[
 a_n=1_{n\equiv1\bmod M}\Lambda(n)(1-\chi_d(n)),\quad
 A(s)=\sum a_n n^{-s},\quad
 C=\lim_{s\to1}\left(A(s)-\frac{s}{\varphi(M)(s-1)}\right).
\]
If eventually \(\sum_{n\le y}a_n(1/n-1/y)-\log y/\varphi(M)-C\le y^{\beta-1}\), then every untwisted \(L(s,\xi)\) is zero-free in the same rectangle.

## Why it works

CHECKED. Put \(E(v)\) equal to the left side at \(y=e^v\). Each unweighted summand integrates against \(e^{(1-s)v}\) from \(\log n\) to infinity to give \(n^{-s}/[s(s-1)]\). The subtractions cancel the principal part at 1. By character orthogonality \(A\) averages twisted minus untwisted logarithmic derivatives. Thus the residue at \(z\ne1\) is untwisted minus twisted total zero order divided by \(\varphi(M)z(1-z)\). CITED classical continuation and nonvanishing on \(\Re s\ge1\). Inside the rectangle all real residues are nonnegative and a target zero survives even if other untwisted characters vanish there.

Choose \(K\) large so \(K e^{\beta v}-e^v E(v)\ge0\) everywhere. A real abscissa of convergence above \(\beta\) would have to be a singularity. Otherwise the Taylor series just to its right, evaluated just to its left, integrates termwise by monotone convergence. Yet its only possible pole is simple with nonpositive residue, incompatible with nonnegativity on approach from the right. Hence the transform is regular throughout \(\Re s>\beta\), ruling out the target pole.

## Limits

CITED. Theorem 17.1 bounds bad twists for a fixed height and a margin above one half. The selective arithmetic bound must hold for the same twist. ARGUED. A real twisted zero can reverse the sign. This extraction alone proves no RH claim.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. A twist difference might cancel a common contribution, but a neutral excitation shared by both traces disappears too. Failed as a detector of all excitations.
- Generalized Riemann hypothesis for Dirichlet functions (2026-12-26). CITED source application. No independent reconstruction of the complete proof.
