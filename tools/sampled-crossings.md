---
name: Logarithmic crossing samples for rigidity of line covers
does: Force a near-minimal cover of random survivors to contain almost an entire projective pencil.
use_when: A union bound over all covers fails but short lists of cover lines generate quadratically many test points.
kind: rigidity
field: Finite geometry
status: proved
checked: Codex checked the conditional variance budget, both exponents in the low-concurrency count and the high-concurrency counting identity.
source: https://github.com/openai/math/blob/25d68c071b/preprints/A-Counterexample-to-Rysers-Covering-Conjecture-September-23-2026/paper.pdf §§2–3, incidence saving and random deletion lemma
found: 2026-12-26
---

## Statement

PROVED. Take prime powers $q\to\infty$ with all proper subfields of order at most $q^{1/3}$. Fix an integer $D\ge1,\delta>0,0<\rho<1$. There are at most $Dq^D$ possible shapes in $\mathbb F_q^2$, each of size at most $Dq$. A shape meets each affine line in at most $D$ points unless it equals that line. At most $Dq$ independent trials list at most $D$ shapes apiece. Let $X$ be the complement of their union. Assume

- each trial hits each fixed point with probability at most $D/q$,
- survival has a common probability $\delta_q\ge\delta$ at every point,
- for every line the sum over trials of probabilities of listing that exact line is at most $D/q$.

With probability $1-o(1)$, simultaneously, every line contains at least $\delta q/2$ survivors when all listings of that line alone are ignored, and any set of at most $q$ affine lines missing at most $2q$ points of $X$ has at least $(1-\rho)q$ members incident to one projective point, possibly at infinity.

## Why it works

PROVED. Take $t=\lceil A\log q\rceil,\ h=10(D+1)$. Test all pairs of disjoint lists of $t$ distinct lines with $t^2$ distinct finite crossings, of which any shape other than a listed line contains at most $2Dh$. Ignore the list lines as deletions. CHECKED. A single trial changes at most $2D^2h$ tested points and hits any of them with probability at most $Dt^2/q$. Comparing the conditional expected count with an empty trial gives total conditional variance $O_D(t^2)$. A bounded-increment martingale tail $2e^{-ct^2}$ for falling below $\delta t^2/2$ survivors beats $ (q(q+1))^{2t}$ choices for large fixed $A$.

PROVED. Freeze a good realization. Remove cover lines that were themselves deletions. Write $m$ for the remaining count, $n_x$ for concurrency at $x$, $R$ for its projective maximum. Uniform concentration of plane and line counts gives $m=q-O(q^{1/2+\epsilon})$ and $E=\sum_{x\in X}(n_x-1)_+=O(q^{3/2+\epsilon})$, with $\epsilon=\kappa/10$. Here §2 proves that some absolute $0<\kappa<1/10$ bounds incidences by $q^{3/2-\kappa}$ for at most $q^{1+\kappa}$ points and as many lines over these fields, using [joint extraction](joint-walk-labels.md) and exclusion of an intermediate approximate subfield.

CHECKED. If $R\le q^{1/2+\kappa/4}$, ordered line pairs meeting in $X$ below multiplicity $T=q^{1/2-\kappa/3}$ cost at most $TE=O(q^{2-7\kappa/30})$. The other points number at most $E/(T-1)$, within the incidence range. Their pairs cost at most $Rq^{3/2-\kappa}\le q^{2-3\kappa/4}$. Sample both lists without replacement uniformly. For larger $R$, sample one list from a largest pencil and one from its complement. Each crossing off the center has one pencil line, so the number of surviving cross pairs is at most $E$. Without the target pencil, $E=o(R(m-R))$.

PROVED. Thus either sample has $o(t^2)$ surviving crossings in expectation. Parallel pairs and collisions have probability $o(1)$. More than $2Dh$ distinct crossings on another shape yield $h$ disjoint pairs by greedy removal. Per shape this costs $O((t^2 R/m)^h)$ in the first case and $O((t^2/R)^h)$ in the second, summable over shapes. A valid sample contradicts the simultaneous lower bound.

## Limits

CHECKED. Samples are taken inside the cover only after uniform tests pass. Exact line deletions must be excluded before identifying the two survivor counts. A square-order field with its square-root subplane violates the input incidence saving. I did not audit every scalar covering estimate in §2.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct use seen. A proposed surface version would first need many distinct, weakly dependent intersections from few sampled pieces. Parallel sheets already defeat an unrestricted version.
