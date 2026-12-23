---
name: Mirror embedding for extremal words
does: Places a prescribed expensive factor inside a word with uniformly cheap prefixes.
use_when: The costs of opposite orientations of a word differ strongly along prefixes.
kind: construction
field: Combinatorics on words
status: proved
checked: Codex checked the embedding and induction by hand. Lean checked every row through 33, the forbidden lengths and the small witnesses.
source: https://arxiv.org/pdf/2612.34732 §3 Lemma 2, Tables 1–2 and Theorem 3 pp. 3–5
found: 2026-12-22
---

## Statement

PROVED — Write \(p\) for minimum palindrome count under concatenation, \(P\) for its maximum over prefixes including the empty word (cost zero), and \(P^-\) for the maximum over proper prefixes. Let \(A\ne\emptyset,B\) be finite, \(n\ge1\), \(P^-(A),P(B)\le n-1\). Then \(W=AA^RB\), where \(R\) reverses letters, has \(P(W)\le n\). If \(p(A^RB)=2n-1\), equality holds and that suffix is extremal.

For every \(n\ge5\), let \(T=(010110)^\infty\). Use \(A=T[0:3n-2]^R,\ B=T[3n-2:6n-5]\) with half-open intervals. These choices meet all conditions.

## Why it works

Every prefix inside the reflected part has form \(XYY^R\) where \(A=XY\), \(Y\ne\emptyset\). Thus it costs at most \(P^-(A)+1\). Prefixes beyond the reflection pay one plus the cost inside \(B\). For extremality use the reflected-prefix bound.

CHECKED induction — For blocks \(010110,001101,100101,101100\), exclude palindromes of lengths five and six in every phase, hence longer ones by deleting outer letters. Compute \(D(j)=1+\min_lD(j-l)\) over palindromic suffix lengths \(1\le l\le4\), \(D(0)=0\). The eligible lengths repeat every six from \(j=4\). Equality \(D(j+6)=D(j)+2\) at \(j=24,\ldots,27\) propagates by induction. The offsets from \(2h\) at \(6h+r,\ h\ge4\), are \((0,1,1,1,2,2)\) for the first pair, \((0,0,0,1,1,1)\) for the second. From length 24 these are running maxima because earlier costs are at most eight. At \(J=3n-3\) take blocks one and three for even \(n\), two and four for odd \(n\), allowing bit complementation. Both maxima are \(n-1\). The expensive suffix ends at \(6n-5\) in the first block’s periodic word.

## Limits

For \(5\le n\le8\) the maxima need the initial values at \(J=12,15,18,21\). Periodicity of costs alone cannot be assumed from periodicity of letters. For \(n=1,2\) use \(0,0010011\). For \(n=3,4\) use \((A,B)=(110100,00101),(1001101001,011001011)\).

## Tried on

- Yang–Mills (2026-12-22) — No use seen. The construction depends on an exact combinatorial cost and finite memory, neither supplied by the lattice transfer trace.
