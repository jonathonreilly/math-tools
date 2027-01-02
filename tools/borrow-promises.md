---
name: Ending mutable loans by checking a promised type
does: Transfer ownership back from a changing view by checking the post-expiry subtype before erasing lifetime names.
use_when: A temporary value changes shape under a nested reborrow or several aliases expire together.
kind: logic
field: Programming language semantics
status: proved
checked: Codex traced a nested loan through the appendix rules. Authors report Lean soundness. No local replay of their development.
source: https://arxiv.org/pdf/2612.35978v1 §§3.2, 3.7–3.8 and App. A.2, A.5–A.6, A.11 pp. 41–43
found: 2026-12-26
---

## Statement

PROVED as part of the paper's calculus. Here is a sufficient rule restricted to literals, tuples, boxes, mutable loans $L_\alpha(P)$ and mutable borrows $B_\alpha(P,C)$. $P$ is the type owed at return, $C$ the current view. Begin in a well-typed environment of this fragment. Lifetimes have a live set, a frozen subset and a preorder $\gamma\le\alpha$ meaning no longer than. The empty lifetime is dead. To end a live set $A$, remove its entire downward closure $D$ and all constraints mentioning it to form the context $\Gamma'$. Require $D$ disjoint from the frozen set.

Test all original types in $\Gamma'$. Literals pass. Tuples test all entries, boxes and loans their contents. A borrow whose lifetime remains live tests its current type recursively. For a dead borrow require that the borrow can be forgotten in outer mode with no auxiliary shared lifetimes. For this fragment the following sufficient forget rules work in context $G$.

* Literals pass. Recurse on tuples in the same mode and inside boxes in inner mode.
* A loan requires inner mode or a dead lifetime, and forgettable contents in the same mode.
* For $B_\beta(P,C)$ require $C\le P$ in ordinary subtyping after removing $\beta$ and all shorter live names and incident constraints from $G$, and require $C$ forgettable in inner mode in the original $G$. For a self-contained sufficient subtype test use identity and removal of a dead loan on the left, iterated at the root.

On success substitute the empty lifetime simultaneously for $D$ everywhere in the environment. Dead loans can subsequently expose their contents by subtyping.

## Why it works

CHECKED. Consider $B_a(T,L_b(T))$ with literal $T$ and $b\le a$, plus $B_b(T,T)$. Ending $a$ removes both. In that context $L_b(T)\le T$ and the current view passes inner forgetting. Without the relation, ending only $a$ would leave $b$ live and this particular subtype step fails. Testing future repayment separately from the current view is what allows temporary reborrowing. Uniform lifetime substitution also respects promises in contravariant positions.

## Limits

This is a sufficient fragment, not a decision procedure for arbitrary programs. The paper's broader statement simulates a deterministic typed heap evaluation with fuel, allowing explicit abort and divergence. It does not license byte reinterpretation, arbitrary unsafe code or a soundness claim for the prototype Rust frontend. I did not audit the full mechanization.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No mathematical gap use seen. A useful formalization discipline is to distinguish obligations after a limiting operation from facts available before it, but this typing rule cannot justify that limit.
