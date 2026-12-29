---
name: Extracting a short vanishing factor from repeated colors
does: Rewrite a long product as sums with a vanishing factor involving only a linear number of entries.
use_when: Each cubic has one fixed input, and contractions between different remaining pairs are zero.
kind: algebraic
field: Representation theory and tautological relations
status: proved
checked: Codex checked the two contraction cases, the row cutoff and the count of consumed factors.
source: https://github.com/openai/math/blob/25d68c071b/preprints/A-high-arity-counterexample-to-Pixton-completeness-in-Chow-September-24-2026/paper.pdf §8 repeated-color advancement and §4 centering at a section
found: 2026-12-26
---

## Statement

**PROVED** (multilinear core). Let $W$ be symplectic of dimension $2h$ over $\mathbb Q$, $B$ supercommutative and $T:\Lambda^2 W\to B_{\rm odd}$ linear. Assume the contraction with the inverse symplectic form of one variable from each of two copies of $T$ vanishes identically in the free variables. For $k>\binom{h+1}2$, a product of $k$ entries $T(x_i,y_i)$ expands by permutations of the $2k$ input positions as a linear combination of products $L H$. Here $H$ consists of unchanged pair evaluations after the permutation, and $L$ is an alternated product involving at most $h+2$ pairs. Every $L$ vanishes. Each term uses the original input multiset before deletion of $L$.

The permutations and the factorization can be chosen before mapping the inputs to $W$. Thus if contractions vanish only after passage to a quotient, one need consume only the short factor there.

## Why it works

**CITED + CHECKED.** Pair alternation and odd coefficients factor the operation through $\bigwedge^k(\bigwedge^2 U)$ on formal input space $U$. In dimension $h+1$ this functor is zero by the bound on $k$. Schur–Weyl duality puts its projector in the two-sided permutation-algebra ideal of the $(h+2)$-alternator. In each term $\sigma\operatorname{Alt}_{h+2}\tau$, at most $h+2$ pairs meet the alternated positions. Move those entries together with the fixed super sign.

**CHECKED.** With other slots held fixed, double symplectic contraction of the alternating form in these $h+2$ variables vanishes. Any external contraction is zero by hypothesis. Two internal contractions give the square of the same odd element, hence zero. For $h\ge2$ double contraction from $\Lambda^{h+2}W^*$ to $\Lambda^{h-2}W^*$ is injective by linear symplectic Lefschetz. For $h=0,1$ the source vanishes.

**PROVED — How the hypothesis arises.** In the flag-centred Frobenius algebra use $T(u,v)=\int auv$ for fixed odd $a$. Full contraction gives $\int(au)(av)=0$ by $a^2=0$. The discarded even channel pairs multiples of a class $e$ with $\int e^2=0$. Evaluation at the section is multiplicative and kills odd vectors, excluding a unit component. This leaves precisely the external contraction above.

## Limits

The factor $L$ can be a linear combination. No chosen subproduct need vanish. Distinct tensors in the different entries can destroy the internal square cancellation. I used the classical representation-theoretic input and did not audit the descent from every weighted boundary chart.

## Tried on

- Yang–Mills (2026-12-26) — **CHECKED, failed for the direct cubic.** For the SU(2) adjoint invariant $\varepsilon_{ijk}$ take $a=e_3$. With the Euclidean invariant contraction the slice $T_{12}=1$ gives $\sum_jT_{1j}^2=1$. This already violates external vanishing, even before addressing the different parity and pairing.
