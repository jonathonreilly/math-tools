---
name: Uniform residues from random reciprocal sums
does: Controls divisibility of a rational sum with random prime denominators both below and above a polynomial modulus threshold.
use_when: The same random omissions must prevent many arithmetic coincidences and a fixed summand may already have a pole.
kind: concentration
field: Analytic number theory
status: proved
checked: CHECKED by Codex — nonprimitive frequencies, the four-denominator obstruction and the packing bound
source: https://github.com/Javilop/erdos-468-divisor-prefixes/blob/35347bc0ccf8836bb6eefadd0f86f46d423e640b/paper.pdf §2 Lemma 1 pp. 2–3, especially (5)
found: 2026-12-26
---

## Statement

PROVED in the paper's range. Let $y$ be sufficiently large, $L=\log y$, $y^{4/5}<K<y$, and take a set $S$ of $\asymp K/L$ primes in $(3K/5,7K/10]$. With independent fair bits $\epsilon_s$ and fixed rational $c$, put $U=c+\sum_{s\in S}\epsilon_s/s$. For a prime $q\notin S$ and $M=q^a$, $a\ge1$,
$$P(v_q(U)\ge a)\le
\begin{cases}M^{-1}+\exp(-c_0 K/L^5)&M\le y^8,\\
(1+|S|+\binom{|S|}2)^{-1}&M>y^8.\end{cases}$$
Here $v_q(0)=\infty$, $c_0>0$ depends on the size lower bound. Conditioning one prime to be omitted and deleting its bit also works.

## Why it works

If $v_q(c)<0$ the event is impossible. Otherwise for each $0<h<M$ the Fourier modulus is $\prod_s|\cos(\pi a_s/M)|$ for centered $a_s\equiv h/s$. A small representative $|a_s|<M/L^2$ implies $s\mid h+jM$ for $|j|\le1+K/L^2$. None of these integers vanishes and each has boundedly many such prime factors when $M\le y^8$. The remaining $\gg K/L$ factors each cost at most $e^{-2/L^4}$. Inversion gives the result even for $q\mid h$.

CHECKED. Two successes differing in at most four bits would, on clearing those denominators, give a nonzero multiple of $M$ of size at most $4K^3$. Nonzero follows by reducing modulo a changed prime. Thus for large moduli radius-two Hamming balls are disjoint.

## Limits

Uniform bounds for one modulus need a further summation argument for simultaneous control. The source uses a fixed multiple of every possible divisor sum. I did not audit all later collision estimates.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No use seen. The large-modulus case depends on the exact denominator of a nonzero small sum.
- Erdős 468 (2026-12-26) · PROVED use. Omit prime powers so each selectable prime contributes just its own reciprocal at all relevant cuts.
