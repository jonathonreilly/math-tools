---
name: Finding a failed compression by a chain of certificates
does: Locate a necessary failure of a partial compressor with logarithmically many existence queries.
use_when: A short proof deterministically recovers its statement and verification fits inside the computation being certified.
kind: computation-to-proof
field: Complexity and proof systems
status: proved
checked: Codex by hand, checked the counter endpoint and the verification-key condition
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000157-rigid-matrices-np-oracle/tex/framework.tex#L98-L120 (Verifiers, counting proposition)
found: 2026-12-22
---

## Statement

PROVED reduction. Fix a key and a deterministic verifier on at most $M$ possible proof strings. Rejection is allowed. Each accepted string specifies just one index in $[0,M]$ with this key. For $i>0$ require that acceptance implies existence of an accepted proof of $i-1$ with the same key. Suppose a procedure on the base case, or on a proof of $i<M$, either returns a proof of $0$ or $i+1$ respectively, or exhibits an obstruction. Given an oracle deciding existence of a proof for an index with a specified prefix, one can force an obstruction using at most two procedure calls, $\lceil\log_2 M\rceil$ index queries and at most the fixed bit length of one proof in prefix queries ($M\ge1$).

## Why it works

CHECKED. Try the base case. On success the set of provable indices is a nonempty initial segment omitting $M$ by counting. Bisect with endpoints 0 and $M$, recover a proof of the last success bitwise, and call the procedure there. In the source the certified circuit tests the predecessor verifier. Its description is itself supplied in compressed form and checked against the padded key in the output. This binding stops a cheaper circuit entering the chain.

## Limits

Fixed length or a fixed-length injective padded encoding is assumed for prefix search. Soundness must be absolute. Counting arbitrary descriptions without a predecessor implication gives no binary search. I did not check the recursive verifier's size bounds or its formalization.

## Tried on

- Yang–Mills (2026-12-22) — No direct use. A computation proving the next cutoff can require longer certificates. Failure of uniform compression need not mean physical failure of the estimate.
- Valiant's matrix rigidity problem (2026-12-22) — PROVED use with an oracle in the note. Open direction is finding the last success explicitly without that oracle.
