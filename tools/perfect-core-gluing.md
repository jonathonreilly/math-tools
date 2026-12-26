---
name: Gluing extensions through a perfect image
does: Force compatible automorphism actions on generated subgroups from a common simple quotient retained by each core.
use_when: Local homomorphisms agree on a base subgroup but the relations among their domains are unknown.
kind: local-to-global
field: Finite groups
status: proved
checked: CHECKED by Codex by reconstructing the quotient action and testing loss of the core assumption.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Negative-Solution-to-the-Finite-Lattice-Representation-Problem-September-24-2026/paper.pdf — §10, common core lemma and final join (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Negative-Solution-to-the-Finite-Lattice-Representation-Problem-September-24-2026/build/sections/gluing.tex#L21-L127)
found: 2026-12-26
---

## Statement

PROVED. Let $A\le U_i\le D$ be a nonempty finite family in a finite group and $T$ nonabelian simple. Let $\beta_i:U_i\to\operatorname{Aut}(T)$ all restrict to $\alpha$ on $A$. Put $C_i=\bigcap_{u\in U_i}uAu^{-1}$. If $\alpha(C_i)\supseteq P=\operatorname{Inn}(T)$ for each $i$, then $K=\langle U_i\rangle$ has $\alpha(\operatorname{core}_K A)\supseteq P$, and a unique homomorphism to $\operatorname{Aut}(T)$ extending all $\beta_i$.

## Why it works

Intersect all normal subgroups of $A$ mapping over $P$ to obtain $Q$. For two such groups their commutator belongs to their intersection and maps over $[P,P]=P$. Finiteness allows iteration. Including $\alpha^{-1}P$ gives equality of the image with $P$. In particular $Q\le C_i$. Repeat the minimal construction inside $C_i$. The result is normal in $U_i$, since conjugation there transports the image via $\beta_i$. Hence it is normal in $A$, contains $Q$ and is contained in $Q$ by minimality inside $C_i$.

Thus $K$ normalizes $Q$ and $L=Q\cap\ker\alpha=Q\cap\ker\beta_i$. Identify $Q/L$ with $T$ by sending $qL$ to the unique $t$ with $\alpha(q)=\operatorname{Ad}_t$. Conjugation now gives the required action, since $b\operatorname{Ad}_t b^{-1}=\operatorname{Ad}_{b(t)}$. Generation gives uniqueness.

## Limits

CHECKED a failure without the image test. Let $A=1$, take the two factors of $C_2\times C_2$ and map their generators to conjugations by $(12)(34)$ and $(12)(35)$ in $A_5$. These involutions do not commute and the center is trivial. Agreement on $A$ cannot suffice. I did not check the full chain rigidity needed to force the image hypothesis in the lattice construction.

## Tried on

- Yang–Mills (2026-12-26). ARGUED no quantitative use. Even exact gluing of adjoint actions need not control central holonomy, much less the total transfer trace. The core-image assumption has no small-error version here.
