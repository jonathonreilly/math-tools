---
name: Morita invariance with two independent braidings
does: Transport bulk multiplicities along a Morita equivalence for any choice of the crossings on the two sides.
use_when: An observable is a Hom space into a regular bimodule with spectator objects attached at its ends.
kind: comparison
field: Rational conformal field theory
status: proved
checked: Codex checked the balancing and transport argument by hand, without comparing full correlators
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/frs-tft-rcft-correlators.html §§3–4, EX 1.45, 1.56, 1.58, 1.60
found: 2026-12-28
---

## Statement

PROVED. Let $\mathcal C$ be a complex modular tensor category with braiding $c$. Let $A,B$ be Morita equivalent special symmetric Frobenius algebras in it. Here the Frobenius coproduct is a bimodule map, product after coproduct and counit after unit are nonzero scalar identities, and the two maps to the dual induced by the pairing agree using the pivotal structure. Write $c^+_{P,Q}=c_{P,Q}$ and $c^-_{P,Q}=c^{-1}_{Q,P}$.

For simple $U,V$ and independent signs $s,t$, make $D_A=U\otimes A\otimes V$ an $A$-bimodule. On the left move $A$ across $U$ by $c^s_{A,U}$ and multiply. On the right move $A$ across $V$ by $c^t_{V,A}$ and multiply. Then
$$\dim\operatorname{Hom}_{A-A}(D_A,A)=\dim\operatorname{Hom}_{B-B}(D_B,B).$$

## Why it works

CHECKED. Take inverse bimodules ${}_B N_A,{}_A M_B$ so $N\otimes_A M\simeq B$ and $M\otimes_B N\simeq A$. The equivalence $N\otimes_A(-)\otimes_A M$ carries $A$ to $B$. On $D_A$ first pass $N$ across $U$ and $V$ across $M$, with the same respective signs. This is balanced. Indeed, crossing $N\otimes A$ past $U$ is crossing $A$ first and then $N$ by the hexagon. Naturality for the action $N\otimes A\to N$ identifies the two representatives of the left balancing relation. The same argument with $A\otimes M$ settles the right one. The inverse crossings undo these moves. Naturality for the outside $B$ actions now gives precisely $D_B$. Full faithfulness gives an isomorphism of Hom spaces.

## Limits

The paper invokes EX 1.56 in its sketch. The calculation needs preserved relative tensor products and their associativity. The torus matrix in this source uses $(+,+)$ and its bulk fields use $(-,-)$. The assertion compares the same signs on both sides. It neither interchanges signs nor identifies arbitrary correlators. At $U=V=\mathbf1$ the dimension is that of the regular bimodule endomorphisms, which may exceed one.

## Tried on

- Yang–Mills mass gap (2026-12-28) · ARGUED. No direct gap use. In a putative exact defect reformulation, first compare the regular endomorphism dimension. If it changes there is no such Morita equivalence. Passing this test gives no decay estimate.
