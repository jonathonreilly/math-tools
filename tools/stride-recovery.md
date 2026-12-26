---
name: Recovering lost precision in a digit recurrence
does: Compute residues after a digit-dependent power of a prime has been removed, with a fixed precision budget.
use_when: A stride update divides one matrix entry by a prime power but a second row and unit samples survive.
kind: algebraic
field: Arithmetic combinatorics
status: proved
checked: Interpolation, carry bound and suffix composition (Codex, by hand)
source: https://hexagonmath.org/2612.08282v1 Theorem 1 and §§3–4 pp. 3–5
found: 2026-12-26
---

## Statement

PROVED. Let $p$ be prime, $1\le e\le p$, $Q\in\mathbb Z[x]$, $c\in\mathbb Z$. Require integral $a_n$ with $a_{-1}=0,a_0=1$ and $(n+1)^ea_{n+1}=Q(n)a_n-cn^ea_{n-1}$ for $n\ge0$. Suppose $a_{p^s m}\equiv a_{p^{s-1}m}\pmod{p^s}$ for all $m\ge0,s\ge1$ and $a_j$ are units at $e$ different digits $j\in J$. Set
$$w_d=\min(\{e\}\cup\{v_p(a_{p^r(pj+d)}):j\in J,\ 0\le r<e\}).$$
Tile the base-$p$ expansion of $N$ with single digits costing $w_d$ and adjacent pairs costing $e$. For the minimum cost $W(N)$, $p^{W(N)}$ divides $a_N$ and the quotient modulo any fixed $p^k$ ($k\ge1$) is a finite automaton output.

## Why it works

Use a matrix $T_r(n)$ carrying $(a_{Pn},n^ea_{Pn-1})$ to $((n+1)^ea_{P(n+1)},a_{P(n+1)-1})$, $P=p^r$. Initially its rows are $(Q,-c),(1,0)$. Multiply $p$ steps at $t,t+1,\ldots$ inserting $\operatorname{diag}((t+i)^{-e},(t+i)^e)$ between steps. If the product has rows $(A,B),(C,D)$, the next stride has rows $(A/p^e,B),(C,p^eD)$ at $t=px$.

CHECKED. $A(px)$ is zero mod $p^e$ at $J$ by the recurrence and dilation. Terms of degree $\ge e$ vanish there coefficientwise modulo $p^e$ by scaling. Unit Vandermonde determinant forces the rest. At precision $K=k+e$ only the first $e$ coefficients after division need repair. Get $u_i=a_{pPi}$ by dilation once stable, or directly for the finite prefix. Starting from $v_0=0$, the intact second row recovers $v_{i+1}=a_{pP(i+1)-1}$ from $(u_i,i^ev_i)$. Solve the first row at $J$, subtract its known high terms, interpolate again. After the first stride degrees modulo $p^K$ are below $K+e$. Hence eventual periodicity of stride tables.

For prefix $n$ carry $t=W(n)-W(\lfloor n/p\rfloor)$, initially zero. Appending $d$ changes it to $\min(w_d,e-t)$. The partial stride of $d$ steps with first row divided by $(pn+d)^e$ for $d>0$ has first entry divisible by $p^{w_d}$ by the same unit tests. Thus normalizing the two input coordinates by $p^{W(n)},p^{W(\lfloor n/p\rfloor)}$ loses no further precision (the second input also acquires $p^e$). Store $n\bmod p^K$. Read from the right by storing the composite maps on these finite states and the suffix length modulo the eventual period after its preperiod.

## Limits

Translate the full reduced polynomial before truncating. No small state count follows. I did not verify the dilation examples in §§6–9.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No use seen. The Wilson integral supplies neither digit congruences nor a two-row integral recurrence.
