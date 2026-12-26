---
name: Area with multiplicity for a correspondence exponent
does: Bound mean logarithmic expansion below by half the log degree ratio and compute it from two critical divisors.
use_when: Many inverse histories overlap in the plane and counting distinct endpoints loses multiplicity.
kind: bound
field: Complex dynamics
status: proved
checked: CHECKED by scan author by the area formula with multiplicity, critical factorization and the monomial test.
source: https://arxiv.org/pdf/2612.40415v1 §5.3 pp. 33–35, §§6.1 and 6.3 pp. 39–40, 43–45, Theorem 6.7 and Proposition 6.9
found: 2026-12-26
---

## Statement

PROVED. Let $P,Q$ be monic complex polynomials with $1\le d_2=\deg P<d_1=\deg Q$. On paths $P(z_{j+1})=Q(z_j)$ use the paper's harmonic probability, equivalently the stationary inverse process with equally weighted roots of $Q(z_j)=P(z_{j+1})$ counted with multiplicities and the non-atomic equilibrium marginal $\mu$ obtained by normalized backward iteration from a generic point. Set $G_0(x)=\int\log|x-z|\,d\mu(z)$. Then
\[
 E\log|Q'(z_0)/P'(z_1)|=\log(d_1/d_2)
 +\sum_{Q'(c)=0}G_0(c)-\sum_{P'(b)=0}G_0(b)
 \ge\tfrac12\log(d_1/d_2)
\]
with zeros repeated by multiplicity.

## Why it works

PROVED. The projected escape rate has Laplacian $\mu$ in logarithmic normalization and tends to $\log|x|$ up to $o(1)$ at infinity. This fixes its harmonic ambiguity. Factor both derivatives and use stationarity. For positivity take a disk avoiding a sufficiently long finite critical orbit list. Lemma 5.3 supplies at least $d_1^n/2$ inverse sections. On a smaller region of positive measure each has mass $\mu(U')/d_1^n$. Ergodicity puts a point with endpoint derivative at least $e^{-n(\lambda+\epsilon)}$ on at least $d_1^n/4$ sections for large $n$, where $\lambda$ is the mean above.

CHECKED. Submean on a fixed radius $r$ around those points gives total area at least $\pi r^2 d_1^n e^{-2n(\lambda+\epsilon)}/4$. For almost every backward endpoint there are at most $d_2^n$ forward histories, including multiplicity within each projected map. All endpoints stay in a fixed compact set. Change of variables bounds total area by $C d_2^n$, giving the result. For $P=w^{d_2},Q=z^{d_1}$ the circle has potential zero at zero and the derivative modulus is $d_1/d_2$.

## Limits

A section remembers the path. Its endpoint map need not be univalent (Remark 5.2). One must count preimages within that map as well. The harmonic measure construction, branch existence and mixing were not independently proved. Arbitrary invariant atomic measures are excluded.

## Tried on

- Yang–Mills (2026-12-26), ARGUED. No direct use. Blocking has continuous fibers and no identified ratio of two finite degrees.
