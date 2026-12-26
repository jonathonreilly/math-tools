---
name: Difference families with a coupled Frobenius action
does: Reduces exact difference coverage to one multiplicative transversal per additive difference.
use_when: A small untwisted difference family fails a quotient character test.
kind: construction
field: Combinatorial design theory
status: proved
checked: Codex checked the coset equivalence and the parity obstruction
source: https://hexagonmath.org/2612.08102v1 §§3–4, Construction A including the footnote
found: 2026-12-26
---

## Statement

**PROVED** in the order-three case. **CHECKED** general form. Let $G$ be finite abelian, $F$ an automorphism of order $r$, $w\in\mathbb F_q^\times$ of order $m$ divisible by $r$. Put $\Phi(g,x)=(Fg,wx)$ and $C=\langle w^r\rangle$. Choose a list of $k$-subsets of $G\times\mathbb F_q$, each with distinct field coordinates. Develop each through all $m$ powers of $\Phi$, counting repetitions. Ordered within-block differences cover every $(d,x)$ with $x\ne0$ exactly once iff for each $d\in G$ the second differences over that $d$ in the first $r$ powers meet each coset of $C$ once. Translating the resulting blocks covers every pair in different field fibres exactly once.

## Why it works

**CHECKED.** Write the exponent as $j+rt$. At fixed $j$ the first difference is constant and the second runs freely through a coset. A prescribed ordered pair then fixes its translation uniquely. In §4 take $G=\mathbb F_8^+\times C_3^2$, square the first coordinate, $q$ prime $7\bmod12$, $m=(q-1)/2$, $k=9$. Two seeds now need six cosets across six partial blocks. Untwisted, each nontrivial sign character of the eight-element quotient gives two odd sums whose squares total 18, hence both squares are 9. Parseval for one seed gives $\sum n_a^2=(81+7\cdot9)/8=18$ for fibre counts summing to 9, impossible modulo two.

## Limits

**ARGUED.** The reduction supplies neither seed existence nor automatic full orbit size. I did not replay the finite seed tables, the parallel classes or the separate short-orbit construction in §5.

## Tried on

- **Yang–Mills (2026-12-26), no use seen.** The two-element centre has no order-three automorphism. Counting twisted differences also says nothing about their Wilson weights.
- **Steiner spectrum for block size nine (2026-12-26), open search.** For another admissible prime test the first-coordinate multiplicities before attempting a six-colour lift.
