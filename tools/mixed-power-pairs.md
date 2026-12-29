---
name: Extra sumset growth from opposite power pairs
does: Get twice the naive growth from a plus-minus pair of power variables over a prime power.
use_when: Unit power residues reduce injectively at the prime and their subgroup has odd order.
kind: counting
field: Additive number theory
status: proved
checked: CHECKED by Codex by checking the critical-pair descent, moment obstruction and unit digit lift.
source: https://doi.org/10.5281/zenodo.25652533 §§2–3, Lemmas 3–4, pp. 2–3
found: 2026-12-26
---

## Statement

**PROVED.** Fix $m\ge3$, odd prime $p$, $e=v_p(m)$, $N=p^{e+1}$ and $r=(p-1)/\gcd(m,p-1)$. Let $R$ be the $m$th powers modulo $N$, including zero. If $r\ge3$ is odd and $N\ge4r+1$, then $R-R$ contains at least $4r$ units. Thus $aR-bR$ for positive integers $a,b$, $k=a+b$, $q=\min(a,b)$ has size at least $\min(N,1+r(k+2q))$. Full coverage here implies full coverage at every power of this prime.

## Why it works

**CHECKED.** Write $R=\{0\}\cup H$. The cyclic subgroup $H$ has order $r$, prime to $p$, and distinct residues mod $p$. Nonzero differences are units in orbits of size $2r$ under $\pm H$. For $0\in B$ with all other elements units, $|A+B|\ge\min(N,|A|+|B|-1)$ for nonempty $A$. In the nonfull case pick $x\in A$ with $x+B\not\subset A$ (a nonzero member generates). Replace $A,B$ by $A\cup(x+B), B\cap(A-x)$ and induct on $|B|$.

To exclude the sole low orbit, equality for $A\subset R,B\subset-R$, sizes $a,b\ge2$, forces common-step progressions. A progression summand adds $\min(g,b-1)$ sites per gap of length $g$ in the other set after scaling, so equality leaves just one gap. Otherwise if a translate of $A$ by a nonzero difference overlaps in at least two points, apply the growth bound to its intersection and union with $A$, adding $B$. Their sizes after addition sum to at most $2|A+B|$ and the lower bounds are untruncated ($\le3r$). Equality for the smaller intersection gives induction. Swap roles if necessary. Without such overlap, for $3\le a\le b$ the union has size at least $ab-\binom a2>a+b-1$.

But $R$ has zero first and second moments by multiplication by a generator. For a progression of length $l=r+1$, step a unit, these force $N\mid l(l-1)(l+1)$ by centering. For $e=0$ all factors are below $p$, otherwise at most one factor is divisible by $p$ and none by $p^2$. Apply the growth bound to each pair and each leftover term. Every nonzero residue uses a unit, and zero uses opposite units. At level $j\ge e+1$ changing that base by $u p^{j-e}$ sets the next digit by binomial expansion.

## Limits

Even $r$ absorbs the sign in $H$. The two-adic lifting threshold is different. Larger global bounds in the paper also invoke positive-sum estimates that I did not verify.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No useful link to the SU(2) pressure seen. The amplification uses a cyclic residue group and counts support without weights.
- Waring's problem (2026-12-26) · ARGUED, open for related signed variants. This removes local obstructions only. It supplies no minor-arc bound.
