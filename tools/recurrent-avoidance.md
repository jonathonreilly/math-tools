---
name: Avoiding rational hyperplanes by recurrent integer tests
does: Construct an effectively approximable perfect set of uniformly well approximable vectors without testing irrational inequalities.
use_when: A limit could drift back onto an excluded rational hyperplane and the approximation exponents are computable reals.
kind: construction
field: Diophantine approximation
status: proved
checked: CHECKED the two explicit children, geometric tails, separation and integer contradiction by hand. Did not audit all constants for the high-dimensional regular subtree.
source: https://arxiv.org/pdf/2612.40027 §§2–3, (2.2)–(2.6), Lemma 3.1 and Propositions 3.2–3.3, pp. 3–6
found: 2026-12-26
---

## Statement

PROVED. Let $d\ge2$, $w_j>0$, $\sum w_j=1$, and choose integer $M$ with $M(1-\max w_j)>2$. Use a root $p/q$ with $q\ge1024d(4d+4)^d$ and $1\le p_j\le q/4$. Enumerate all integer affine forms with nonzero linear part by nondecreasing height, **including multiples**, so coefficients at stage $i\ge1$ have size at most $i$. Put $\eta_i=1+\lfloor\log_2(i+1)\rfloor$.

Keep every child $z/s$ with $2q\le s\le q^M$, avoiding form $i$ and satisfying
$$|z_j/s-p_j/q|\le(2\eta_i q R_j(s))^{-1}.$$
For $n$ the binary length of $s$, take rational $w_j\le u\le w_j+1/(2n)$ and $R_j(s)=2^{\lceil nu\rceil+2}$. Retain denominators unreduced. The limit set is compact, perfect and totally disconnected. Every limit $x$ avoids all rational affine hyperplanes and for consecutive path denominators $q_i\le Q<q_{i+1}$ satisfies
$$\max_j Q^{w_j}\|q_ix_j\|_{\mathbb R/\mathbb Z}\le1/\eta_i.$$
Computable weights give rational finite levels at Hausdorff error $\le\sqrt d/(2^{i-1}q_1)$, with auxiliary choices fixed once. The root here need only satisfy the stated size bounds for these conclusions.

## Why it works

CHECKED. $s^{w_j}\le R_j(s)\le64s^{w_j}$. Two guaranteed children have $s=q^M$ and $z=q^{M-1}p+(1,b,\ldots,b^{d-1})$ with $b=i+2,i+3$. Since $q\ge1024d(i+3)^d$ by doubling, the displacement fits. The form's new numerator modulo $q^{M-1}$ is a nonzero polynomial value of smaller magnitude, by leading-term dominance. The tail from stage $i$ in coordinate $j$ is bounded by $1/(\eta_i q_i^{1+w_j})$ by geometric summation. For the displayed bound use the first step separately and the tail from the child. The two children differ by $1/s$ in coordinate two and their tails together are smaller.

If an integer form vanished at the limit, its numerator on the centers would be an integer tending to zero, hence eventually zero. Later occurrences of its multiples forbid this. Finite branching gives compactness, repeated splits give perfection, and irrational coordinate projections rule out nontrivial connected subsets.

## Limits

Guaranteed splitting alone gives no positive Hausdorff dimension. The paper uses a specially seeded subtree, primitive lattice counts and anisotropic ball bounds for that.

## Tried on

- Yang–Mills (2026-12-26). No use seen. The good meshes and couplings are prescribed by a construction, with no free Diophantine perturbation.
