---
name: Removing exceptional patterns by a small subgroup
does: Turn almost-everywhere counts on a finite abelian group into lower bounds on every coset of a bounded subgroup.
use_when: Rare bad labels remain and a few linear combinations of labels may be discarded.
kind: local-to-global
field: Additive combinatorics
status: proved
checked: Codex checked the finite probability inequality, subgroup size and averaging. The Frobenius count providing the exceptional set was not checked.
source: https://github.com/openai/math/blob/0364b3e06d/preprints/The-Birch-and-Swinnerton-Dyer-conjecture-for-abelian-varieties-over-number-fields-December-25-2026/build/main.tex#L8246-L8291 (General BSD, §11.4, quotient corollary)
found: 2026-12-27
---

## Statement

**PROVED** in asymptotic form. **CHECKED** finite version. Let \(H\) be finite abelian of order \(h\), exponent dividing \(m\), and \(A\subset H\) of density \(p\). For \(0<\tau<1\), suppose all \(x\notin A\) have nonnegative counts within relative error \(\tau/2\) of \(N/h\), with all other counts nonnegative. If \(r\ge1\) satisfies \(h2^r p^{r\tau/2}<1\), a subgroup \(J\) of size at most \(m^r\) exists such that every coset has count at least \((1-\tau)N|J|/h\). Discard the counts in \(A\) to get both bounds with relative error \(\tau\). A bound on discarded mass needs its own input.

## Why it works

**CHECKED.** Draw \(r\) independent uniform translations. At any given start, a union bound over subsets gives probability at most \(2^r p^{r\tau/2}\) that more than fraction \(\tau/2\) hit \(A\). Take a draw good at all starts. Average that statement over a coset of the subgroup they generate. Each translation permutes the coset, so its actual bad fraction is at most \(\tau/2\). The good contribution is at least \((1-\tau/2)^2\) of nominal.

## Limits

Polynomially small \(p\) in \(h\) and bounded exponent allow bounded loss. A fixed exceptional density need not. **CITED** the application takes its exceptional set from §11's character estimates, using the same paper's Frobenius cancellation theorem. The combinatorial step uses no arithmetic companion.

## Tried on

- **ARGUED · Yang–Mills (2026-12-27), failed for a designated sector.** Labels might be center twists, but a good coset average allows its untwisted member to be zero. Test precisely that example before using it for a specified partition function.
- **ARGUED · Covering codes, untested.** For a linear code with few uncovered syndromes, add generators to cover all cosets, checking the dimension cost \(r\).
