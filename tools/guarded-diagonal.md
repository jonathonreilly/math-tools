---
name: A diagonal contradiction with restricted predicate substitution
does: Rule out a shift and induction package using only extensional predicate codes and one negative predicate.
use_when: Logical equivalence of rounded observations cannot be substituted as literal equality of data.
kind: logic
field: Pure type systems
status: proved
checked: CHECKED by Codex by reconstructing the final implication with one-way hypotheses. Lean checks guardedDiagonal in full for the displayed abstraction. The representation of these data by typed terms was not verified.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Weak-and-strong-normalization-in-pure-type-systems-September-25-2026/paper.pdf §9, diagonal contradiction and §10, exclusion (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Weak-and-strong-normalization-in-pure-type-systems-September-25-2026/build/sections/relational.tex#L1304-L1441)
found: 2026-12-28
---

## Statement

PROVED in the paper’s typed logic. CHECKED abstraction. Let $X,P$ be types of objects and predicate codes, $V(x)$ validity, $E(i)$ admissibility, $A(i,x)$ evaluation and $L(i,x)$ a relation. Given $\delta:X\to X$, $S:P\to P$, $w:X$, put
$$I(i)=\forall x,\ V(x)\to L(i,x)\to A(i,x),\qquad
 Q(x)=\forall i,\ E(i)\to L(i,x)\to A(i,\delta x).$$
The following data are inconsistent, even intuitionistically. For every admissible $i$ require

1. $E(Si)$ and $A(Si,x)\to A(i,\delta x)$ for all $x$.
2. $V(x)\to L(i,\delta x)\to L(Si,x)$ for all $x$.
3. $L(i,w)\to I(Si)$ and $I(i)\to A(i,w)$.

Finally require one $j$ with $E(j)$ and $A(j,x)\leftrightarrow\neg Q(x)$ everywhere.

## Why it works

CHECKED. Prove $I(j)$. Given $V(x),L(j,x)$ and $Q(x)$, evaluating at $j$ yields $\neg Q(\delta x)$. But to show $Q(\delta x)$ take admissible $i$ with $L(i,\delta x)$. Condition 2 lets $Q(x)$ act on $Si$, giving $A(Si,\delta x)$, hence $A(i,\delta(\delta x))$. Contradiction, proving $\neg Q(x)$ and thus $A(j,x)$. Now condition 3 gives $\neg Q(w)$. For $Q(w)$ take admissible $i$ with $L(i,w)$, obtain $I(Si)$, then $A(Si,w)$ and $A(i,\delta w)$. No validity of $\delta x$ was needed.

PROVED application. The negative code initially evaluates at a rounded input. The paper first proves congruence of $Q$ to remove the rounding and prove admissibility. A terminal proof is then excluded by descent on the smallest proof with normal erasure. An abstraction shortens its telescope. A converter-headed spine has a smaller proof argument. Erasing labels keeps annotations and every typed erased step must lift.

## Limits

Admissibility of $j$ and shift closure are genuine hypotheses. Data inhabitants of the terminal do not count as proof-mode inhabitants. The normalization theorem uses weak normalization of the whole system including open terms. It gives no claim about an isolated term or eta reduction.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED · no use apparent. A family of inequalities is not an internal language with negative self-reference.
- Beta-eta normalization for pure type systems (2026-12-28) · ARGUED · untested. The first check is whether erasing modes still lifts every newly allowed contraction at the same expected type.
