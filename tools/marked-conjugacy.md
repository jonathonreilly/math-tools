---
name: Recovering elements from conjugacy classes by two probes
does: Recognize a rigid marking inside conjugacy classes of maps and use it to recover the underlying set functor.
use_when: Only simultaneous conjugacy classes are visible and one needs actual maps that compose.
kind: rigidity
field: Algebraic topology
status: proved
checked: Codex checked the two fibres, their functoriality and the central obstruction by hand.
source: https://hexagonmath.org/2612.06495v1 §§2.2–2.3 on marked groups and adjoining a generator
found: 2026-12-26
---

## Statement

PROVED. For ordinary groups write $[B,G]=\operatorname{Hom}(B,G)/G$ under target conjugation. For $j:A\to G$, the fibre over $[j]$ of $[A\times\mathbb Z,G]\to[A,G]$ is a singleton iff $C_G(jA)=1$. On objects with this property and fixed $A$, arrows $[f]$ satisfying $[fj]=[k]$ have unique representatives with $fj=k$. The fibre over $[j]$ for $A*\mathbb Z$ is then naturally the set $G$. For $A=F_2$, this free product is itself rigidly marked, so represents that set functor in the marked category.

## Why it works

CHECKED. Conjugate the restriction to $j$ first. The residual action is by its centralizer. The direct product tests that centralizer on itself by conjugation, where the identity has its own orbit. The free product allows any image of the extra generator. The target marking makes two choices of conjugator agree, so composition agrees too. In $F_2*\mathbb Z$, the two basis generators have cyclic centralizers with trivial intersection.

## Limits

A central element always survives. A trivial action of the residual group on a particular fibre does not prove the singleton test. The paper uses extra arguments to transport the representing object under an equivalence and to extend rigidity via acyclic maps. Those arguments are outside this check.

## Tried on

- Yang–Mills (2026-12-26) — CHECKED, failed as literal gauge fixing. Even two generic SU(2) holonomies centralize $-I$. Passing to the adjoint group can remove this ambiguity but supplies no bound near commuting pairs or on their probability. No gap application seen.
