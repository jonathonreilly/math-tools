---
name: Two-element witnesses for failed power-sum reconstruction
does: Detect whether a commutative semiring distinguishes all finite multisets by testing its additive completion for zero divisors.
use_when: Moment data are recorded in a ring of weights where multiplication may erase information.
kind: counterexample
field: Semiring semantics
status: proved
checked: CHECKED here, a direct replacement argument for failed cancellation and an additive rectangle for zero divisors.
source: https://arxiv.org/pdf/2612.39923 Lemma 3.4, Propositions 3.5 and 3.7(3), Appendix A, pp. 47–48
found: 2026-12-26
---

## Statement

**PROVED.** For a unital commutative semiring \(S\) with \(0\ne1\), finite multisets are determined by \(\sum_x x^k\) for every integer \(k\ge0\) (including \(0^0=1\)) iff \(S\) embeds unitally in a characteristic-zero field. Equivalently addition cancels and the Grothendieck ring of differences is a characteristic-zero domain. In that case, after \(k=0\) fixes size \(n\), powers through \(n\) suffice.

## Why it works

**CHECKED.** If \(s+u=t+u=w,\ s\ne t\), the pairs \(\{s,w\},\{t,w\}\) collide. To change one factor in \(s^k\) at a time, expand the common \(w^k\) choosing \(w=s+u\) or \(t+u\) separately at each position. It contains the product of the other \(k-1\) factors times \(u\), just enough to replace \(s\) by \(t\). Recombine the common term after each replacement.

Once addition cancels, a nonzero integer killing \(1\) hides that many copies of \(1\) versus the empty multiset. If \((a-b)(c-d)=0\) with both differences nonzero, use the pairs
\[
 \{a+c,b+d\},\qquad\{a+d,b+c\}.
\]
They differ by cancellation. Their power-sum difference expands into terms \(\binom{k}{j}(a^j-b^j)(c^{k-j}-d^{k-j})\), all zero. This additive rectangle is my shortcut to the paper's two-stage multiplication argument.

**PROVED.** In the other direction pass to fractions and use Newton identities, then factor the monic polynomial with the given multiset of roots.

## Limits

**CHECKED.** In a product ring, \((1,0),(0,1)\) and \((0,0),(1,1)\) agree in every power sum. The result controls exact finite data, with no stability bound. I did not verify the whole graph classification or source formalization.

## Tried on

- **Yang–Mills (2026-12-26), ARGUED, diagnostic only.** Treating two marginal trace lists as one joint spectrum permits the displayed re-pairing. Test a proposed matching of sectors against this swap. Scalar positive trace moments avoid this algebraic defect but still need tail bounds.
