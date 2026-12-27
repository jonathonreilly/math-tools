---
name: Recovering joint multiplicities from unit logarithms
does: Recover the weight of every paired embedding and eigenvalue from fieldwise totals and volume preservation.
use_when: Marginal characteristic polynomials lose which eigenvalue belongs to which embedding.
kind: rigidity
field: Algebraic number theory
status: proved
checked: Codex checked the span argument, real-dimension factor and the obstruction without conjugation. The faithful crystalline test and volume preservation are unchecked.
source: https://github.com/openai/math/blob/0364b3e06d/preprints/Artin-twists-and-the-equivariant-Birch-and-Swinnerton-Dyer-conjecture-December-25-2026/build/main.tex#L3560-L3662 (Artin twists, §9.1, joint multiplicities, using Synthetic IV §10)
found: 2026-12-27
---

## Statement

**PROVED.** Let \(J=\prod L\) be a finite étale rational algebra. Index real weights \(r_\iota\) by all complex embeddings of each field factor. For every \(L\) assume
\[
 r_{\bar\iota}=r_\iota,\quad
 \sum_{\iota:L\hookrightarrow\mathbb C} r_\iota=2m_L[L:\mathbb Q],\quad
 \sum_\iota r_\iota\log|\iota(u)|=0\quad(u\in\mathcal O_L^\times).
\]
Then \(r_\iota=2m_L\) throughout that factor. For a coefficient field \(E\) and a commuting semisimple operator \(F\) with \(J=E[F]\), an embedding specifies both \(\iota|_E\) and \(\iota(F)\). Thus the formula identifies the **joint** multiplicities provided the factor totals are available.

## Why it works

**CITED** Dirichlet's unit theorem makes the logarithm vectors span the conjugation-invariant coordinate-sum-zero hyperplane, counting each complex embedding separately. **CHECKED** subtract the average from the weight vector. The remainder belongs to that hyperplane and is orthogonal to it, hence zero. The factor two is for real length after complexification.

**PROVED** choose an invertible element of \(J\) separating all embeddings by avoiding finitely many proper rational subspaces. Its characteristic polynomial distinguishes factor totals. The paper uses inverse Frobenius together with \(E\), obtains totals on a crystalline realization, and only after applying conjugation symmetry fixes a chosen embedding of \(E\). The scalar local differential becomes \(1-\iota(F)p^{-z}\).

## Limits

Fixing a nonreal coefficient embedding first can discard its conjugate. Adding opposite weights at conjugate embeddings is then invisible to every log modulus. No phase is recovered. **CITED** IV §§9–10 provide the local comparison and rank test, Synthetic II the volume machinery. Keeping exactly these joint local factors is needed to apply [moving-disk uniqueness](moving-disk-uniqueness.md).

## Tried on

- **ARGUED · Yang–Mills (2026-12-27), no direct use.** Center phases have modulus one, so their logarithms span zero dimensions. They cannot distinguish positive weights between sectors.
- **ARGUED · Independence of realizations of motives, open.** Test whether corresponding commuting semisimple endomorphisms have a common rational algebra, factor totals and volume-preserving units.
