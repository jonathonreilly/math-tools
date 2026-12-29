---
name: Two obstruction tests for graded extensions
does: Separates lifting the component multiplication from removing its scalar pentagon defect.
use_when: Multiplication is known up to equivalence and triple associators can still be rescaled.
kind: algebraic
field: Fusion categories and group cohomology
status: proved
checked: Codex checked the cochain degrees, change-of-choice formula and fixed-lift qualification.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/eno-graded-extensions.html §§3–7, ED 2.1–2.4, 2.29, 2.39 and 2.48
found: 2026-12-28
---

## Statement

**PROVED** in the paper. Let $G$ be finite and $\mathcal C$ a fusion category over an algebraically closed field $k$ of characteristic zero. A graded extension is a faithfully $G$-graded fusion category with the identity component identified with $\mathcal C$. Fix $c:G\to\mathrm{BrPic}(\mathcal C)$ a homomorphism to the group of invertible bimodule categories up to equivalence, with multiplication the relative Deligne product. Let $M=\mathrm{Inv}(Z(\mathcal C))$ be the group of invertible central object classes with conjugation action via $c$.

1. A monoidal lift to the groupoid of invertible bimodule categories and isomorphism classes of equivalences exists iff the pulled-back associativity obstruction vanishes in $H^3(G,M)$. The classes of lifts then form a torsor for $H^2(G,M)$.
2. For **each fixed lift** $T$ there is a pentagon class in $H^4(G,k^\times)$ with trivial action. An extension realizing $T$ exists iff this vanishes. Classes with a specified realization then form a torsor for $H^3(G,k^\times)$. A torsor permits unique translation between two choices, with no preferred origin.

## Why it works

Choose representatives and product equivalences. Compare the two products of three labels after inserting the ambient associator. The discrepancy is an automorphism class in $M$. Changing pair choices contributes a twisted coboundary. After eliminating that discrepancy choose actual isomorphisms between the triple products. The two pentagon paths differ by a scalar.

**CHECKED** taking the three-step path divided by the two-step path, rescaling the associators by $a(g,h,k)$ multiplies the defect at $(g,h,k,l)$ by
$$\frac{a(h,k,l)a(g,hk,l)a(g,h,k)}{a(gh,k,l)a(g,h,kl)}.$$
Thus two successful choices differ by a 3-cocycle, and changing the binary comparison by scalars quotients by 3-coboundaries. Normalized cochains retain the unit.

## Limits

**CITED** scalarity of automorphisms, the cocycle identities for the original defects and effectiveness of gluing were not independently checked. A different lift may change the second obstruction. Dropping the realization data changes the equivalence relation and can collapse the torsor. The first coefficient action can be nontrivial.

## Tried on

- Yang–Mills (2026-12-28) — **ARGUED, no direct gap use.** A center-symmetry defect model might use the pentagon as a consistency test. On its own even exact associativity leaves absolute weights unconstrained.
