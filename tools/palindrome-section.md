---
name: Palindrome closure of a two-letter return map
does: Calculate exact orbit lengths by closing a larger class of words under taking sections of the square.
use_when: A prefix flips, and its first return induces a different action on the suffix.
kind: rigidity
field: Symbolic dynamics
status: proved
checked: Codex derived the inverse sections and return word by hand, no replay of the cited Lean project
source: https://hexagonmath.org/2612.08381v1 Theorem 3, Lemmas 4–5, pp. 2–3, formalization described on p. 4
found: 2026-12-26
---

## Statement

PROVED. Let $m=\pm1$ and $n$ be even. On strings over these two letters write $\bar x$ for the other letter. Recursively let integer generator $c$ act by $c(xt)=\bar x\, C_x^c(t)$, where $C_x$ is the generator indexed by $x$ on the shorter strings and the empty string is fixed. Compose signed generators left to right. For any even-length palindrome $q$ of signed generators, $j\ge1$, the orbit of $(my)^{j-1}m$ under the word $m q$ has period $2^j$, where $y=m$ for $m=1$ and $y=n$ otherwise.

## Why it works

CHECKED. The inverse acts on $xt$ with suffix power $C_{\bar x}^{-c}$. The section $S_x$ records suffix actions while the leading letter alternates. Reversing an even word reverses its section and changes the starting letter, while odd length preserves the starting letter. Put $p=S_n(q)$. The section of $(mq)^2$ at $m$ is $m^m W$ with $W=p\,n^m\,p^{\rm rev}$, exponents here denoting formal powers. It has even length so fixes $y$. The section at $y$ of its first signed letter is $m$, leaving $q'=S_{\bar y}(W)$. Since $W$ is odd palindromic and its odd-valued letters are paired, $q'$ is even palindromic. Thus deleting the fixed pair $my$ gives the same problem with $q'$. Every return requires an even number of steps, giving the factor two, starting with the one-letter flip.

## Limits

Keep formal letters before simplifying. The parity of a generator index and the sign of its exponent play different roles. The authors' Lean check is CITED only.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use. Exact return of a prefix does not imply a contraction.
- Kolakoski letter frequencies (2026-12-26) — ARGUED, possible use in organizing finite orbits. A period supplies no discrepancy estimate. Test whether signed letter sums cancel under the same return.
