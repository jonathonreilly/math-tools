---
name: Two rare steps forced by a tail recursion
does: Convert a terminal excess into two conditional probability costs even for a retrospectively chosen path.
use_when: Ordinary steps shift a tail threshold, a single exceptional step can lower it by one and double steps have a separate gate.
kind: concentration
field: Random matrix theory
status: proved
checked: Codex checked the time indices, worst case with exactly one exceptional step and conditional union bound.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-sharp-singularity-rate-for-biased-symmetric-sign-matrices-October-4-2026/biased-symmetric-sign-singularity.pdf §6, the terminal window in the column bound
found: 2026-12-22
---

## Statement

**PROVED** in §6 with error \(4\sigma\). **CHECKED** deterministic form. Fix \(R\ge1\) integral, \(n=5R\), nodes \(X_0,\ldots,X_n\) with nonincreasing tails \(W_s(X_i)\ge0\), \(s\ge1\) integral. Assume \(W_R\le\eta\) throughout and \(\eta+2R e<z\), \(e\ge0\). A step of width \(h=1,2\) is marked or obeys
\[
 W_s(X_i)\le W_{s+h}(X_{i-1})+e\quad(s\ge h).
\]
All width-one steps, marked or otherwise, satisfy \(W_2(X_i)\le W_1(X_{i-1})\). If \(W_2(X_n)>z\), either two distinct steps are marked or a width-two step starts with \(W_2\le z\).

For a fixed path under sequential exposure suppose the conditional probabilities given the past are at most \(p\) for a mark and \(p^2\) for a legal double step from \(W_2\le z\). On legal paths the probability of this excess with all prerequisites satisfied is at most \((\binom n2+n)p^2\). Multiply by the number of possible fixed paths and add any exceptions separately.

## Why it works

**CHECKED.** Any run of \(R\) unmarked steps ends with \(W_2\le\delta=\eta+Re\) by backward iteration. A unique mark at \(t\) must lie in the last \(R\) positions. Both \(X_{t-2}\) and \(X_{t-1}\) end clean runs. Absent the double-step alternative, steps \(t-1,t\) have width one. Therefore
\(W_2(X_t)\le W_1(X_{t-1})\le W_2(X_{t-2})+e\).
The suffix adds at most \((R-1)e\). This contradicts the excess. For two fixed mark positions expose up to the later one, charge \(p\), then charge \(p\) for the earlier one.

**PROVED** application. Use \(W_s=\sum_{p,j}\nu_p(k_{p,j}-s)_+\) with \(k_{p,j}\) the number of invariant factors divisible by \(p^j\) and \(\nu_p=\log p/(N\log N)\). A mark records excessive weight of layers retained by a quotient. **CITED** in this companion, the symmetric kernel inequality of the unbiased paper drives the recursion.

## Limits

**ARGUED.** Conditioning on the terminal matrix or on a path found backwards invalidates the pricing. Bounds may include past-measurable good-start indicators but cannot presume future success. Neither the simultaneous intersection theorem nor the high-tail exceptional probability was independently verified.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), untested.** If a blocking scheme carries positive tails of defect multiplicities, try shifting a threshold on a good block. Kill it if a single bad block can repopulate the second tail from beyond the first, or if the path count destroys the gain. No such Wilson recursion was found.
- **ARGUED · Singularity of sparse symmetric matrices (2026-12-22), open.** Check whether conditional mark prices survive conditioning on the degree sequence.
