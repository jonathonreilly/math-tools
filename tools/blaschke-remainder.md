---
name: Signed Blaschke remainders
does: Separates a Taylor error into an explicit signed zero contribution and a geometric tail.
use_when: Log partition functions have nearby zeros but many cancelling Taylor coefficients.
kind: comparison
field: Complex analysis and lattice gauge theory
status: proved
checked: Codex checked the factorization, indexing and rescaled SU(2) tail by hand. No proof replay.
source: https://github.com/arivero/ym-gap/blob/f22d2270e150788236c7bc8b822091e933574414/notes/cube-zeros.md §§2–4
found: 2026-12-26
---

## Statement

**PROVED.** Let $F$ be analytic in the unit disk, $F(0)=1$, $F>0$ on $[0,t]$ and $\log|F|\le A$. For $0<t<r<1$ and integer $k\ge0$ let $P_k$ be the real Taylor polynomial of $\log|F|$ on the real axis at zero. Set $H_k(v)=\log|1-v|+\operatorname{Re}\sum_{j=1}^k v^j/j$. Then
$$
 \left|\log F(t)-P_k(t)-\sum_{|\zeta|<r}\big[H_k(t/\zeta)-H_k(t\bar\zeta/r^2)\big]\right|
 \le 2A\frac{(t/r)^{k+1}}{1-t/r},
$$
where the zeros are counted with multiplicity.

## Why it works

**CHECKED.** Divide out the radius-$r$ Blaschke factors, each unimodular on the boundary. The quotient is zero-free inside, with log modulus at zero nonnegative and real part of its log at most $A$. Carathéodory controls the tail. The two terms per zero are the exact numerator and reflected denominator remainders.

## Limits

**CHECKED.** This does not sum a Taylor series through a singularity. The terms can be enormous with opposite signs. A triangle inequality may waste all the information.

## Tried on

- Yang–Mills mass gap (2026-12-26). **ARGUED · open.** With $\beta=-b\log(1-z)$ the SU(2) defect $16\log F_n-\log F_{2n}$ has zero polynomial through $n-1$. Choosing $t=1-c\log n/n,r=1-\log n/n$ for $c>6$ and bounded $b$ leaves $O(n^{6-c}/\log n)$ besides the signed sum. Reject an absolute majorant as soon as its cost exceeds the target.
