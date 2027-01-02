---
name: A small auxiliary factor for differencing mixed reciprocal phases
does: Gets cancellation with arbitrary separated weights by isolating one factor small enough that two copies still leave a short period.
use_when: Two modular inverses combine to a modulus larger than the summation length but a shared factor can be removed by translation.
kind: bound
field: Analytic number theory
status: proved
checked: CHECKED by Codex — unaligned case of Lemma 4 including the normalized finite bound, fourth moment and variation cost
source: https://github.com/Javilop/erdos-461-smooth-components/blob/d4b1bb10960098d1da6fcfa34a0e5416cbfc2b04/paper.pdf §§3–4, (2)–(5) pp. 3–5, the unaligned case of Lemma 4
found: 2026-12-26
---

## Statement

PROVED in the indicated regime. CHECKED quantitative version. Let $U,V\ge2$, $b$ a positive integer, $q>2V$ prime coprime to $b$ and $\mathcal V\subset(V,2V]$ primes coprime to $bc$ for some integer $c$. Let $N$ be real, $1\le z<V$ an integer, and $2\le L\le\min(V,U/b)$ integral. Take complex weights $|A_u|,|B_v|\le1$, $e(x)=e^{2\pi ix}$, and
$$
S=\sum_{v\in\mathcal V}\sum_{\substack{U<u\le2U\\(u,bqv)=1}}
 A_u B_v\,e\left(\frac{zN}{bquv}-\frac{zc\bar u}{bqv}\right),
$$
where the inner sum is over integers and $\bar u$ denotes the inverse modulo $bqv$. Put $H=z|N|/(bqUV)$. Then
$$
\frac{|S|^2}{(UV)^2}\ll
\frac1V+\left[\frac1L+(1+H)\left(V^{-1/4}+\frac{qV^2}{U}\right)\right]^{1/2}.
$$

## Why it works

Schwarz in $u$ removes $A_u$. The diagonal costs $O(1/V)$. For $v\ne w$ the phase difference is $zN(w-v)/(bPu)+D\bar u/(bP)$, $P=qvw$, $D=zc(v-w)$. Split the inverse term by the Chinese remainder theorem and extend the factors by zero on nonunits. One factor has period $b$. Average the sum over translations $bh$, $0\le h<L$, then apply Schwarz over a support of length at most $2U+1$. Squared normalized size is bounded up to constants by $1/L$ plus the maximum normalized correlation of the remaining factors at $bh$, $1\le h<L$.

CHECKED. The remaining inverse correlation has period $P$. Modulo $v$, neither $D$ nor $bh$ vanishes. With $d=bh$, the substitution $x=u/(u+d)$ changes $(u+d)^{-1}-u^{-1}$ into $(2-x-x^{-1})/d$ in this field. Thus a complete local sum is $O(v^{3/4})$. Indeed for $K(a,b')=\sum_{x\ne0} e((ax+b'x^{-1})/v)$ the sum of $|K|^4$ over both frequencies is at most $3v^4$. Orthogonality fixes the sum of a pair and the sum of its inverses. Nonzero sum fixes the product, while zero sum gives at most $(v-1)^2$ quadruples. Rescaling makes $v-1$ equal sums when $ab'\ne0$. The missing $x=1$ costs at most one.

Use trivial bounds on the other factors. Complete periods and the leftover interval thus cost $O(U V^{-1/4}+P)$ on any subinterval. The two ordinary reciprocal phases have variation $O(H)$ there, so partial summation gives the display. The saving comes from $P\le4qV^2$. A single large varying prime in place of $qv$ would be squared in the off-diagonal period.

## Limits

If $c$ vanishes modulo every auxiliary prime, this local saving disappears. Large $H$ can absorb it. The paper uses separate derivative and Ramanujan-sum arguments in other regimes. I did not audit all those uniform estimates.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct use seen. The proof needs an exact finite period after one difference, with a nonzero local frequency.
- Erdős 461 (2026-12-26) · PROVED use. In the small-height regime set $c=a-bn$ and seek enough auxiliary primes not dividing $c$. If their reciprocal mass disappears the paper instead uses [two-residue-law](two-residue-law.md).
