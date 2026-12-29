---
name: Reversing embeddings by eliminating an orbit at two sizes
does: Use a larger categoricity cardinal to process every tuple in a smaller model and force a reverse map on each tuple.
use_when: Tuple orbit names agree across sizes but the tuple count may exceed the smaller cardinal.
kind: rigidity
field: Abstract elementary classes
status: proved
checked: CHECKED by Codex by tracing the persistence invariant through the next aligned stage and both limit unions. Existence of the order profiles was not verified.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Eventual-Categoricity-for-Abstract-Elementary-Classes-September-24-2026/paper.pdf §3, alignment and reversal (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Eventual-Categoricity-for-Abstract-Elementary-Classes-September-24-2026/build/sections/03-reversal.tex#L509-L718)
found: 2026-12-28
---

## Statement

PROVED as the elimination step. Let an abstract elementary class have unique models up to isomorphism at infinite sizes $a<\mu$. Use strong embeddings, invariant under isomorphisms, with coherence and strong unions of increasing chains, also inside a common upper bound. Fix infinite $\theta$ with $\theta^+\le a$, $a^\theta\le\mu$. Assume the automorphism orbits of $\theta$-tuples in the two models have common names, all realized at both sizes. Assume the same relation $p\to r$ at both sizes, meaning some strong self-embedding maps a tuple of orbit $p$ to one of orbit $r$. Every set of at most $a$ elements of a large copy must lie in a strong size-$a$ submodel where **every** such tuple has the same name inside and outside.

Then the relation is symmetric. At either size, for any strong self-map $f$ and prescribed tuple of length at most $\theta$ there is a strong self-map $g$ with $gf$ the identity on the tuple.

## Why it works

CHECKED. Reachability is transitive by inserting automorphisms. If $p\to r$ has no reverse, inability to reach $p$ persists under all later strong inclusions between large copies. In each of $\theta^+$ rounds take an aligned small submodel containing the previous ones. Enumerate its tuples while extending the large copy. Whenever a tuple can still reach $p$, send it on to $r$ and rename the target to make the embedding an inclusion. All large unions have size $\mu$ since $\theta^+a^\theta\le\mu$. Categoricity makes their transition maps arrows again.

Each tuple of the small union occurs in a round by cofinality. In the **next** aligned small model it cannot reach $p$, and its inclusion into the final small union preserves that exclusion. This contradicts realization of $p$ in that union. Conjugate the reverse orbit arrow at both ends to hit the actual tuple, padding by repetitions as needed.

## Limits

One cannot assume the final small union is aligned. Alignment just for the original tuple also fails to cover later tuples. PROVED in the paper via repeated profiles of finite-support order presentations, with a larger ordinal of cofinality above $a$. The subsequent calculus and cardinal transfer are separate.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED · no direct use. A block map would need exact preservation of a common orbit relation through all subsequent cutoffs. Approximate agreement of finitely many correlations supplies neither that nor realization in the limit.
