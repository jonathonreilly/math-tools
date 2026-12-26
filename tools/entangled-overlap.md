---
name: Lifting coefficient bounds through entangled test vectors
does: Combine a squared operator-norm sum on one factor and a coefficient bound on the other with no auxiliary dimension loss.
use_when: An overlap factors across two boards while the vectors being tested can be entangled.
kind: bound
field: Operator theory and representation theory
status: proved
checked: Checked by a Schmidt expansion and trace-norm duality, including the obstruction to using two weak bounds (Codex, by hand)
source: OpenAI 238 [§6, arbitrary carrier vectors lemma](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Row-column-symmetry-and-contraction-of-coordinate-sweeps-September-26-2026/paper.pdf)
found: 2026-12-22
---

## Statement

PROVED. Let $A_i:E'\to E,\ B_j:F'\to F$ be finite families between finite-dimensional complex Hilbert spaces. Assume for all $x\in F,\ y\in F'$

$$
 \sum_j|\langle x,B_jy\rangle|^2\le C\|x\|^2\|y\|^2 .
$$

For unit $w\in E\otimes F,\ w'\in E'\otimes F'$,

$$
 \sum_{i,j}|\langle w,(A_i\otimes B_j)w'\rangle|^2
 \le C\sum_i\|A_i\|_{\rm op}^2 .
$$

In the paper the two factors are occupied positions and deleted positions. The weaker hypothesis on the second one allows a subgroup Plancherel estimate instead of summing operator norms there.

## Why it works

CHECKED. Reshape the two vectors as matrices of Hilbert–Schmidt norm one. Contracting them with a fixed $A_i$ gives a matrix of trace norm at most $\|A_i\|$ by Schatten Hölder, with a transpose or conjugation depending on the reshaping. Its singular vector expansion has coefficients summing to at most this norm. Use the triangle inequality in the vector of $j$-coefficients, then square and sum over $i$.

## Limits

CHECKED. Two coefficient-only hypotheses with product constant need not suffice. Take the same three real skew matrices $E_{ab}-E_{ba}$, $1\le a<b\le3$, on each side. Each weak constant is one by the squared exterior product identity. For $w=w'=3^{-1/2}\sum e_a\otimes e_a$ the three matched coefficients are $2/3$ and the others vanish, giving $4/3$. I did not check the surrounding layout counts.

## Tried on

- Yang–Mills (2026-12-22). ARGUED, open. Try splitting representation intertwiners into a small exceptional region and its complement without assuming the boundary vectors factor. Count $\sum_i\|A_i\|^2$ first. If it grows with area faster than the other side's saving, the lift cannot help.
