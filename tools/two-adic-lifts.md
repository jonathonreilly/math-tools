---
name: Injective dyadic powering on an odd power-sum curve
does: Count exceptional triples after dyadic powering without paying for the size of the torsion kernel.
use_when: A second odd equation is available on a binary local unit chart.
kind: algebraic
field: Diophantine geometry
status: proved
checked: CHECKED torsion quotient and orbit descent by hand. The six-point local bound and final cubic exclusions not independently proved.
source: https://github.com/HenryWu0728/math/blob/4f1308ee79d8260c26192cdbaedc77437d59f42e/msw-power-sums/common-zeros.pdf Lemma 2.2(ii), pp. 3–4 and §6 p. 14
found: 2026-12-28
---

## Statement

PROVED. Over $\overline{\mathbb Q}_2$ with $v(2)=1$, let $m$ be an odd integer and $x,y$ units with $1+x^m+y^m=0$. For any $Q=2^k$, $k\ge0$, $(x,y)\mapsto(x^Q,y^Q)$ is injective on these solutions.

## Why it works

CHECKED. Equal images give $x^m(\zeta-1)+y^m(\eta-1)=0$ for $Q$th roots of unity. If one equals 1 both do. Otherwise the two differences have equal valuation, so the roots have the same order $2^j$ since $v(1-\zeta)=1/2^{j-1}$ by the cyclotomic product at 1. They are odd powers of each other and the ratio of differences reduces to 1 by the geometric sum. This would give $\bar x^m+\bar y^m=0$, impossible. Odd powering is bijective on the torsion kernel.

PROVED application pattern. Count ordered projective exceptions locally. If there are at most six and the Galois-stable exceptional set has free coordinate-permutation action, any nonempty such set is one orbit. All defined rational-coefficient degree-zero symmetric functions are then rational. Individual coordinates need not be rational.

## Limits

CHECKED. For even nonzero m, independent signs already defeat injectivity when Q is even. Odd residue characteristic lacks the same collapse of the ratio to one.

## Tried on

- Yang–Mills (2026-12-28). ARGUED · No use seen. The binary center supplies sign ambiguity but no corresponding unit equation.
- Common power-sum zeros (2026-12-28) · PROVED as a local step in the paper’s treatment of the Melánová–Sturmfels–Winter conjecture. More coordinates would allow cancellation of several differences.
