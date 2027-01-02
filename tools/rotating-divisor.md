---
name: Eliminating interior by summing all markings
does: Force a dimension drop when unordered divisors avoid a dense set but a parameter rotation changes their product.
use_when: Continuous choices of markings may permute and an initial dimension bound misses a contradiction by one.
kind: rigidity
field: Complex dynamics
status: proved
checked: CHECKED here, constancy of the unlabelled sum and the finite versus moving product contradiction
source: https://arxiv.org/pdf/2612.36446 §5, Props 5.3–5.4, pp. 11–15 and §7 p. 19
found: 2026-12-27
---

## Statement

PROVED mechanism, stated with its topological inputs isolated. Let $T$ be compact connected metric and $\Phi:T\to X$ continuous into a real $n$-manifold, $n\ge1$. At each $t$ have a nonempty finite family of effective divisors (finite multisets) on the circle, all of fixed degree $r\ge1$. Their sum varies continuously in a fixed symmetric power and avoids a fixed dense set. Suppose interior of $\Phi(T)$ would imply that for every $u$ in a nondegenerate circular arc one of the family members at some $t$ has product of its points $c u^k$ with $|c|=1$, $k\ne0$ integral. Then the image has empty interior. If every connected compact subset in a fiber is a singleton then $\dim T\le n-1$ in covering dimension.

## Why it works

CHECKED. Cut the circle at an avoided point and sort the points of the total divisor with multiplicities. Each coordinate is continuous and cannot traverse an interval. Hence the total divisor is constant. Every member is a subdivisor of that one finite sum, giving finitely many products, impossible on the proposed arc. CITED dimension facts used by the paper give dimension at most $n-1$ for the compact image, zero for compact totally disconnected fibers and the closed-map bound for their preimage.

PROVED application. For degree $d$ polynomials with immediate basin map of degree $e$, pull a boundary divisor of degree $d-e$ back by all $e-1$ conjugacies from a fixed expanding circle map. Avoiding periodic points gives the dense set. Rotating interior divisor data by $u$ multiplies the scalar by $u^{1-e}$. Pullback contributes $u^{-(d-e)}$, giving exponent $1-d$ (using products of negatives). This saves the missing dimension when just one critical point stays out.

## Limits

The sum must be continuous even if individual markings are not. The dense set must be common after transport. I did not reprove local connectivity, the landing map rigidity or the cited dimension theorems.

## Tried on

- Yang–Mills (2026-12-27) — ARGUED, no use seen. Holonomy spectra can cross dense prescribed sets.
- Density of hyperbolicity (2026-12-27) — ARGUED, open. Search for a continuous finite marking sum on a putative stable exceptional component. A variable number of markings or a positive-dimensional rigid-data fiber blocks this test.
