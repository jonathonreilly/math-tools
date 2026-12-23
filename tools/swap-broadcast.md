---
name: Sharing messages over coordinate-swap orbits
does: Store one padded sum for many demands whose receivers have overlapping side information.
use_when: A receiver can reconstruct all senders sharing any one coordinate with its label.
kind: construction
field: Coded caching and computation certificates
status: proved
checked: Codex by hand, checked decoding and the weighted load bound
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000165-ram-nondeterministic-linear-time/tex/certificate.tex#L47-L109 (Labels and messages. Replay in verifier.tex lines 23–41)
found: 2026-12-22
---

## Statement

PROVED, one level. For a product alphabet of $k$ coordinates and cardinality $Q$, let $Z(r,s)$ be lists of equal-width records with public lengths. Receiver $s$ wants every $Z(r,s)$ and can reconstruct every $Z(r',s')$ whenever $r'$ agrees with $s$ somewhere. For each orbit of ordered pairs differing everywhere under independent coordinate swaps, broadcast one bitwise sum modulo two padded with zeros through the longest member. All demands can be recovered.

If lists concatenate deterministic traffic $n_{ij}$ from senders $i$ to receivers $j$ with total $E$ and row and column sums at most $B$, assign independent uniform sender and receiver labels (also independent at the same site). The expected number of broadcast records is at most $E/2^k+Q\sqrt{2BE}$.

## Why it works

CHECKED. Every nonempty swap puts at least one target coordinate into the new sender. Cancel all these known terms and truncate. Each orbit has $2^k$ members. For fixed labels the load is a sum of $n_{ij}$ times pair indicators, with mean $E/Q^2$. Only pairs sharing a sender or a receiver can have nonzero covariance, bounded above by $1/Q^2$. The variance is at most $2BE/Q^2$. Charge each maximum its common mean plus all absolute deviations in its orbit. Sum over at most $Q^2/2^k$ orbits.

## Limits

The bound excludes headers, same-phase records and work to recreate side information. In the paper child readers inherit one parent writer coordinate and run only earlier phases. I did not check the global verification time.

## Tried on

- Yang–Mills (2026-12-22) — No direct gap use. For certificate storage the first test is whether all the side records are independently reconstructible. Storing them as well eliminates the saving.
- Index coding (2026-12-22) — ARGUED, open for irregular loads. Compare the padding term with an uncoded schedule before recursing.
