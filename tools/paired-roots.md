---
name: Pairing exact roots before modular reduction
does: Recover a second-order divisibility test and the next coefficient from two integral roots in one residue class.
use_when: Reflection gives a second terminating evaluation congruent to the first.
kind: algebraic
field: Binomial supercongruences
status: proved
checked: Monic division and leading coefficient by hand (Codex)
source: https://hexagonmath.org/2612.08051v1 §1 and Lemma 5.1, pp. 2 and 7–8
found: 2026-12-26
---

## Statement

PROVED. For an odd prime $p$, $a\in\mathbb Z_{(p)}$ and least residue $r\in[0,p-1]$, let
\[
 F(X)=\sum_{k=0}^{p-1}\binom{2k}k\binom Xk\binom{-1-X}k4^{-k}.
\]
For even $r$, $F(a)$ is a unit. For odd $r$ put $u=(a-r)/p$, $h=(p-1)/2$. Then
\[
 F(a)\equiv p^2 u(u+1)(h!)^{-2}
 \prod_{\substack{1\le j<p,\ j\ {\rm odd}\\j\ne r}}(r-j)^2 \pmod {p^3}.
\]

## Why it works

PROVED. At integers $0\le j<p$, termination gives the square of the Legendre polynomial $P_j(0)$ with $P_j(1)=1$. To obtain it, square the Legendre equation solution as a function of $z=1-x^2$. Its square has initial coefficient one and successive ratios $(k-j)(k+j+1)(k+1/2)/(k+1)^3$. Odd evaluations vanish and even ones are units.

CHECKED. Reflection $X\mapsto-1-X$ gives exact roots $r$ and $r-p$ for every odd $r$. Divide out both monic linear factors before reducing. The second still divides the quotient since their difference is nonzero in the domain. Modulo $p$, terms above $h$ vanish and the leading coefficient is $(h!)^{-2}$ since $\binom{p-1}h\equiv(-1)^h$ and $4^h\equiv1$. The paired roots exhaust that degree. Evaluating the divided polynomial modulo $p$ yields the formula.

## Limits

A repeated root only after reduction does not suffice. Adding the constant $p$ preserves the reduced polynomial but destroys the lift. I did not check the paper's separate weighted products.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No direct use. An exact reflection symmetry does not imply two exact partition-function zeros or an integral congruence structure.
