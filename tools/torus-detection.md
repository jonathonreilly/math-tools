---
name: Detecting degree-two surface classes on a maximal torus
does: Reduce vanishing of a degree-two class on a representation variety to commuting tuples.
use_when: The candidate obstruction is a period class and the surface presentation can be stabilized.
kind: algebraic
field: Character varieties
status: proved
checked: CHECKED by Codex for the last pairing and the exact-sequence implication
source: https://arxiv.org/pdf/2612.40928 Propositions 1.39, 4.14, 4.23 and Theorem 4.16, §§4.4–4.5
found: 2026-12-26
---

## Statement

PROVED. Let $G$ be a connected complex semisimple group and $T$ a maximal torus. Let $g\ge1$ and if $g=2$ suppose the simply connected cover has no $\mathrm{SL}_3$ factor. In $G^{2g}$ take the connected component $X$ of the trivial tuple in $\{\prod_{i=1}^g[a_i,b_i]=1\}$. With complex cohomology, restriction $H^2(X)\to H^2(T^{2g})$ is injective. The result applies coefficientwise to formal periods.

## Why it works

PROVED. Passage to the quotient stack preserves degree two by the low-degree vanishing for $BG$. The key input in Thm. 4.16 identifies these classes by transgression of $H^4(BG)$, using Higgs bundles and codimension estimates with separate small cases.

CHECKED. On the torus a symmetric Weyl-invariant form $B$ gives $(u\otimes a,v\otimes b)\mapsto B(u,v)\int_\Sigma a\wedge b$. Pick a symplectic pair on the surface with integral one to recover every value. In the period application the connecting map $H^1(L\cap M)\to H^2(L\cup M)$ is injective when $H^1(L)=H^1(M)=0$. A zero constant term and a constant image then force the entire intersection period to vanish.

## Limits

ARGUED. The detection applies in degree two on the specified component. A general class on the full moduli space need not have this description. I did not verify nonabelian Hodge comparison, the codimension argument or the quantum bimodule used to compute the restriction.

## Tried on

- Yang–Mills (2026-12-26) ARGUED · No direct use seen. A free-energy defect is not such a cohomology class. The genus-two case with an SL₃ factor is the paper's natural missing test.
