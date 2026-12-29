---
name: Occurrence lower bounds from nearest mismatch brackets
does: Force extra copies of short periodic prefixes even when their longer witnesses are all blocked in a realization.
use_when: Substring extension counts miss repetitions and the intended witness may disappear as counts increase.
kind: counting
field: Combinatorics on words
status: proved
checked: CHECKED by Codex for both trigger cases, including the direction of the blocking inequalities and unary words.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Polynomial-Time-2-Approximation-for-Shortest-Common-Superstring-September-24-2026/paper.pdf §2, occurrence lower bound and base multiplicities. Window interpretation in §3.
found: 2026-12-26
---

## Statement

PROVED · Delete empty, duplicate and contained words from a finite input over its used alphabet \(\Sigma\). Let \(V\) consist of all remaining substrings, including the empty word. For a two-sided periodic template \(A\) with \(s\ne\emptyset\) at zero, define \(b_{A,s}(r)\) by counting **placements** of \(s\) strictly inside \(r\in V\) such that the whole interior of \(r\) matches \(A\) relative to that placement and its two outer letters both mismatch. Write \(B_A(s;m)=\sum_r b_{A,s}(r)m(r)\).

Set missing counts to zero. In decreasing length choose the least nonnegative integer \(m(w)\) for each nonempty \(w\in V\) at least \(\sum_c m(cw),\sum_c m(wc)\), and at least one for required words. Also impose for every periodic prefix \(v=A[0:|v|)\in V\), period \(p>0\), prefix \(w\) with \(|v|-|w|=kp,\ k\ge1\),
\[
 m(v)>B_A(v;m)\quad\Longrightarrow\quad m(w)\ge B_A(w;m)+k+1.
\]
Enumerate periods below \(|v|\) including nonleast ones. Then every containing text \(T\) has \(N_T(w)\ge m(w)\) even counting overlaps. Thus \(W=\sum_c m(c)\le |T|\).

## Why it works

CHECKED · Nearest mismatches uniquely bracket a blocked occurrence, so \(B_A(s;N_T)\le N_T(s)\). If the longer word has an unblocked occurrence, all \(k+1\) period-spaced prefixes there are unblocked. If **all** longer occurrences are blocked, the trigger implies \(B_A(v;N_T)>B_A(v;m)\). By descending induction at least one longer bracketing word has excess multiplicity. One counted placement of \(v\) in it supplies \(k+1\) distinct placements of \(w\) in the same bracket. That surplus pays the entire deficit. No monotonicity of the trigger was assumed.

PROVED · On the substring graph use \(m(s)-\sum_c m(cs)\) edges appending the last letter into \(s\) and \(m(s)-\sum_c m(sc)\) edges deleting its first letter out of \(s\). Both degrees equal \(m(s)-\sum_{c,d}m(csd)\). Telescoping leaves \(W\) edges of each kind. For a sole word \(a^h\) the rule forces \(m(a^j)=h-j+1\) instead of the extension-only lower bound one.

## Limits

The graph need not be connected. The extra cost to connect its cycles needs a separate argument. A bracket outside \(V\) does not count.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no direct use. A closed winding trajectory could admit several decompositions into surfaces with the same boundary. The first test is uniqueness of the nearest bracket, which is specific to a linear text here.
- Greedy shortest common superstring conjecture (2026-12-26) · ARGUED, untested. Check whether a greedy merge can consume forced multiplicity faster than its overlap saves length. The paper controls a different construction.
