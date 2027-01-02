---
name: A spare slice for universal unary computation
does: Encode a finite transformation monoid on a grid using unary layers and one fixed transposition, up to the sharp rank obstruction.
use_when: A coordinatewise collapse has many unwanted copies and only a few positions can be left empty.
kind: construction
field: Finite transformation semigroups
status: proved
checked: Codex checked the capacity, the two-swap placement invariant, the depth count and the need for a third symbol. The faster construction is treated separately.
source: https://arxiv.org/pdf/2612.37473v1 Theorem 3 and Proposition 4, §3, PDF pp. 6–7. Faster construction in §§4–5
found: 2026-12-29
---

## Statement

PROVED · Let \(X=\{1,\ldots,m\}\), \(m\ge3,\ d\ge2,\ n\ge1\). A layer is any map \((x_i)\mapsto(f_i(x_i))\) on \(X^d\), with arbitrary unary functions. Between successive layers apply the same permutation \(P\). There exist a fixed injection \(e:[n]\to X^d\) and a fixed \(P\) such that for every \(T:[n]\to[n]\) some word \(W\) satisfies \(We=eT\) iff
\[
 n\le(m-1)m^{d-1}+1.
\]
One transposition for \(P\) suffices. For rank \(r=|\operatorname{im}T|\) at most \(1+6(n-r)+3(n-1)\) layers suffice. With identity wiring the exact condition is \(n\le m\).

## Why it works

CHECKED · For \(n\ge2\), a rank \(n-1\) target forces a singular layer, of rank at most \((m-1)m^{d-1}\). Conversely let \(P\) swap the two constant tuples of ones and twos. Conjugate by coordinate permutations to exchange any two tuples differing everywhere. For arbitrary distinct \(x,y\), choose \(z_i\notin\{x_i,y_i\}\). Three exchanges \((xz)(yz)(xz)\) suffice.

Put the code outside \(x_1=1\) except for \(p=(1,1,\ldots,1)\). Include \(q=(2,1,\ldots,1)\) as well when \(n\ge2\). The unary replacement \(1\to2\) in the first coordinate merges only \(p\) into \(q\) on the code. Label each occupied site by its prescribed destination. Move two positions with the same label to \(p,q\) in at most two swaps within the code, then merge. Keep the new locations. After \(n-r\) merges the surviving labels are distinct. Complete their prescribed routing to a permutation of the code, costing at most \(n-1\) swaps. Merge adjacent unary layers. For \(n=1\) use identity.

CHECKED · With \(P=1\), equality of two inputs in one coordinate forces equality there for all prescribed outputs. Each coordinate is constant or injective, and at least one must be injective. A single varying coordinate realizes the converse.

## Limits

The construction can temporarily leave the code during a swap. It requires no accumulated auxiliary information in the word after each merge. The depth is a simple bound. The [faster proof](batched-involution.md) uses a larger support budget and parallel swaps.

## Tried on

- ARGUED · Yang–Mills (2026-12-29) — No use identified. A Wilson transfer kernel combines amplitudes over all intermediate configurations. The single destination per occupied point already fails for a strictly positive two-state kernel.
