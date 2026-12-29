---
name: "Reversal imbalance as a substitution obstruction"
does: "Rule out a primitive two-morphism presentation by one family of factors with superlogarithmic signed counts."
use_when: "Large palindromes coexist with strongly asymmetric internal factors."
kind: counterexample
field: "Combinatorics on words"
status: proved
checked: "CHECKED by Codex. Checked the conjugator cancellation, cut count, and example recurrence."
source: "https://hexagonmath.org/2612.07345v1 §§2–4, complete images, arbitrary factors and proof of the main theorem"
found: 2026-12-28
---

## Statement

**PROVED** for the paper's four-letter test. **CHECKED** extension to any pattern \(p\) of length \(m\ge1\). Count overlapping occurrences and put \(D(w)=\#_p(w)-\#_{\mathrm{rev}(p)}(w)\), \(c=m-1\). Suppose \(y=\psi(v)\) is infinite, \(v=\varphi(v)\), and \(\varphi\) primitive on a finite alphabet. Each map is obtained by finitely many conjugacies from one whose nonempty images are \(u q_i\) with \(u,q_i\) palindromes and \(u\) common. A conjugacy uses a word \(t\) with \(f(i)t=tg(i)\) for all letters, in either direction.

Set \(M=\max_i|\varphi(i)|,\ Q=\max_i|\psi(i)|\). Choose \(s,r\) with \(|\psi\varphi^s(i)|\ge1,\ |\varphi^r(i)|\ge2\) for every letter (replace a singleton identity by doubling first). Every length \(N\ge1\) factor satisfies
\[
 |D(w)|\le 2Q+4cM(s+r\lceil\log_2 N\rceil)+c .
\]

## Why it works

**CHECKED.** At most \(c\) windows cross a cut. Each contributes at most one in absolute value. A word cyclically equivalent to its reversal keeps that property under each map, since \(f(W)u=u\,\mathrm{rev}(f(\mathrm{rev} W))\) before conjugation, and conjugating maps gives cyclically equivalent images. For a complete block \(T\), score \(Tt=t\,\mathrm{rev}(T)\) on both sides. The arbitrary \(D(t)\) cancels, leaving \(|D(T)|\le c\). Prefix or suffix descent pays at most \(2cM\) per level. At the indicated depth all blocks have length at least \(N\), so use two end pieces or a difference of two prefixes.

## Limits

Primitivity supplies uniform growth. **PROVED** example with images \(a\mapsto abaaca,b\mapsto ababba,c\mapsto accaca\) coded by \(a\mapsto0,b,c\mapsto1\). Reversal exchanges the coded \(b,c\) blocks and fixes the \(a\) blocks. For \(p=1011\), a positive-depth join contains 00 and contributes nothing. The \(b\) score starts at 1 and triples each level, contradicting the bound. I did not obtain the author's on-request Lean proof.

## Tried on

- **Yang–Mills (2026-12-28)** **ARGUED.** No direct use. Traces of individual SU(2) holonomies are invariant under inversion. An oriented word score needs a different observable.
