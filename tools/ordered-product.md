---
name: Fixing the ordered product in a crossing presentation
does: An ordered multiplication identity upgrades pairwise crossing rules to a unique algebra law on fixed coordinates.
use_when: Several handle or site algebras have known two-factor exchange maps but the ambient tensor space is fixed.
kind: rigidity
field: Factorization homology
status: proved
checked: Codex proved the ordinary algebra version and constructed a three-factor counterexample
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/factorization-homology-bbj.html §3, Theorem D (EI 9.71), paragraph after the statement, and §9
found: 2026-12-28
---

## Statement

CHECKED (ordinary linear version of the normalization in the paper). Fix unital associative algebras $A_i$ over a field and $V=A_1\otimes\cdots\otimes A_n$, with canonical insertions $e_i$ using units in the other slots. Fix linear maps $R_{ji}:A_j\otimes A_i\to A_i\otimes A_j$ for $j>i$. There is at most one associative unital product on $V$ for which the $e_i$ are unital algebra maps,
$$e_j(b)e_i(a)=\sum e_i(a')e_j(b'),\qquad R_{ji}(b\otimes a)=\sum a'\otimes b',$$
and $e_1(a_1)\cdots e_n(a_n)=a_1\otimes\cdots\otimes a_n$ for all inputs. Even fixing every two-slot product in both orders can leave the law undetermined without the last condition.

## Why it works

CHECKED. Multiply two pure tensors by concatenating the two ordered words. Swap adjacent inversions until none remain, merging equal neighbors by the factor laws. Each step lowers length or inversion count. A fixed sorting path computes the product in every candidate algebra. The ordered identity gives the value in the prescribed coordinates.

For three copies of $k[x]/(x^2)$ write the generators as $x,y,z$. On the ordinary tensor product of the three factors with commuting generators, take the linear automorphism $T$ fixing every square-free basis monomial except $xyz\mapsto xyz+1$. Transport the law by $a*b=T(T^{-1}a\,T^{-1}b)$. Every pair of slots retains its old multiplication, yet $x*y*z=xyz+1$.

## Limits

PROVED. EI 9.71 includes the ordered identity in a surface algebra built from coends. The sorting argument assumes existence. Arbitrary crossings may fail associativity on a triple. I did not check the topological assembly theorem. The two counterexample algebras are isomorphic, with different coordinate laws.

## Tried on

- Yang–Mills mass gap (2026-12-28) · ARGUED. Open as a consistency check on products of local loop tensors. Compare an independently contracted three-strip tensor to the claimed ordered insertion, including its scalar component. A mismatch kills that presentation. Agreement alone gives no suppression.
