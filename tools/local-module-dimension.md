---
name: Detecting trivial local modules by a dimension ratio
does: Decide whether condensation leaves a nontrivial braided sector without enumerating the local objects.
use_when: An algebra of allowed boundary charges is known and the dimension of the full module category is computable.
kind: algebraic
field: Braided fusion categories
status: proved
checked: CHECKED by Codex for the factor orientation, dimension algebra and sign example. Centre factorisation was not reconstructed.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/anyon-condensation-gapped-boundaries.html §§2–5, AQ 2.26, AQ 2.31, AQ 2.34
found: 2026-12-28
---

## Statement

**PROVED** AQ 2.31 and AQ 2.34. Work over an algebraically closed field of characteristic zero. Let \(\mathcal C\) be a braided fusion category with right duals and trivial Müger centre, so objects with trivial double braiding against everything are sums of units. Let \(A\) be a unital commutative algebra object, separable (multiplication splits as a bimodule map), with \(\dim\operatorname{Hom}(1,A)=1\). Write \(B=\mathcal C_A\) for right modules with tensor product over \(A\), and \(L\) for the full subcategory with action \(m:M\otimes A\to M\) satisfying \(m c_{A,M}c_{M,A}=m\). Use global dimension \(D\) (sum of squared norms of simple objects). With centre half-braidings \(X\otimes U\to U\otimes X\), the paper obtains
\[
Z(B)^{\rm rev}\simeq\mathcal C\boxtimes L^{\rm rev},
\qquad
L\simeq_{\rm br}\mathrm{Vec}\quad\Longleftrightarrow\quad
(D(\mathcal C)/D(B))^2=D(\mathcal C).
\]
Both denominators are nonzero. Reversal means using inverse braiding in the opposite order.

## Why it works

**CITED**. Embed the ambient category into the appropriately reversed centre. Commuting with its image imposes exactly the local action condition. Factor off this full nondegenerate subcategory by Müger decomposition. **CHECKED**. The centre square and product dimension rules give \(D(L)=D(B)^2/D(\mathcal C)\), so the displayed test is \(D(L)=1\). The implication from dimension one to a trivial fusion category is an input of the source argument.

## Limits

Replacing the ratio by a chosen categorical dimension of \(A\) requires extra compatibility. AQ 2.34 uses a premodular twist trivial on \(A\). **CHECKED**. In the paper's toric-code example with \(\dim e=-1\), the sum \(1\oplus e\) has dimension zero, whereas the ratio cannot vanish. The classification in §6 separately uses Frobenius–Perron dimensions.

## Tried on

- **ARGUED · Yang–Mills (2026-12-28).** No direct use. Even a trivial residual braided category gives no bound on neutral local excitation energies. The integer spectrum in §7 uses a different input, a commuting family of idempotents fixing a common state.
