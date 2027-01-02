---
name: Induction on the number of exceptional scales
does: Charges a fixed factor per exceptional dyadic band without a bound on the last bad scale.
use_when: A theorem bounds the number of obstructions but cannot locate them and each obstructed region contains a smaller test.
kind: multiscale
field: Diophantine approximation
status: proved
checked: CHECKED by Codex — threshold margin, overlap 18, geometric charging and the distinction between count and location
source: https://github.com/Javilop/erdos-1146-digit-changes/blob/838096717f84f80472f8470f37ebc675e400031f/paper.pdf §§2–4, Lemmas 3–6, pp. 2–6
found: 2026-12-26
---

## Statement

PROVED, using a CITED quantitative Subspace Theorem. For integers $p\ge32,H\ge1$, $K\ge2^{p^2}$, $\theta=\log_2 3$ and odd positive integer $a$, let $F_p(H,a)$ count $(h,j)$ with $1\le h\le H$, $0\le j<\lceil512pH/\theta\rceil$, $\|a3^j/2^h\|_{\mathbb R/\mathbb Z}\ge1/24$. There is a common set of at most $\exp(O_p(K\log K))$ marked powers of two, with effective implied constant, such that, for $B(H)$ the number through $H$,
$$H^{2-\epsilon}\le(2^{100}p^8)^{1+B(H)}F_p(H,a),\qquad \epsilon=(1+32/p)/\log_2K.$$
The common set works simultaneously for every multiplier and height.

## Why it works

For each nearest-integer approximation within $1/4$ form $\xi=m2^h/3^j$ once. Let $u$ be its numerator's binary valuation capped at $H$, $3^v$ its reduced denominator (use $H,0$ for zero), and $C=\log_2(4|a-\xi|)$. Draw the right triangle $x\ge-u,y\ge v\theta,x+y\le-C$ of side $r=u-v\theta-C$. Uniqueness gives disjoint interiors. Missing tests cover little area outside them.

A scale $R\ge1$ is bad if on a vertical line avoiding vertices, triangles with sides in $[R/K,R]$ and sections of length at least $r/p$ have a subcollection of span $W\le(p+1)R$ with $\sum r>W+2R$. Mark $b=2^j,j\ge0$ when $[b,2Kb]$ meets any bad scale. [4] bounds possible subspaces for rooted differences of the $\xi$. In a fixed relation, two terms must tie at the least 3-adic order. Their fixed coefficient valuation difference times $\theta$ lies between $R/(pK)$ and $(p+1)R$. Thus only $O_p(\log K)$ bands per pair are lost even without knowing coefficients.

The integrated good-scale inequality (Lemma 4) charges $100H^{2-\epsilon}$ to $4F_p$ plus small and marked triangle areas weighted by $r^{-\epsilon}$. A mark above $H/(4096p^2)$ and at most $H$ allows immediate restriction to $b/2$. For a lower marked band $b\ge4096p$ use $s=\lfloor b/(4096p)\rfloor$. Away from the left and top boundary strips by $b$, shift to $(u+i,v+\ell)$ with odd multiplier $\xi3^v/2^u$. CHECKED. The perturbation is below $1/(24\cdot2^i)$, the minimum margin because $3\nmid 2^i$. A parent pair has at most 18 preimages by packing disjoint triangles of area $\ge b^2/2$ into a square of side $3b$. Thus each band costs at most $72 b^{2-\epsilon}F_p(H,a)/\min_m F_p(s,m)$ over positive odd $m$. Induct using $B(s)+1\le B(b)$ and sum a geometric series over distinct ranks $B(b)$.

## Limits

Boundary strips cost at most $3200pHb^{1-\epsilon}$ per lower band and sum to at most $4H^{2-\epsilon}$. Small sides below $4096p$ use the perimeter estimate $\sum r\le H+F_p$. I did not audit the external theorem's height constants. The loss is useful only if the number of marks is controlled uniformly or grows slowly enough.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Open, worth trying only with a uniform count. In a blocking argument charge a failure to a potential drop and restart on a smaller box in the same class. First test whether the potential has bounded total variation on the whole cutoff sequence and whether the restarted couplings are admissible. A fixed loss on each of order log(1/a) levels fails. No such count for Wilson theory was found.
- Erdős 1146 (2026-12-26) · ARGUED, open beyond the paper. A gain vanishing with prefix length does not bound the infimum over all prefixes away from the original density.
