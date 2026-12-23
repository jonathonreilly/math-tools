---
name: One matrix size for bounded-degree word tests
does: Certify free coefficients and compatible invariant polynomial identities of degree at most m by tests in size m.
use_when: A correction must pass the same truncated identities in every matrix size, possibly in positive characteristic.
kind: computation-to-proof
field: Free algebra and invariant theory
status: proved
checked: CHECKED here by hand, unique paths and support of balanced monomials
source: https://arxiv.org/pdf/2612.32240v1 §16, Lemma 16.3 pp. 40–41, application Theorem 18.1
found: 2026-12-22
---

## Statement

PROVED steps of Lemma 16.3, stated separately. Let $m\ge1$ and $E$ be an infinite field.
- A noncommutative polynomial in two letters over $E$, degree at most $m$, vanishing on every pair of $m$ by $m$ matrices is zero.
- Suppose for every $l\ge1$ a scalar polynomial $h_l$ on matrix pairs of size $l$ has degree at most $m$, is invariant under simultaneous conjugation, and satisfies $h_{l+n}(S\oplus0_n)=h_l(S)$ for all $l,n,S$. Then $h_m=0$ implies all $h_l=0$. This applies coordinatewise to vector values with trivial output action.

## Why it works

CHECKED for a word of length $1\le j\le m$ put one directed cycle on the first $j$ coordinates, with edge $a\to a+1$ (last back to first) in the matrix named by letter $a$ of the word. Scale both matrices by $t$. The $(1,1)$ coefficient of $t^j$ reads precisely this word, even for proper powers. Zero input reads the constant.

For the invariant case, diagonal changes of basis force equal incoming and outgoing multiplicities at each index of a surviving monomial. Thus a degree-$j$ monomial uses at most $j$ vertices. Permute them into the first $m$ and restrict to that block. No different monomial becomes the same surviving monomial. Smaller sizes follow by padding.

## Limits

Working with polynomial functions over a finite field can lose coefficient detection. For covariants one must first prove invariance of the leading error or use the free-word test. The source needs a separate restriction identity for its ideals. I did not verify their construction or solvability of the correction systems.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED use only to check formal loop identities, with degree fixed. The required matrix size grows with word length, so this gives no uniform SU(2) estimate.
- Polynomial identity theory in prime characteristic (2026-12-22) — PROVED use in the paper to turn an all-size obstruction at one degree into a finite linear system.
