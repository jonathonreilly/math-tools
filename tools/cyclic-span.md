---
name: Pair reconstruction of a span by a cyclic operation
does: Recover a rational subspace from all two-block shadows using a prime-arity operation on the block bases.
use_when: The objects are closed under a cyclic combination but the goal concerns linear tests or moments rather than actual objects.
kind: local-to-global
field: Universal algebra and constraint satisfaction
status: proved
checked: CHECKED the orbit congruence, lattice saturation and gluing proof by hand. No audit of the entire complexity dichotomy.
source: https://arxiv.org/pdf/2612.40016 §3, Lemmas 3.1–3.4 and Theorem 3.5, pp. 15–22
found: 2026-12-26
---

## Statement

PROVED. Let $D,X$ be finite, $d\ge0$, and $R\subset D^X$ closed under coordinatewise $t:D^p\to D$, with $p$ prime, $t(a,\dots,a)=a$ and $t$ invariant under cyclic rotation of its arguments. Write $\eta(\phi)$ as the concatenation, over $S\subseteq X$, $|S|\le d$, of the one-hot vectors of $\phi|_S$ in $\mathbb Q^{D^S}$. A vector belongs to $H=\mathrm{span}_{\mathbb Q}\eta(R)$ iff it belongs on every single block and every pair of blocks to the corresponding projected span. Thus actual extendible assignments on sets of size at most $2d$ determine every linear identity on these indicators.

More generally this holds for any rational subspace closed under the blockwise multilinear extension $T$ sending tuples of basis vectors to the basis vector of their $t$-output. For the indicator span this closure follows by expanding on solutions.

## Why it works

CHECKED. For any closed subspace $U$ the diagonal $\Phi(v)=T(v,\ldots,v)$ satisfies $\Phi(v)\equiv v\bmod p$ on integer vectors. Nonconstant tuples contribute in cyclic orbits of size $p$ and the constant terms use Fermat's congruence. In a basis of the **full** lattice $U\cap\mathbb Z^N$, columns $\Phi(v_i)$ have matrix $I+pK$ with integral $K$ since $(\Phi(v_i)-v_i)/p$ lies in that lattice. Hence diagonal products span $U$.

A subspace absorbing in any input is an ideal. Sums and intersections of ideals are ideals. For a diagonal product in $J\cap(K+L)$, leave one input in $J$ and expand another into $K+L$. The spanning result gives $J\cap(K+L)=(J\cap K)+(J\cap L)$, hence its dual. Block kernels $K_i$ in $H$ are ideals. To extend a match $h$ on previous blocks to block $j$, take a single-block lift $u$. Pair compatibility gives $h-u\in K_i+K_j$ for each previous $i$. Their intersection is $(\bigcap_i K_i)+K_j$. Subtract the first summand from $h$.

## Limits

This reconstructs a span, neither a positive cone nor a joint solution. Arbitrarily clearing denominators of a rational basis can miss saturation. Prime arity supplies the orbit argument. Pairwise feasibility without closure does not suffice.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. Try to glue linear constraints on boundary spin labels. CHECKED obstruction to the obvious majority rule. At a trivalent invariant vertex the allowed doubled-spin tuples include 110, 101, 011, but their majority 111 has odd parity and no singlet. Even a successful rule would still need norm control to bound the trace.
