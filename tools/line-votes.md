---
name: Transporting a state by nearly unanimous line votes
does: Simulate an oblivious branching program by XOR and majority with a worst-case dissent bound at each vote on valid encodings.
use_when: One needs a local certificate of agreement at every nonlinear gate and can afford a low-degree table.
kind: construction
field: Combinatorics of computation
status: proved
checked: Codex checked the indicator invariant and exact gate count by hand
source: Note 000070 [Definition 6.1 and Lemma 6.2, pp. 11–12](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000070-pke-from-worst-case-sparse-lpn/pke-from-worst-case-sparse-lpn.pdf)
found: 2026-12-22
---

## Statement

**PROVED.** Let $K$ be a field of $Q$ elements, $2\le r\le Q/2$, $\ell\ge1$. Place $n\le r^\ell$ input bits at distinct points of $H^\ell$, $H\subset K$, $|H|=r$, fill unused positions with zeros and interpolate $P$ of individual degrees $<r$. Encode by all bits $[P(a)=\alpha]$, $a\in K^\ell,\alpha\in K$.

For a program with $\Omega$ states, fixed start and accepting set, and $\Lambda$ transitions depending on the state and one bit at a position fixed for each step, let $Z$ be its answer. XOR gates (including the empty sum) and exactly $\Lambda\Omega\ell Q^{\ell-1+2r}$ majority gates of fan-in $Q$ suffice to output every $Z[P(a)=\alpha]$. On every valid encoding fewer than $r$ votes dissent at each gate.

## Why it works

Maintain all $[\mathrm{state}=\pi][P(a)=\alpha]$. To read position $p$, let $a^{(i)}$ replace the first $i$ coordinates of $a$ by those of $p$. Carry along one extra indicator $[P(a^{(i)})=\alpha']$, initially just checking equality to $\alpha$. On each line $L(t)$ in direction $i$, enumerate pairs of univariate polynomials $f,g$ of degree $<r$. Vote over $t$ using the previous triple indicators with labels $f(t),g(t)$. The true pair is $P(L(t)),P(L(t)^{(i-1)})$.

**CHECKED.** The correct pair and state win unanimously. A wrong pair agrees at most $r-1$ times by the root bound on one differing polynomial. XOR the winners satisfying $f(a_i)=\alpha$ and $g(p_i)=\alpha'$ to advance the extra indicator. At $i=\ell$ the second value is the input bit. XOR the disjoint cases producing each next state. Count $Q^{\ell-1}$ lines per direction and $Q^{2r}$ pairs per line.

## Limits

The large fan-in and enumeration cost are real. Dissent on valid encodings gives no guarantee for an arbitrary corrupted table. No source formalization replayed.

## Tried on

- **Yang–Mills (2026-12-22) — ARGUED, no use seen.** There is no finite-field low-degree promise on boundary amplitudes. Even an exact circuit evaluation would leave the positive physical scale estimate missing.
