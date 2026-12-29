---
name: Charging reverse overlaps to two self-borders
does: Lower-bound the signed overlap denominator when one word nearly follows another.
use_when: Two weighted cross terms appear to erase the leading diagonal term in a word-count variance.
kind: bound
field: Combinatorics on words
status: proved
checked: CHECKED directly by composing shifts and summing the geometric tail.
source: https://doi.org/10.5281/zenodo.25652085 p. 2, Lemmas 4–6, especially Lemma 6 case 1
found: 2026-12-26
---

## Statement

PROVED in the binary one-step case. CHECKED extension. For distinct words \(A,B\) of length \(l\ge2\) over \(q\ge2\) letters put \(C(U,V)=\sum q^{l-s}\) over \(1\le s<l\) whose length-\((l-s)\) suffix of \(U\) is the prefix of \(V\). If \(A\to B\) has shift \(h\), then
\[
 C(B,A)\le \tfrac{q^h}{2}(C(A,A)+C(B,B))+\sum_{j=1}^h q^j.
\]
In particular for binary words, \(h=1\), \(B\) nonconstant and \(C(B,B)>0\),
\(2^l+C(A,A)+C(B,B)-C(A,B)-C(B,A)\ge2^{l-2}\).

## Why it works

Each reverse shift \(s<l-h\) produces shift \(s+h\) on both diagonals by aligning three words. This map is injective in \(s\). The unmatched tail has lengths at most \(h\). In the binary case shift two forward would make the first \(l-1\) letters of \(B\) identical and its last different, eliminating every border. Thus \(C(A,B)\le2^l-2-2^{l-2}\), and the reverse tail costs at most two.

## Limits

Only the binary one-step charge is lossless. The paper uses separate cases when neither direction has shift one. Its probability asymptotic is CITED, outside the reported formal integer inequalities. No Lean replay.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No use seen. A path concatenation would have to give two distinct positive diagonal credits of the exact combined weight. Signed character weights supply no such identity.
