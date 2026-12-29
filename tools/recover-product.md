---
name: Recovering multiplication from a two-sided pairing
does: Turn independent changes of the two inputs of a faithful product pairing into one unital isomorphism.
use_when: The inputs are two copies of an algebra and their products are observed through a separate injective encoding.
kind: rigidity
field: Enhanced knot contact homology
status: proved
checked: CHECKED by Codex in Lean 4.33.1 for the generalized multiplicative lemma in work/Recover.lean, ring and group steps by hand
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/conormal-complete-knot-invariant.html §§6–7, DC 2.2 and DC 3.9, with https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/library/Canon/Lemmas/FurtherProofs/KnotContact/Cord/Triple.lean#L103-L213
found: 2026-12-28
---

## Statement

PROVED in the linked supporting file for group rings with domain target. CHECKED strengthening. Let \(R,S\) be associative monoids with units. Suppose \(g,h:R\to S\) are surjective, and \(F:R\to S\) is injective, with
\[
 F(xy)=g(x)h(y).
\]
Then \(u=g(1)\) is invertible and \(x\mapsto g(x)u^{-1}\) is a monoid isomorphism. For unital rings and additive \(g\) this is a ring isomorphism. If a marked element \(a\) acts by \(g(ax)=a'g(x)\), it maps to \(a'\). No ambient cancellation law is needed.

For a pairing \(c(xy)\), an injective encoding \(c\), an injective target encoding \(c'\), and a bijective output change \(f\) satisfying \(f(c(xy))=c'(g(x)h(y))\), take \(F=(c')^{-1}fc\) on the image. The equation with \(y=1\) puts every required value in the image.

## Why it works

CHECKED. Put \(v=h(1)\). Then \(F(x)=g(x)v=u h(x)\). Since \(h,g\) are onto and \(F\) is injective, multiplication by \(u\) on the left and by \(v\) on the right are injective. Choose \(x,y\) with \(g(x)=h(y)=1\). Now \(w=h(xy)\) satisfies \(uw=1\), so \(u(wu)=u\) forces \(wu=1\). Substitute \(h(y)=wg(y)v\) in the product equation and cancel \(v\). This gives \(g(xy)=g(x)wg(y)\). Injectivity of \(g\) follows from that of \(F\). See [Lean proof](../work/Recover.lean) and [axiom report](../work/Recover.log).

For integral group rings assume additionally that every target unit is a signed group element. Basis elements must go to signed basis elements. Injectivity prevents two source basis elements landing at the same group element even with opposite signs. Surjectivity excludes a missed coefficient. Forgetting signs gives the group isomorphism, including any marked group elements fixed up to sign.

## Limits

The paper gets the unit condition via unique products. The kernel proof covers only recovery of the monoid operation. The analytic disc counts, geometric recovery and the trivial-unit theorem were not replayed. A trace of a product is generally noninjective, so this argument cannot just be applied to traces.

## Tried on

- Yang–Mills (2026-12-28), ARGUED, untested as an exact blocking diagnostic. If two sets of open boundary insertions recover all products, test whether both single-input maps are onto and the output is faithful. If so the blocking is only a change of algebra coordinates. A lost channel defeats the test. No inequality follows for approximately faithful data.
- Integral group-ring isomorphism problem (2026-12-28), CHECKED conditional reduction. A product comparison of this form suffices for a ring isomorphism. Recovery of the basis group by the stated argument still requires the target unit condition.
