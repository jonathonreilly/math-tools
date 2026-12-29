---
name: Coarse recurrence extraction through a dense multiplier
does: Turn a thick coefficient gap after multiplication into a rank defect on the coarse index grid.
use_when: An unknown polynomial multiplier fills the spaces between widely separated blocks.
kind: algebraic
field: Diophantine approximation
status: proved
checked: Codex checked a finite support version with explicit guard widths by hand.
source: https://doi.org/10.5281/zenodo.25646723 §9.2–9.3, pp. 36–37, equations (9.2)–(9.3)
found: 2026-12-26
---

## Statement

PROVED mechanism, CHECKED finite rectangular version. Over a field take a finitely supported family of \(h\times h\) polynomial matrices \(B_j\), \(j\in\mathbb Z^2\), in two variables \(z\), of coordinate degrees at most \(b\ge0\). Let positive integers \(L,A\) be given. Put \(I=\{0,\ldots,L\}^2,\ N=h|I|,\ Nb<A\). Suppose a nonzero polynomial column \(Q\) of length \(h\) supported in \([0,LA-1]^2\) satisfies
\[
 [z^{Aa+t}]\sum_j z^{Aj}B_j(z)Q(z)=0
\]
for every row \(a\) in a finite set \(S\subset\mathbb Z^2\) and every integral \(t\in[-(N-1)b,A-1]^2\). Then \((B_{a-i})_{a\in S,i\in I}\) has a nontrivial column kernel over the rational function field.

## Why it works

CHECKED. Form the stacked Laurent column with entries \(z^{-Ai}Q\). Its image under the block matrix vanishes coefficientwise in the specified \(t\)-window. Indeed contributing indices obey \(Ai+t-\nu\in[0,LA-1]^2\) with \(0\le\nu\le b\) coordinatewise, hence \(0\le i\le L\). If a full minor had determinant \(T\ne0\), apply its adjugate, whose entries have coordinate degrees at most \((N-1)b\). This forces every coefficient of \(TQ\) at \(Ai+t,\ 0\le t<A\), to vanish. These blocks cover the whole support since \(\deg_j T\le Nb<A\). Contradiction.

## Limits

The guard width grows with the number of columns. The original proof fixes the matrix format before increasing the spacing. Its specialization and production of a low-degree multiplier in Lemma 8 were not verified. Specializing a chosen kernel vector may kill it. Specialize the vanishing minors instead when the matrix entries specialize.

## Tried on

- Erdős problem 168 (2026-12-26) PROVED use in extracting a short recurrence, contradicted by [exponential weights](exponential-recurrence-test.md).
- Yang–Mills (2026-12-26) ARGUED. No direct use. Approximate zeros without a lower bound on nonzero minors do not suffice.
