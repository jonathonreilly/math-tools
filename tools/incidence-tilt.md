---
name: Vertex sign tilts for incidence defects
does: Converts a multiplicative comparison on a small grid into an exponential moment bound for every incidence mismatch.
use_when: A positive generating function approximates matchings but may use repeated edges and arbitrary degrees.
kind: concentration
field: Monotone arithmetic circuits
status: proved
checked: Codex checked the moment, tail and fixed-partition resampling argument
source: https://hexagonmath.org/2612.07592v2 §3, sign test and one fixed partition per product
found: 2026-12-26
---

## Statement

**PROVED.** On a finite $r$-uniform hypergraph ($r\ge2$), let $P,F$ be nonzero polynomials in edge variables with nonnegative coefficients. $P$ is supported on matchings missing at most $b$ vertices. Give each monomial of $F$ probability equal to its coefficient divided by $F(\mathbf1)$. For exponent vector $a$, put $u_v(a)=\sum_{e\ni v}a_e$ and $D(a)=\sum_v|u_v(a)-1|$. Suppose $F(\mathbf1)\ge P(\mathbf1)/K$ and $F(x)\le KP(x)$ at every $x_e=\exp((h/r)\sum_{v\in e}\sigma_v)$ for vertex signs $\sigma_v=\pm1$, $0<h\le1,K\ge1$. Then for $c=\cosh(h/r)$,
$$\mathbb E c^D\le K^2c^b,\qquad \Pr(D\ge b+t)\le K^2c^{-t},\qquad \mathbb E D\le b+6r^2h^{-2}\log K.$$

**PROVED** companion. If a product of $j\ge1$ nonnegative nonzero homogeneous factors of degrees at most $m\ge1$ has $\Pr(D>d)\le1/(10(j+1))$ for $d\ge0$, some fixed partition into sets of size at most $rm$ has at most $(2j+1)d$ crossing edges counted with multiplicity with probability at least $9/10$.

## Why it works

**CHECKED.** Multiply by $\exp(-(h/r)\sum_v\sigma_v)$ and average independent fair signs. Each term gives $\prod_v\cosh((h/r)(u_v-1))\ge c^D$ by the addition formula. Matching terms cost at most $c^b$. Use Markov, Jensen and $\log\cosh z\ge z^2/3$ for $0\le z\le1$.

Draw independent factor tuples $A,B$. Each replacement $A_k\leftarrow B_k$ has the same product law. By a union bound and Markov there exists a good reference $A$ with conditional probability at least $9/10$ that all single replacements are good. Assign each covered vertex to one incident reference factor and leave uncovered ones as singletons. At most $d$ reference incidences lie outside their assigned part. On good replacements each factor incidence vector changes in $\ell^1$ by at most $2d$. Charge a crossing edge to one outside incidence.

## Limits

**ARGUED.** Signed coefficients defeat the first comparison and dependence between factors defeats the second. The fixed partition need not work for a mixture. The full critical threshold and matching upper formulas were not verified.

## Tried on

- **Yang–Mills (2026-12-26), failed for raw parity counts.** A centre parity constraint at a link allows even multiplicities of arbitrary size. The monomials $1$ and $x^{2m}$ have identical parity but arbitrarily different tilt cost. One would first need a positive expansion and a different reference than unit occupancy.
