---
name: Alternating observation tables with a uniform stage bound
does: Construct mutually dependent observation spaces with one unrestricted side and one uniformly finite-stage side.
use_when: A negative type dependency reverses restriction and evaluations must survive arbitrary prefix slicing.
kind: construction
field: Type theory
status: proved
checked: CHECKED by Codex through the contravariant bonding maps, descent and prefix formula. The typed evaluation induction supplying a uniform bound was not fully checked.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Weak-and-strong-normalization-in-pure-type-systems-September-25-2026/paper.pdf §5, free observation spaces and finite bounds (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Weak-and-strong-normalization-in-pure-type-systems-September-25-2026/build/sections/observation-free-spaces.inc.tex#L1-L342)
found: 2026-12-28
---

## Statement

PROVED. Fix sets of keys $Q$, ordinary payloads $V$ and two nonempty output sets $B,O$ with defaults. A frame has a key, a tagged payload from $1\sqcup Y\sqcup V$, and a continue or exit flag. Write $S_c(Y)$ for finite lists of continue frames including the empty list and $S_e(Y)$ for those lists followed by one exit frame. Set
$$T(Y)=B^{S_c(Y)}\times O^{S_e(Y)}.$$
A function $f:Y\to Z$ gives $T(f):T(Z)\to T(Y)$ by precomposing with payload relabeling. Start at $C_0=\varnothing$, $P_r=T(C_r)$, $C_{r+1}=T(P_r)$. Begin with the empty inclusion $i_0:C_0\to C_1$ and iterate $j_r=T(i_r)$, $i_{r+1}=T(j_r)$.

With $C$ the directed union along $i_r$, $P=T(C)$ and $\rho_r:P\to P_r$ restriction, there is an injection $C\to T(P)$. Its image consists exactly of tables for which **one** $r$ suffices for all lists and both endings. For this $r$, replacing any $P$ payloads by others with identical $\rho_r$ leaves the result unchanged. Fixing any continue prefix preserves that same bound. Agreement under every $\rho_r$ separates elements of $P$.

## Why it works

CHECKED. For an injection, extend any table by defaults off the image, making restriction onto. For a surjection, lift a finite list one entry at a time, making precomposition injective. Thus $i_r$ are injective and $j_r,\rho_r$ surjective. On stage $C_{r+1}$ use $T(\rho_r)$, compatible since $\rho_r=j_r\rho_{r+1}$. Compare two representatives at a common stage for injectivity. A uniformly insensitive table descends by evaluating on any lift of a restricted list. Relabeling commutes with concatenation, so slicing commutes with this descent. Each individual list of $C$ values lies at some finite stage, giving separation on the unrestricted side.

## Limits

A different $r$ per query would not provide a representative. The source’s typed application separately proves uniformity by syntax induction. In particular, quantifying over arbitrary inputs of the bounded side could invalidate a common stage. The signed dependency analysis prevents that in the critical product test.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED · no direct use. Exact finite-stage factorization of observables has no demonstrated connection to an error estimate uniform across refinements.
- The beta-eta version of the Barendregt–Geuvers–Klop question (2026-12-28) · ARGUED · open for this method. Test whether table equality survives eta contraction including its value on the empty list.
