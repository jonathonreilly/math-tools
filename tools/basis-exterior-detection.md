---
name: Basis-wise detection by exterior contraction
does: Detect a nonzero class at the rank boundary by at least x pivots of any chosen basis.
use_when: A deletion argument must preserve the same class while lowering exterior degree.
kind: algebraic
field: Matroid cohomology
status: proved
checked: CHECKED the basis case and target injection in the induction by hand.
source: https://hexagonmath.org/2612.08260v1 §2 Exterior contraction at the rank bound
found: 2026-12-26
---

## Statement

PROVED. Let $A$ be a finite ordered list of nonzero vectors spanning a rank-$r$ vector space $L$ over a field. Parallel labels are distinct. For nonnegative $d,x$, in degree $j$ take the sum over independent $j$-label subsets $I$ of
$$\mathrm{Sym}^d(L/\langle I\rangle)\otimes\bigwedge^x(L/\langle I\rangle),$$
with alternating quotient maps adding a label, empty set in degree zero. Denote cohomology by $H^e_{d,x}(A)$. If $e+d+x=r$, $x>0$, and $0\ne\alpha\in H^e_{d,x}(A)$, then for **every** basis $B\subset A$, at least $x$ labels $i\in B$ give $E_i\alpha\ne0$ in $H^e_{d,x-1}(A/i)$. Contract by quotienting and dropping zero images.

To form $E_i$, represent the class by a cocycle zero on faces containing $i$ and restricting to zero upon adding $i$ when possible. The complementary quotient complex is a cone of an identity by degreewise surjectivity. Keep faces extendible by $i$, reduce the polynomial modulo $i$ and strip $i$ from the left of the exterior factor (inverse to wedging lifts with $i$).

## Why it works

CHECKED. On a basis, splitting by monomial and wedge gives augmented simplices on unused labels. At the boundary a surviving term uses each label once, so all its wedge labels detect it without cancellation. Deleting a nonbasis label $j$ has kernel the shifted contraction complex. Induction gives vanishing below $e+d+x=r$. If deletion kills the class, lift it from $A/j$ and use a basis from surviving images of $B$. For every detecting $i$, inclusion after contraction by $i$ is still injective on the required cohomology because deleting $j$ from $A/i$ leaves a spanning list and the preceding degree vanishes. The operations commute up to sign on faces containing $j$. If deletion survives, naturality alone suffices.

## Limits

The bound uses the rank equality twice. For $x=0$ division needs a separate residue argument. The ambient complex is CITED from Wu and Peng. I did not audit the finite avoidance cases.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED no applicable rank-graded complex for positive transfer eigenvalues.
- Alon–Jaeger–Tarsi (2026-12-26) — PROVED detection step. For higher ranks test whether all but fewer than $x$ basis contractions can be killed by smaller-rank vanishing, retaining parallel labels.
