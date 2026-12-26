---
name: Independent ramification for finite oracle tests
does: Reduce a Frobenius existence test with infinitely many release conditions to a finite positive Boolean formula.
use_when: Each new marker is totally ramified at its own fresh prime and can later be released.
kind: logic
field: Computability in number rings
status: proved
checked: Codex by hand, the disjointness argument and finite formula
source: https://hexagonmath.org/2612.08142v1 §6 marker construction, profile lemma and threshold theorem
found: 2026-12-26
---

## Statement

PROVED, finite group step. Fix a number field $K$, finite Galois $H/K$ with prescribed automorphism $\sigma$, and cyclic prime-degree extensions $M_i/K$ indexed by a computable increasing sequence of distinct rational primes $p_i$. At a selected place over $p_i$, $M_i$ is totally ramified while $H$ and all other markers are unramified. A marker must be fixed pointwise unless its index belongs to a specified enumerable release set. Given finite Galois $E/K$ and a conjugacy class $C$, existence of an automorphism of the compositum with those restrictions, restriction $\sigma$ on $H$ and restriction in $C$ on $E$, is a finite disjunction of finite conjunctions of positive release queries.

## Why it works

CHECKED. Retain the indices whose primes divide the absolute discriminant of $EH$. For each compatible automorphism on this finite compositum with the retained markers, require release of just those retained markers on which it acts nontrivially. Each omitted marker intersects the rest trivially over $K$ by ramification and prime degree. Thus each finite extension of this prescription exists with all omitted markers fixed and defines the required action. If the query field is quadratic, independent odd-degree markers disappear and a product of quadratic signs can be flipped by releasing any one participating marker.

## Limits

An arithmetic prime test also needs every selected prime to respect permanent markers and every admissible finite request to be revisited and realized. PROVED by the paper using CITED Chebotarev and prime-pattern results. I did not verify that entire scheduling and sieve argument. The group lemma by itself guarantees no prime satisfying infinitely many conditions.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No use seen. It turns an infinite constraint into finite data via exact disjointness, which a Wilson boundary measure does not provide.
