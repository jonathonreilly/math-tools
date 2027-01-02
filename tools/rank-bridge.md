---
name: Testing real-rootedness by bridging two graded posets
does: Constructs a candidate failure of real-rootedness and reduces verification to a two-index ideal recurrence and one exact sign.
use_when: Ranking must be preserved but ordinal sums alone give overly regular descent polynomials.
kind: counterexample
field: Enumerative combinatorics
status: claimed
checked: CHECKED by the reader from the diagram by ideal counts, a linear extension check and Lean 4.37.1 for the sign given the coefficients.
source: https://hexagonmath.org/2612.06502v1 p. 1 diagram and final inequality
found: 2026-12-26
---

## Statement

ARGUED in this one-page note with a stated sign and no coefficient derivation. Take two ordinal sums of antichains with bottom-to-top sizes
\[
(1^6,2^{16}),\qquad(10^6,11,12,1^3,12,1^3,19,1^3,12,1^2)
\]
where powers denote repetitions. Number ranks from zero. For $i=5,6,7$ place every element on left rank $i$ below every element on right rank $i+1$. Add only transitive consequences. This poset has 175 elements and 22 ranks. Its order-polytope numerator $h(t)=(1-t)^{176}\sum_{k\ge0}E(k)t^k$, where $E(k)$ counts weakly order-preserving maps to $\{0,\dots,k\}$, satisfies $h'(-4600)^2<h(-4600)h''(-4600)$.

## Why it works

CHECKED. Polynomial real-rootedness would give $(h')^2-hh''=h^2\sum_r(t-r)^{-2}\ge0$ off its roots, counting multiplicity, and continuity handles the roots. To compute $E$, record each ideal by the two counts $a,b$ used. Impose $b>60,71,83\Rightarrow a\ge6,8,10$, respectively. Start with mass one on the empty ideal. At each step sum over subideals of a **fixed** ideal of size pair $(a,b)$, with multiplicity in each column as follows. For target size $u+x$ in a rank starting after $u$ elements, $1\le x\le m$, predecessor $u+y$ has multiplicity $\binom xy$ for $0\le y\le x$. For a predecessor in an earlier rank with $z$ elements of that rank use $\binom{m_{\rm earlier}}z$. Empty has multiplicity one. Multiply the two counts and zero invalid states. After $k+1$ steps read the full ideal.

CHECKED. Enumeration gives $E(0)=1$, $E(1)=23523302$, $E(2)=13542243189616$. Binomial differencing through 175 gives a palindromic polynomial of degree 153. A separate walk adding one eligible element at a time agrees at $h(1)$. Vector-path counts in the log check the bridges. Lean verifies the strict sign from the supplied coefficients by summing positive and negative powers separately, without axioms.

## Limits

Status refers to what the note supplies. The diagram transcription, recurrence, identification of the coefficient list and real-root implication are outside the Lean theorem. This search is cheap for two columns, not arbitrary width and branching.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No direct use seen. A violation at negative fugacity does not control the positive Wilson partition function.
