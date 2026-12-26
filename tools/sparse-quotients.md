---
name: Multiplication from divisibility with sparse quotients
does: Define unrestricted multiplication by a fixed existential conjunction given ordinary divisibility and an unbounded sparse quotient relation.
use_when: Only linear terms and divisibility tests are allowed and one cannot name the quotient.
kind: logic
field: Definability in arithmetic
status: proved
checked: CHECKED by Codex for zero cases, dyadic bounds and the two-modulus step
source: https://arxiv.org/pdf/2612.41401 · §3.1 Lemmas 3.1–3.2, pp. 8–9
found: 2026-12-26
---

## Statement

**PROVED.** Work in the nonnegative integers with addition, order and constants zero and one. Suppose an infinite $\Lambda\subseteq\mathbb N$ has at most $B$ elements in each $[m,2m]$ for positive integer $m$, $B\ge1$. Let $D(a,b)$ mean $a>0$ and $b=aq$ for some $q\in\Lambda$. With $D$ and ordinary divisibility existentially definable by conjunctions, so is multiplication. Specifically define
$$S(x,k,y)=\bigwedge_{i=B}^{2B}D(x+i,y+ik).$$
This expresses $k\in\Lambda,\ y=xk$. Now $z=xy$ iff there exist $k,u$ with
$$x,y,z<k,\quad S(y,k,u),\quad (k+x)\mid(u+z),\quad(k+x+1)\mid(u+y+z).$$
Each $i$ is a fixed numeral.

## Why it works

**CHECKED.** If $y\ne xk$ the quotients $k+(y-xk)/(x+i)$ are distinct and positive, since $y=k=0$ would give equality. For $i\le j\le2i$ both numerator and denominator grow by factors between one and two, so all quotients lie between their minimum and twice that minimum. This contradicts sparsity. Conversely equality gives the prescribed quotient even for $x=0$. For the last test, $u=yk$ makes both consecutive moduli divide $z-xy$. Their product is larger than its absolute value. For the forward implication take any sufficiently large $k\in\Lambda$.

## Limits

A single value of $B$ is needed to write a finite formula. The second step needs arbitrarily large $k$. In the paper the Tribonacci sequence has $B=2$ since $s_{n+2}>2s_n$. **CITED** DPRM then imports all recursively enumerable relations. I did not rebuild DPRM.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No direct use. This does not imply undecidability of any specific lattice estimate.
- **ARGUED · Decidability of restricted word-equation fragments (2026-12-26).** Check simultaneous definability of ordinary and sparse divisibility in the same fragment and whether conjunction and projection preserve it.
