---
name: Shortening a period on central idempotent pieces
does: Bound a global period by finding the first nonzero partial trace on each piece and testing small coefficient modules.
use_when: A finite-order matrix over a noncommutative algebra has central idempotent power traces.
kind: algebraic
field: Hopf algebras and operator-valued traces
status: conditional
checked: CHECKED by Codex. Derived a sufficient divisibility test and a counterexample when coefficient dimensions share a prime.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/hopf-exponent-conjecture.html — §6, HE 1.10–14. The representation-dimension test here is a separate sufficient condition.
found: 2026-12-28
---

## Statement

PROVED in outline in §6 with a CITED tensor trace argument. For a finite-dimensional involutory Hopf algebra over $\mathbb C$ with triangular structure, a positive trivial convolution power of the identity implies the power indexed by the dimension is trivial. The paper changes the coproduct. It uses a distinguished element whose trivial powers correspond in both directions, without claiming the linear identification preserves all products. Composing powers with the normalized regular character supplies idempotents. The crucial local divisibility proof is omitted.

CHECKED independent sufficient test. Let $R$ be a nonzero unital complex algebra and $T\in M_d(R)$ with $T^N=1$, $d,N\ge1$. Require $p_j=d^{-1}\operatorname{Tr}_d(T^j)$ to be central idempotents of $R$ for $1\le j\le N$, taking the ordinary sum of diagonal entries. Put
$$b_j=p_j\prod_{i<j}(1-p_i).$$
For each nonzero $b_j$, require $b_jT^j=b_j I$ and a finite nonempty list of nonzero finite-dimensional unital $b_jR$-modules of dimensions with gcd $g_j$. Then $j\mid d g_j$. In particular if every $g_j$ is coprime to its $j$, then $T^d=1$.

## Why it works

CHECKED. Since $p_N=1$, the $b_j$ are pairwise orthogonal idempotents adding to one by telescoping. On $\mathbb C^d\otimes V$ for a module of dimension $m$ on piece $j$, the operator has $j$th power one and its first $j-1$ ordinary power traces are zero because $b_jp_i=0$ for $i<j$. Averaging its powers projects onto the fixed space and has trace $dm/j$, an integer. Combine the divisibilities by Bézout. If $j\mid d$ on all pieces, summing the piece identities finishes. One-dimensional evaluations suffice whenever available.

## Limits

CHECKED obstruction. Take $d=3$, $R=M_2(\mathbb C)$ and the cyclic permutation $U$ of three basis vectors. Use
$$T=U\otimes E_{12}+U^{-1}\otimes E_{21}.$$
It squares to one and has partial trace zero. So $b_2=1$ but $T^3=T\ne I$. Evaluating in dimension two only gives $2\mid6$. This is a matrix example, not a counterexample to the Hopf theorem. I did not verify transmutation, centrality or the missing tensor argument. The test requires the local operator identity separately.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED. No direct use seen. A Wilson transfer with strictly intermediate eigenvalues has no finite period. An involutive seam symmetry alone leaves whole invariant multiplicity spaces untouched.
- Kashina exponent conjecture (2026-12-28) · ARGUED. After obtaining finite order by [double-order](double-order.md), seek central first-return pieces with suitable coefficient modules. Check idempotency and the local identity first. The matrix example shows precisely where the module test can lose divisibility.
