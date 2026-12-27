---
name: Projecting at fixed growth by a smoothing homotopy
does: Identify a summand on cohomology while retaining ambient bounds on the original unit balls.
use_when: A commuting idempotent loses regularity but the perturbation of a contractible differential gains it back.
kind: comparison
field: Homological analysis
status: proved
checked: Codex checked the chain identities and the two distinct uses of growth levels. The analytic propagator and germ estimates are cited inputs.
source: https://github.com/openai/math/blob/0364b3e06d/preprints/Artin-twists-and-the-equivariant-Birch-and-Swinnerton-Dyer-conjecture-December-25-2026/build/main.tex#L3212-L3400 (Artin twists, §8, fixed-level restriction and §§8–9 application)
found: 2026-12-27
---

## Statement

**PROVED** for paired analytic complexes. **CHECKED** abstract sufficient version. Work in a complex \(C\) of Banach spaces with continuous differential \(d=d_0+D\), and a larger complex \(C^+\) into which it injects. Let \(h\) of degree \(-1\) preserve \(C\), with \(d_0h+hd_0=1\) on both and all operations compatible. Let a chain idempotent \(b\) on \(C^+\) commute with \(h\). Suppose \(b:C\to C^+\) is bounded, \(X=-(Dh+hD)\) maps \(C\) boundedly into a stronger space \(C^-\subset C\) and \(b:C^-\to C\) is bounded. Then \(C_b=\{v\in C:bv=v\}\), with the induced norm, is a closed subcomplex. Its inclusion \(j\) has a chain left inverse up to homotopy. If \(H(C)\to H(C^+)\) is an isomorphism, \(H(C_b)\) identifies with the image of \(b\) there. For a bounded block \(F\) preserving these subspaces, the restricted operator norm is at most the ambient norm. The same holds for any size defined by testing input balls against output balls monotonically, with induced output balls.

## Why it works

**CHECKED.** \(X=1-dh-hd\) is a chain map homotopic to the identity. The expression using \(D\) makes it smoothing. Put \(u=bX:C\to C_b\). Idempotence lands in the fixed space. Since \(b\) commutes with \(X,h\), \(uj=X|_{C_b}\simeq1\), and \(ju=bX\) acts on cohomology as \(b\) in the larger realization. There is no need to apply \(b\) to arbitrary inputs at the original rate in the estimate for \(F\).

**PROVED** the paper pairs two identical copies, with \(h\) returning the second to the first. A positive delay \(a\) permits an intermediate square-root growth rate \(e^{-a/2}<t<1\). It takes fixed spaces before passing to disk germs, then uses these maps on germs. The torus in the restricted marked sequence keeps precisely the projected multiplicity of the zeta pole.

## Limits

The analytic conclusion on products needs uniform summability over all degrees. Separate contractions in each degree do not suffice. An inclusion injective before taking germs need not remain injective afterwards. **CITED** Synthetic II §66 gives level comparison, III §§77–88 the folds and exact sequence, IV §25 the two pivot presentations. The cost claim is about restriction with induced balls. There is no general norm-one bound on the projection itself.

## Tried on

- **ARGUED · Yang–Mills (2026-12-27), open.** For a map that loses regularity in the continuum, try one smoothing step before corestriction to the neutral sector. Check commutation and a cutoff-independent gain between the two norms first. Ordinary finite-volume averaging is already contractive. A neutral estimate cannot exclude a soft invariant state by restriction alone.
- **ARGUED · Equivariant Tamagawa number conjecture, open.** Apply before forming analytic determinant lines. Integrality and compatibility at primes dividing the group order still require independent arguments.
