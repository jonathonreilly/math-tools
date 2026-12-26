---
name: A simultaneous rank test for a curve and its twist
does: Keep a rank-one congruent-number curve at rank one across a quadratic extension of a real field.
use_when: The base has one dyadic prime and odd narrow class number, with few primes over the twisting factors.
kind: algebraic
field: Arithmetic of elliptic curves
status: proved
checked: Codex by hand, the dyadic borderline case and odd-prime exclusions
source: https://hexagonmath.org/2612.08135v1 §2 rank lemma and following twist argument
found: 2026-12-26
---

## Statement

PROVED. Let $K$ be totally real of odd degree and odd narrow class number, with 2 inert. Let $P$ be a squarefree product, possibly empty, of primes $p\equiv5\bmod8$ with $(p/p')=1$ for distinct factors. Assume a single place of $K$ above each divisor prime of $3P$. For $E_n:y^2=x^3-n^2x$, the ranks over $K$ of $E_6,E_{2P}$ are respectively 1 and 0. Both $K(\sqrt{\pm3P})$ therefore preserve rank one for $E_6$.

## Why it works

PROVED using CITED full two-descent on $(x,x-n)$. Each factor of $x(x-n)(x+n)$ has even valuations off $2n$. Strip rational primes using odd ramification there and squares using odd class number. The unit for $x+n$ is totally positive. For $x$ it is a square up to sign modulo 4, hence globally up to sign by the narrow class obstruction to a quadratic extension unramified at all finite primes.

CHECKED. If $v_2(x)<1$ use $(y/x)^2=x(1-(n/x)^2)$, and above 1 use $(y/n)^2=-x(1-(x/n)^2)$. At equality $x=2z,n=2d$, the orders of $z\pm d$ have odd sum. Both are positive with minimum 1, so $z=\pm d\bmod4$. Normalize the first class positive and dyadically even by two-torsion. For 6 the possible pairs are $(1,1),(1,3),(3,2),(3,6)$. The third would make $x/3$ a square reducing to 2 at 3. Thus the subgroup has at most two elements. The rational point $(12,36)$ has nonintegral double and infinite order by Nagell–Lutz.

For $2P$, odd representatives are 1 modulo 4, excluding the negative dyadic case. At $p\mid P$, $v(x)\ge v(p)$ forces either $(x-n)/p$ or $x/p$ to be a square unit modulo the place but to reduce to $\pm2P/p$, a nonsquare by the symbol conditions and odd residue degree. Below $v(p)$ all three valuations agree and must be even. Only the trivial pair survives. The twist parameter gives $E_{18P}\cong E_{2P}$.

## Limits

The two-descent and class field inputs are CITED. I did not rebuild them, the narrow class calculation for real cyclotomic layers, or the Diophantine transfer. Rank equality alone need not give equality of point groups.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No use seen. The finite-dimensional eigenspace here is arithmetic and detects rank only.
