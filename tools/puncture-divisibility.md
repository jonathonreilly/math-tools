---
name: Uniform divisibility of generating surface tuples
does: Force a large prime power into every multiset coefficient of a weighted genus-one relation.
use_when: Use when a growing number of conjugacy-class products occur and one needs divisibility before summing.
kind: counting
field: Finite groups and arithmetic geometry
status: proved
checked: Codex checked the orbit, trace and chain factors and the last numerical contradiction.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Blockwise-Alperin-Weight-Conjecture-September-23-2026/paper.pdf §3 uniform tuple theorem and trace normalization, §6 orbit descent, §7 threshold and connectedness
found: 2026-12-28
---

## Statement

**PROVED.** Let \(p\) be prime and \(J\) finite of order \(m\) with no nonidentity normal \(p\)-subgroup. For integers \(s\ge h\ge1\) take \(n=p^s\) and
\[
 p^{s-h}>m(h+\log_p m).
\]
Fix any multiset of \(n\) conjugacy classes in \(J\) of elements of order divisible by \(p\). Count ordered \((x,y,u_1,\ldots,u_n)\) generating \(J\) with those puncture classes and \(xyx^{-1}y^{-1}\prod_i u_i=1\), modulo **only** simultaneous conjugation. Each count is divisible by \(p^h\). It follows that any class weights in a commutative ring, multiplied over punctures and summed over these orbits, give an element of \(p^h R\), uniformly in the weights.

## Why it works

**CITED** Riemann existence identifies the orbits with connected covers with specified group action of a marked genus-one curve in characteristic zero. **PROVED** §§4–7 arrange a lift of [a high-index twist](marked-index.md) and include the \(m\)-th roots of unity, so Galois can permute labels while preserving the class multiset. Work in a finite Galois extension containing models and their marked isomorphisms. If a Sylow \(p\)-group has an orbit smaller than \(p^h\), the stabilizer lifts to actual semilinear automorphisms. Indeed the kernel is \(Z(J)\), of order prime to \(p\) by the normal-subgroup assumption. A Sylow subgroup of the extension maps isomorphically onto the stabilizer. Descent gives a field extension whose degree has \(p\)-part equal to the small orbit size.

On that extension compare high-degree sections in the cover and in the normalized residue curves of one orbit of Gauss valuations. Leading terms and the valuation degree inequality force total degree \(m\). The inertia order equals the purely inseparable degree. [Genus rounding](inseparable-rounding.md) and [selective vanishing](selective-vanishing.md) force each ramification index to survive with prime-to-\(p\) separable part, hence nontrivial inertia. They also give equality of Euler characteristics. Reduction is consequently onto in all high degrees. The paper uses a Veronese section ring to realize the disjoint union of these curves as the special fibre of a flat finitely presented projective model. Connectedness forces one valuation, making inertia normal in \(J\), impossible. This excludes every small orbit.

**CHECKED — using the count.** For a finite \(X\) take a central weight \(w=\sum\alpha_u u\) supported on \(p\)-singular elements over a splitting field of characteristic zero with \(p\)-integral coefficients. On each \(H\le X\), restrict coefficients. The trace of multiplication by \(w_H^n\) on the quotient of the group algebra by the commutator *space* equals \(1/|H|\) times the weighted relation count in \(H\) without generation or orbit quotient. In the regular trace the squared dimension cancels the factor \(1/\chi(1)^2\) in the commutator sum. Take alternating signs by length over \(X\)-orbits of strict chains of \(p\)-subgroups starting at 1, with \(H\) the chain stabilizer. Replacing each orbit by all its chains changes the denominator to \(|X|\). For a generated \(J\) with \(P=O_p(J)\ne1\), toggle \(Q_iP\) after the last group \(Q_i\) missing \(P\) in each chain normalized by \(J\). This reverses the sign. For the survivors multiply the orbit counts by \(|J|/|Z(J)|\). The numerator is divisible by \(p^h\) for the largest subgroup threshold, however many multisets occur.

## Limits

Fixing the class at each position separately can destroy the orbit action. This proof is for one commutator and prime-power lengths. I did not independently verify the construction of the mixed-characteristic model, the passage to a Noetherian base for connectedness, or the entire block-count reduction.

## Tried on

- **Yang–Mills (2026-12-28), failed for real suppression.** Even integers divisible by every prescribed fixed \(p^h\) eventually can grow like \(p^s\). The trace argument gives no real error budget after normalization.
