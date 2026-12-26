---
name: Keeping one prescribed denominator through greedy expansion
does: Convert an efficient common rational divisor supply into a distinct expansion with one exact marker and a quantitative length bound.
use_when: A greedy tail has small numerator but cancelling its common factors would destroy valuable divisor scales.
kind: construction
field: Egyptian fractions
status: proved
checked: CHECKED by reader the unreduced denominator, repetition removal, padding and variable grouping scale. The stronger asymptotic coefficient is a separate hand derivation.
source: §2 removing repetitions https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Short-Egyptian-fractions-September-25-2026/Short-Egyptian-fractions-September-25-2026.pdf | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Short-Egyptian-fractions-September-25-2026/build/elementary.tex#L33-L62 | §7 prefix and padding https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Short-Egyptian-fractions-September-25-2026/Short-Egyptian-fractions-September-25-2026.pdf | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Short-Egyptian-fractions-September-25-2026/build/prescribed.tex#L1-L198 | §8 divisor scales and length https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Short-Egyptian-fractions-September-25-2026/Short-Egyptian-fractions-September-25-2026.pdf | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Short-Egyptian-fractions-September-25-2026/build/prescribed.tex#L381-L579
found: 2026-12-26
---

## Statement

PROVED · In §§7–8 the paper obtains a distinct positive unit-fraction expansion of \(1\) containing \(1/m\) of length at most \((257/\log 2+o(1))\log\log m\) as \(m\to\infty\), with extensions to every larger length. It takes \(A=4\) below and removes a factor \(m^2\) per group.

CHECKED · Here is the implication with variable scale. Let \(m\ge4,\ A\ge2,\ K\ge m,\ B\ge1\) be integers. Every \(1\le s\le m^A\) must be a sum of at most \(B\) positive rationals \(e/t\) with \(e\mid K\) and positive integral \(t\). Repetitions are allowed. Then \(1\) has a distinct positive unit-fraction expansion containing \(1/m\) with length at most
\[
 4+\log_2\log_2(2mK)
 +B\left(\frac{\log(2mK)}{(A-1)\log m}+2\right).
\]
There is one for each larger integer length as well.

## Why it works

PROVED · Start at \(R=m-1,\ q=m\) after reserving \(1/m\). While \(R>0,\ q<2mK\), subtract \(1/n\) with \(n=\lceil q/R\rceil\), skipping \(m\) by using \(m+1\) if necessary. Update \((R,q)\) to \((nR-q,nq)\) **without cancelling**. At an ordinary step the numerator decreases and the remainder \(x\) decreases to less than \(x^2\) and less than \(1/n\). At the skip the numerator is less than twice the old one and the remainder is below \(2/(m^2-1)<1/(m+1)\). Thus the prefix is increasing in denominators, with at most one skip, and \(R<2m\). After the first step \(x<1/2\), hence after \(i\ge2\) positive steps \(q\ge2^{2^{i-2}}\). The prefix length is less than \(3+\log_2\log_2(2mK)\).

PROVED · Every intermediate \(q\) has a divisor in \([w/m,w]\) for every \(1\le w\le q\). Initially use 1. After multiplication by \(n\le q+1\) reuse old divisors through \(q\), multiply them by \(n\) for \(w\ge n\) and use \(q\) in the possible gap. If \(R>0\) at stopping then \(X=RK<q\) and the remaining sum \(X/(qK)\) is smaller than each already used term.

CHECKED · While \(X>m^A\) use \(w=X/m^{A-1}\). Choose \(d\mid q\) in the indicated interval. Then \(s=\lfloor X/d\rfloor\le m^A\) and \(X-ds<d\le X/m^{A-1}\). Finish a nonzero remainder with \(d=1\). Each group \(ds/(qK)\) becomes at most \(B\) reciprocals with denominators \((q/d)(K/e)t\). The group count is at most \(\log(2mK)/((A-1)\log m)+2\).

CITED · Takenouchi's repetition removal, proved again in §2. Replace two copies of \(1/(2p)\) by \(1/(p+1)+1/[p(p+1)]\), or two of \(1/(2p+1)\) by \(1/(p+1)+1/[(2p+1)(p+1)]\). The total below one excludes a repeated 2. The sum of denominators strictly increases and only finitely many ordered-by-size lists realize the fixed total and length, by bounding the smallest denominator and inducting. Apply only to the tail. Since each new term is at most its total, no marker or prefix collision occurs.

CITED · The van Doorn–Tang padding step is reproved in §7. Split the largest unmarked denominator \(s\) into \(s+1,s(s+1)\) by the reciprocal identity. The only possible collision is with a larger marker of one of these sizes. For composite \(s=ab,\ a,b\ge2\), use \(s+a,b(s+a)\) instead, both strictly between those sizes. A prime \(s\) in the exceptional case is odd since some other term is smaller. Clear denominators in the pair sum with the marker. Its reduced denominator still contains \(s\) since the numerator is \(2s+1\) or \(s+2\), impossible for the difference of one and a sum using only smaller denominators.

## Limits

CHECKED · The marker must survive exactly. A multiple of it does not suffice. The factor \(m^{A-1}\) comes after allowing a factor \(m\) for the divisor gap. Uniform supply is essential. Term count gives no useful upper bound for the largest denominator.

## Tried on

- **Erdős–Graham prescribed denominators (2026-12-26) · CHECKED hand implication, subject to review.** Let \(v(k)\) be the first \(m\ge2\) missing from all distinct expansions of 1 of exact length \(k\). Use [rough-pair-lift](rough-pair-lift.md) with \(B=6,\ \lambda=3/4+2\epsilon,\ L=\log\log m\), taking \(A\) and \(\epsilon\) fixed before \(m\) grows. Since \(\log K\le(2\lambda A/\log2+o(1))\log m\,L\), the length divided by \(L\) has upper limit at most
  \[
    \frac{1+12\lambda A/(A-1)}{\log2}.
  \]
  Take the infimum over fixed \(A\) and \(\epsilon\). For each \(c<\log2/10,\ c>0\), choose the constants with this last bound strictly below \(1/c\). For all large \(k\), every \(m\le\exp(\exp(ck))\), \(m\ge2\), admits a marked expansion of length at most \(k\). Finitely many small \(m\) cost a fixed maximum by running the prefix until termination, and for \(m=2,3\) use denominators \(2,3,6\). Pad to exactly \(k\). This gives the proposed bound \(\liminf_k \log\log v(k)/k\ge\log2/10\). The paper states \(\log2/257\). I have not checked priority or formalized the analytic proof. The limit argument gives no eventual inequality at the endpoint. [Lean](../work/openai/b36/DivisorChecks.lean) checks the integer digit step and the rational coefficient identity, with kernel output.
- Yang–Mills (2026-12-26) · ARGUED, no use seen. The discrete divisor intervals and preservation of an exact summand have no identified analogue for a periodic Wilson integral.
