---
name: Descent of a general-type obstruction
does: Replace a dominant map visible over an algebraic closure by a forbidden tuple over the original field.
use_when: A generic-point construction must preserve the absence of general-type quotients.
kind: logic
field: Model theory of fields
status: proved
checked: CHECKED here, coefficient descent and the algebraic case by hand
source: https://arxiv.org/pdf/2612.31953v1 Definition 2.6 and §4.1 pp. 9–11, Lemmas 4.3–4.4
found: 2026-12-22
---

## Statement

PROVED. For fields $F\subseteq M$ of characteristic zero let $X_a$ be the irreducible Zariski locus over $F$ of a finite tuple $a$ in $M$. Call a locus of general type if one (equivalently every) geometric component has a smooth projective model of Kodaira dimension equal to its dimension. Include points. The following are equivalent.

1. Every $X_a$ is geometrically integral and over $\bar F$ has no dominant rational map to a positive-dimensional variety of general type.
2. Every tuple in $M$ whose $F$-locus is of general type belongs to $F$.

Here $\bar F$ is an algebraic closure inside a common algebraically closed overfield.

## Why it works

The identity map excludes positive-dimensional general-type loci under 1, and geometric integrality excludes new algebraic elements. Conversely 2 excludes those same algebraic elements, giving regularity. An offending rational image gives a tuple $b\in E(a)$ of positive-dimensional general-type locus for some finite Galois $E=F(e)$. CHECKED linear disjointness keeps the powers $1,e,\ldots,e^{d-1}$ a basis over $F(a)$, $d=[E:F]$. Expand $b=\sum c_i e^i$ there. The conjugates over $F(a)$ have general-type loci. Lemma 4.3 gives general type for their **joint** locus over $E$, even if dependent. The invertible Vandermonde matrix identifies it with the locus of the coefficient tuple $c$, which descends across algebraic base extension. Now $c\in M$ contradicts 2.

## Limits

I did not rebuild the geometric input to Lemma 4.3 (general type along the generic fibre and base). General-type subvarieties cannot simply be assumed for arbitrary subvarieties. The separate passage to an elementary class in Proposition 5.2 uses CITED geometric Lang, Theorem 3.4. The descent above does not require that announcement. No verification of the full stability claim.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED no use seen. Field extension descent gives no control of probability or spectra.
- Structure of stable fields (2026-12-22) — PROVED use in the paper's admissibility test. For another excluded class, test closure of the joint locus under dependent conjugates before attempting the same construction.
