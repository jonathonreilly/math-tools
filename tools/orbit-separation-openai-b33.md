---
name: Testing orbit relations after a measured quotient
does: Promote linear vanishing to polynomial vanishing on a group orbit using a scalar background comparison.
use_when: The common kernel of translated tests need not inherit every filtration used upstairs.
kind: rigidity
field: Period theory
status: conditional
checked: Codex checked the dimension contradiction, common group action and determinant clearing. The arithmetic inequalities are inputs.
source: "[Period orbit theorem, quotient and polynomial steps](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Monodromy-and-algebraic-relations-among-periods-December-11-2026/build/main.tex#L3252-L3333) · [Evaluation on a torsor](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Algebraic-independence-of-odd-zeta-values-December-11-2026/build/main.tex#L1125-L1163)"
found: 2026-12-26
---

## Statement

PROVED reduction. Let a linear group $G$ act on finite-dimensional complex $V$, $e$ a row, $K=\bigcap_{g\in G}\ker(eg)$, and $q=\dim V/K$. Suppose $e(v)=0$. For $v\notin K$ assume constants $a\ge0,\eta_0>0$ such that for arbitrarily large $n$ there are sizes $Y_Q\le X_Q$ and a common baseline $R$ (which may vary) satisfying
$$Y_Q\ge2Rq-3aq+2\eta_0 n,\qquad X_Q\le(2R+3a)q.$$
Then $e(gv)=0$ for every $g$. Equivalently as a test with flags, a surviving weight $\ge n$ with other weights $\ge-B$ forces mean $\ge(n-(q-1)B)/q$, incompatible with a fixed upper bound.

## Why it works

CHECKED. Subtract the baseline to get $n\le3aq/\eta_0$. The source pushes the full measurement to $Q$ before grading, using row images for the upper bound. Only the smaller comparison object replaces the background flag by one scalar weight. Its adapted frame can be chosen on the quotient without declaring $K$ a Hodge subobject.

If the test is available on sums of tensor powers, realize $P(A)$ by putting one summand $A^{\otimes j}$ per degree-$j$ monomial, a coordinate row and an input carrying its coefficient. Include degree zero. Apply the test to the **one** combined row and the diagonal $G$ action. Then $P(A)=0$ gives $P(gA)=0$. For invertible matrices clear powers of the determinant before testing inverse coordinates. On a reduced torsor exhausted by the orbit, vanishing at all geometric points detects the zero function.

## Limits

CITED here for the arithmetic size bounds, rational descent and density after extending the field. Separate translates of the monomials would lose cancellations. A bound on the original space need not survive the quotient.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, untested for auditing a reduced observable algebra. Find a vector annihilated by the probes whose propagation is visible after one more insertion. If found, the proposed kernel is too large. A charged character can become visible after multiplication by its conjugate.
- Period conjectures (2026-12-26) · ARGUED. The first test is whether the arithmetic group fills the required torsor on each finite tensor truncation.
