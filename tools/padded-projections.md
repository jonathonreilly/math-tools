---
name: Hiding many projections under random linear advice
does: Insert a diverging number of invisible test coordinates while keeping the entire padded table close to uniform.
use_when: A witness is chosen after seeing a table and side information could leak the hidden tests.
kind: comparison
field: Hardness of approximation
status: proved
checked: CHECKED by Codex using the one-block collision sum and conditioning on zero slopes. Repetition and the witness decoder were not reproved.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Unique-Games-Theorem-September-23-2026/paper.pdf §§5–6, padded matrix and clean-coordinate bound. Related single-mark argument in https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Direct-Proof-of-Optimal-Max-Cut-Hardness-September-23-2026/paper.pdf §8, planting.
found: 2026-12-26
---

## Statement

PROVED · Fix \(k\) independent binary affine parity blocks, each with free bits \(x,y\) and third bit \(x+y+b_i\) (the \(b_i\) can be fixed). Take a uniform affine table valued in a binary space \(V\) of size \(n\), with one common uniform intercept. Independently in each block, with probability \(\beta\in[0,1]\) replace the two inputs by a uniformly chosen one of the three bits with one fresh uniform slope, then pull back. Otherwise keep two independent uniform slopes. Forget the projections. Relative to the ordinary table,
\[
 \chi^2=\big(1+\beta^2(n-1)/3\big)^k-1,\qquad
 d_{\rm TV}\le\tfrac12\sqrt{\chi^2}.
\]
If only a fixed surjective linear image of the advice in a space of size \(h\) is visible, projected positions with zero visible slope are independent with probability \(\beta/h\) each. For independent equation samples and independent projection choices, conditioning on their set, the original visible intercept and all other blocks leaves independent ordinary equation–position samples there. Neither the visible padded table nor its intercept reveals those positions within the equations. The prover seeing the projected question still gets the selected variable.

## Why it works

CHECKED · Against uniform pairs the projected density is \(n\) at zero, \(n/3\) at the \(3(n-1)\) other points on the two axes and diagonal, zero elsewhere. Its second moment is \(1+(n-1)/3\). Mixing scales the centered density by \(\beta\). Multiply moments. Uniform intercept absorbs all affine offsets, and a clean slope contributes zero even to the offset. Thus \(\beta=k^{-2/3}\) works at fixed \(n,h\). Given a CITED repetition bound \(c^j\) on \(j\) clean tests, \(0<c<1\), average to get \((1-\beta(1-c)/h)^k\).

PROVED · For one hidden mark instead, plant one uniform slot by conditioning on its success among \(T\) independent events of probability \(p>0\). Forgetting the index gives likelihood ratio \(\#\text{successes}/(Tp)\), hence TV at most \(\frac12\sqrt{(1-p)/(Tp)}\). This controls even a score selected from the complete unmarked data.

## Limits

Do not condition the TV comparison on the marks or on decoder success. A chosen affine slice can become empty under pullback. Transfer an averaged joint success probability first. With growing alphabets require \(k\beta^2(n-1)\to0\) and \(k\beta/h\to\infty\) for the two guarantees via these bounds.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, open as a diagnostic only. Hide a sparse set of modified seam blocks in a doubled box. First compute the second moment of the averaged density including correlations between distinct blocks. Reject this route if the off-diagonal sum stays macroscopic or the needed score is an unbounded partition ratio without tail control. The product estimate alone applies equally to Abelian variables.
