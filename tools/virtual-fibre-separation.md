---
name: Separability by splitting off virtual fibres
does: Deduce subgroup separability from a geometric dichotomy and separability on its quasiconvex side.
use_when: The exceptional subgroups are commensurable with kernels over the integers after passage to finite covers.
kind: local-to-global
field: Hyperbolic groups and 3-manifolds
status: proved
checked: CHECKED by Codex via a characteristic finite-index subgroup. The geometric dichotomy and cubulation are CITED.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/agol-virtual-haken.html §§4–6, AE 1.7–1.10, AE 1.26
found: 2026-12-28
---

## Statement

**PROVED** AE 1.9 reduces separability in closed hyperbolic 3-manifold groups to quasiconvexity in **all** their surface fibres. Its hypothesis ranges over every closed hyperbolic 3-manifold, every map of its group to \(\mathbb Z\) with closed surface kernel of genus at least two, and every finite generating set. Each finitely generated subgroup of infinite index in the kernel must be quasiconvex in the ambient group (geodesics between subgroup elements stay uniformly close to it).

**CHECKED** portable last step. Suppose every finitely generated \(H\le G\) either is separable or has this form for some finite-index \(U\le G\). There is an epimorphism \(U\to\mathbb Z\) with finitely generated kernel \(F\), and \(H\cap U\) is commensurable with \(F\) (their intersection has finite index in both). Then \(G\) is LERF, meaning every such \(H\) can be separated from each outside element in a finite quotient.

## Why it works

**CHECKED**. The image of \(H\cap U\) in \(\mathbb Z\) is finite, hence trivial. Set \(b=[F:H\cap U]\). Intersect all index-\(b\) subgroups of \(F\) to get \(C\). There are finitely many by the permutation actions on \(b\) letters. Thus \(C\) is characteristic of finite index in \(F\), normal in \(U\), and inside \(H\). Now \(U/C\) is finite-by-cyclic. A power of a lift of 1 acts trivially on the finite kernel. Quotienting by arbitrarily large multiples of that central power separates each point outside the finite subgroup \((H\cap U)/C\) from it. This proves closedness of \(H\cap U\) in the profinite topology of \(U\). Taking cores in \(G\) gives the induced topology, and \(H\) is a finite union of closed cosets.

## Limits

**CITED**. §6 needs a geometric input about a periodic side of a convex hull as well as fibre quasiconvexity, and §4 supplies the other separability case through cubulation and fillings. The portable argument supplies neither and gives no economical index bound.

## Tried on

- **ARGUED · Yang–Mills (2026-12-28).** No use seen. Finite quotients that distinguish individual elements provide no uniform estimate on transfer multiplicities.
