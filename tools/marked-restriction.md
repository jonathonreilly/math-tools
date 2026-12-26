---
name: Positive restriction at distinctly marked sites
does: Pay the exact subgroup index when a return trace forces named sites to stay fixed.
use_when: A product of transverse permutations must restore distinguishable labels and the factors are positive in the group algebra.
kind: algebraic
field: Representation theory
status: proved
checked: Derived the index by compression and audited the two histogram charges (Codex, by hand)
source: OpenAI 238 [§3, positive restriction lemma and §4, hole assignments](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Signed-tensor-densities-and-diagram-budgets-for-coordinate-sweeps-September-26-2026/paper.pdf)
found: 2026-12-22
---

## Statement

PROVED. For a finite group $G$, subgroup $H$, and $x=\sum_g x_g g$ positive as a convolution operator, write $E_Hx=\sum_{h\in H}x_h h$. For an irreducible $\rho$ of $H$, with $\Lambda_\rho$ the ambient irreducibles containing $\rho$ on restriction and $d_\mu=\dim\mu$,

$$
 E_Hx\succeq0,\qquad
 0\le\operatorname{Tr}_\rho E_Hx
 \le\frac{\sum_{\mu\in\Lambda_\rho}d_\mu\operatorname{Tr}_\mu x}
 {[G:H]d_\rho}.
$$

For $h$ named sites on an $s$-point line the pointwise stabilizer has index $(s)_h$. A row move followed by a column move returning every distinct mark forces both to fix those sites.

PROVED counting step. In an $s\times m$ board $n=sm$, sum over placements $z$ of $l\le n$ distinct names without collision, with column counts $h_j$ and row counts $b_i$. Then

$$
 n^{-l}\sum_z e^{-\sum_j h_j\log(s/h_j)-\sum_i b_i\log(m/b_i)}
 \le(l/n)^{2l}\binom{l+m-1}{m-1}\binom{l+s-1}{s-1}.
$$

Empty terms cost zero in logarithms, and at $l=0$ both sides are one.

## Why it works

CHECKED. Restriction is a principal block in the regular action. First remove ambient types outside $\Lambda_\rho$ by a central projection, preserving positivity. The induced representation from $\rho$ is unchanged by that removal, so its identity-coset diagonal block still gives $\rho(E_Hx)$. Positivity bounds its weighted trace by the whole subgroup regular trace, namely $|H|$ times the filtered identity coefficient. This pays one index with no branching multiplicity.

Allow repetitions to upper bound the counting sum. Uniform names now choose rows and columns independently. For columns the exponent is $l\log(l/n)+l\,{\rm KL}(h/l\|U_m)$. Each histogram probability is at most the exponential of minus this KL term by the multinomial formula. Count histograms and repeat for rows.

## Limits

CHECKED. Indistinguishable marks may permute among themselves, losing the pointwise index. Coefficient positivity alone does not imply operator positivity. I did not verify the paper's uniform choice of recursion parameters.

## Tried on

- Yang–Mills (2026-12-22). ARGUED, no direct transfer. For labeled insertions on two transverse cuts first test whether the same insertion can return along a detour. An allowed nontrivial exchange of identical flux lines destroys the pointwise constraint. A continuous stabilizer of measure zero also needs a different normalization.
