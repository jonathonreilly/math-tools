---
name: Freeing product slots by injective polarization
does: Recover a symmetric multilinear form from diagonal values on split forms by two sequences of injective derivatives.
use_when: An identity holds on products with shared factors and must extend to independent slots.
kind: algebraic
field: Plethysm and invariant theory
status: proved
checked: Codex checked the induction by hand and proved the stronger abstract shift and budget lemmas in Lean 4.37.1.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Quadratic-Stabilization-of-the-Canonical-Foulkes-Howe-Map-September-25-2026/paper.pdf §§2–4, especially §4 steps 1–4
found: 2026-12-28
---

## Statement

**PROVED.** Let \(V\) be a finite dimensional complex vector space, \(a\ge2\), \(b\ge a(a-1)\) integers. Put \(W=\operatorname{Sym}^bV\). A symmetric \(a\)-linear form \(T\) on \(W\) vanishes identically if \(T(P,\ldots,P)=0\) for every \(P=\prod_{j=1}^b u_j\), \(u_j\in V\). Equivalently the map \(\operatorname{Sym}^b(\operatorname{Sym}^a V)\to\operatorname{Sym}^a W\) obtained by averaging inside each of the \(b\) factors and multiplying down the \(a\) columns is onto. Indeed pure powers span by polarization, and multiplying \(u_j^{\otimes a}\) gives \(P^{\otimes a}\).

**CHECKED — refinement here.** The same conclusion follows for \(b\ge(a-1)^2\). This is a hand deduction from the paper's construction with an improved cancellation argument. No priority claim.

## Why it works

Write \(r=a-1,\ m=b-r\). For \(a=1\) use spanning, and at \(a=2,b=1\) use ordinary polarization. Otherwise \(m\ge1\).

1. For a product \(Q=\prod_{j=1}^m y_j\), split the binary factor of \((x^r+ct^r)Q\) over \(\mathbb C\). The coefficient of \(c\) after diagonal evaluation gives \(T(x^rQ,\ldots,x^rQ,t^rQ)=0\).
2. Start instead with \(t^b\) in the last slot. Apply \(D_{y_j,t}=y_j\cdot\partial_t\) for \(j=1,\ldots,m\). The result is the known zero times \(b!/r!\). At each step the source degree \(b-j+1\) exceeds the fresh destination degree \(r\). Thus each derivative is injective, and the evaluation with \(t^b\) was zero.
3. With \(x,t\) fixed apply induction to the other \(r\) slots on \(\operatorname{Sym}^m V\), since \(m\ge(r-1)^2\). Now the \(Q_i\) vary independently.
4. Apply \(D_{x,v_i}^r\) for each \(i=1,\dots,r\) to \(T(v_1^b,\ldots,v_r^b,t^b)\). This inserts \(x^r\) in each of the first \(r\) slots and multiplies by \((b!/m!)^r\), giving zero. The paper cancels one derivative at a time via the Fischer norm identity \(\|Df\|^2-\|D^*f\|^2=(p-q)\|f\|^2\) at source and target degrees \(p,q\). Its budget \(b\ge r(r+1)\) suffices.

**CHECKED — cancel each block at once.** Before block \(i\), \(p=b,\ q=(i-1)r\), so \(p-q\ge r\) already when \(b\ge r^2\). Write \(D=Y\cdot\partial_U,\ E=U\cdot\partial_Y\). On weight \(w=p-q\), the product rule gives \([E,D]=w\) and each \(D\) lowers weight by two. Hence
\[
 ED^k f=D^kEf+k(w-k+1)D^{k-1}f .
\]
If \(D^k f=0\) with \(w\ge k\), the formula at \(k+1\) gives \(D^{k+1}Ef=0\). Induct on the bound \(q\) in \(E^{q+1}f=0\) to conclude \(Ef=0\) (weight rises by two). When \(Ef=0\), descend from \(k\) to zero using the positive coefficient in the display. This proves injectivity and finishes step 4 by spanning. See [Shift.lean](../work/Shift.lean), Pair.inject and slotBudget, [kernel output](../work/shift03.log). Lean covers the abstract commutator argument and budget. The polynomial realization, binary splitting and multilinear induction are hand checks.

## Limits

**CHECKED.** In dimension at least two, \(U_1Y_2-U_2Y_1\) is killed at equal degrees. The block bound is also sharp for unrestricted separate homogeneous variables in step 4. For \(\dim V=r\), replacing \(v_i\) by \(v_i+s_i x\) in \(\det(v_1,\ldots,v_r)^b\) produces total \(s\)-degree at most \(b\) by alternation. The desired coefficient has degree \(r^2\). This example need not satisfy all the symmetries of \(T\). No optimality for the map follows. Factorials and splitting require care outside characteristic zero.

## Tried on

- **Foulkes conjecture (2026-12-28), worked by hand.** Complete reducibility splits the map in the new range. At \(a=6\) this starts at 25 instead of 30. Smaller off-diagonal degrees still need another argument.
- **Yang–Mills (2026-12-28), failed as a norm estimate.** One could polarize repeated boundary tensors to recover mixed ones. Test the weight-zero determinant above first. Even on positive weights the calculation controls a polynomial norm and says nothing about Wilson transfer eigenvalues or their total multiplicity.
