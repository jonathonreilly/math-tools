---
name: Reflecting a cut inside an optimal palindrome
does: Saves one piece in a factor bound by consulting a third, intermediate prefix.
use_when: A subword starts inside a reversible optimal block and every prefix cost is bounded.
kind: bound
field: Combinatorics on words
status: proved
checked: Codex checked the reflected interval by hand and the four endpoint-example costs in Lean.
source: https://arxiv.org/pdf/2612.34732 §2 Theorem 1 pp. 2–3 and §4 p. 5
found: 2026-12-22
---

## Statement

PROVED — Let \(p(v)\) be the least number of nonempty palindromes concatenating to \(v\), with \(p(\emptyset)=0\). For a finite or right-infinite word \(w\) on a finite alphabet, integers \(0\le i<j\), and \(b=\max_{0\le h<j}p(w[0:h])\),
\[
p(w[i:j])\le p(w[0:j])+\max(0,b-1).
\]
All intervals are half-open. If all prefix costs are at most \(n\ge1\), every finite factor costs at most \(2n-1\).

## Why it works

Take an optimal \(m\)-piece partition of the prefix ending at \(j\). A boundary cut is immediate. Otherwise the cut lies inside \([a,d)\) after \(r\) pieces. Its remaining suffix reverses to \([a,a+d-i)\). CITED Saarela’s bound \(p(v)\le p(u)+p(uv)\) charges at most \(r+b\) there because \(a<a+d-i<d\le j\). Reversal preserves cost. Append the other \(m-r-1\) pieces.

## Limits

CHECKED — Knowing just the two endpoint costs fails for the word \(abcbad\) at \(i=2,j=6\). Prefixes \(ab,abcbad\) cost two, but \(cbad\) needs four. The reflected prefix \(abc\) costs three. The proof needs the third prefix even if it occurs after the cut.

## Tried on

- Yang–Mills (2026-12-22) — No direct use. Reflection positivity does not factor a Wilson loop into an optimal product of palindromes with subadditive integer cost.
