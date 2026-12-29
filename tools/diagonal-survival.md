---
name: Detecting one factor by diagonal coinvariants
does: Descend finite length from a product of tensor tests to a single test over the same parameter.
use_when: Several commuting factors have identical central specialization and the probe sees every simple wherever it survives.
kind: local-to-global
field: Local representation theory
status: proved
checked: CHECKED by Codex using a quotient onto a simple and a two-idempotent counterexample.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Unrestricted-pro-modularity-at-the-prime-two-October-6-2026/two-adic-promodularity.pdf §3, curve specialization and descent to one factor
found: 2026-12-26
---

## Statement

**PROVED, algebraic step isolated.** Let $B$ be a Noetherian local ring of finite dimension, $E$ a finite unital $B$-algebra with central scalars, $C$ a finite left $E$-module and $L$ finite over $B$ with $b\ge1$ commuting right $E$-actions agreeing on $B$. Write
$$Q_i=L\otimes_{E^{\otimes_B i}} C^{\otimes_B i}\qquad(1\le i\le b)$$
using the first $i$ actions. At each prime $\mathfrak p$ with $\dim B/\mathfrak p=1$ allow a field extension $H/\kappa(\mathfrak p)$. Require that for some such extension, either $C_H=0$ or $S\otimes_{E_H} C_H\ne0$ for **every** simple right $E_H$-module $S$. Then finite length of $Q_b$ implies finite length of $Q_1$.

## Why it works

**CHECKED.** A finite module of infinite length has a nonmaximal prime in its support. Specialize along a chain to one with one-dimensional quotient. Nakayama gives a nonzero fiber there, still nonzero over $H$. Start with $(Q_1)_H$. At each step choose a simple quotient for the next action. Right exactness gives a nonzero tensor quotient, and the remaining commuting actions survive on the tensor product. This contradicts the vanishing of $(Q_b)_H$.

**PROVED application.** In characteristic two the two inducing characters restrict to inverses on determinant-one stabilizers. Since $a^{-1}-1=-a^{-1}(a-1)$ they give the same coinvariant ideals on each double coset. One nonzero test therefore detects both labels. The block equivalence and the identification of all simples (using CITED representation theory) were not checked here.

## Limits

**CHECKED.** Take $B=k[[t]]$, $E=B\times B$, $C=B$ through the first projection and $L=B$ through the first then second projections. Then $Q_1=B$ and $Q_2=0$. Joint central scalars alone do not suffice. Even success gives no uniform size estimate.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, failed as a general neutral-sector argument. An invariant projection can annihilate a charged simple. Check this before inferring full support from a product with a neutral probe. No trace bound follows.
- Higher-rank Fontaine–Mazur (2026-12-26) — ARGUED, open. Test whether interchanging inducing characters still preserves every stabilizer ideal in a larger block.
