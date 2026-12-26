---
name: Removing a projective sign with prescribed ramification
does: Turn a sign cocycle into a scalar coboundary whose order costs at most twice a product of local unit group sizes.
use_when: Conjugate objects are isogenous but their descent maps compose only up to rational factors.
kind: algebraic
field: Galois cohomology
status: proved
checked: Codex checked normalization by degree, the order bound and the simultaneous correction of extraneous inertia. Local reciprocity and Brauer reciprocity are imported.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Hilberts-tenth-problem-over-the-rational-numbers-October-6-2026/main.pdf §4.6, controlled splitting lemma
found: 2026-12-26
---

## Statement

**PROVED** Let \(L/\mathbb Q\) be finite Galois, unramified at finite primes outside a finite set \(T\) containing 2. Let \(\epsilon\) be a normalized sign-valued 2-cocycle inflated from \(\operatorname{Gal}(L/\mathbb Q)\). Use trivial action on coefficient scalars. There exist a Dirichlet character \(\chi\) of conductor dividing \(4\prod_{p\in T,\ p>2}p\), order \(m\le 2\prod_{p\in T,\ p>2}(p-1)\), and a continuous map \(\beta:G_\mathbb Q\to\mu_{2m}\) with
\[
 \beta(g)\beta(h)=\epsilon(g,h)\beta(gh),\qquad \beta^2=\chi.
\]
The map is one on all inertia outside \(T\). On \(G_L\) it is a conjugacy-invariant character. Its kernel there gives a Galois extension of \(\mathbb Q\) of degree at most \(2m[L:\mathbb Q]\).

## Why it works

**CHECKED** If comparison maps on abelian surfaces satisfy \(\mu_g\,{}^g\mu_h=c(g,h)\mu_{gh}\) with rational \(c\), replace \(\mu_g\) by \((\deg\mu_g)^{-1/4}\mu_g\) in the scalar extension. Multiplication by \(c\) has degree \(c^4\). The defect becomes \(\operatorname{sgn} c\), regardless of the original degrees.

**CITED** Local reciprocity identifies existence of a character square root with triviality on \(-1\). Indeed the free procyclic factors admit roots, and the finite cyclic 2-part supplies this one obstruction. Outside \(T\) the cocycle factors locally through a procyclic unramified quotient with vanishing \(H^2\). At each finite place with nonzero Brauer class take a character odd on \(-1\), modulo \(p\) for odd \(p\) and modulo 4 at 2. Their product has the prescribed square-root obstruction at every finite place. Brauer reciprocity fixes the real invariant and injectivity gives equality globally.

**PROVED** Take a continuous set-theoretic root of this finite character. Correct its coboundary by a sign cochain. The inflated identity shows directly that \(\beta(gu)=\beta(g)\beta(u)=\beta(gug^{-1})\beta(g)\) for \(u\in G_L\). Any remaining bad inertia outside \(T\) is a sign character, at only finitely many primes. Multiply by the quadratic character of the square root of their product. At every such odd prime the nontrivial quadratic inertia character is unique. This fixes them all and leaves the square and coboundary unchanged.

## Limits

The correction can ramify at 2. The bound controls the cochain's values, and \(\beta\) itself need not be a character on the whole group. This uses the rational base field and trivial scalar action. I did not check the geometric production of all the comparison maps.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26), no use seen. A center sign on a lattice lacks the local reciprocity input. For descent of modular abelian varieties the first test is whether the defect is central rational after endomorphisms have been aligned.
