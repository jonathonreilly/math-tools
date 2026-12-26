---
name: Irrationally interleaved exposures for affine covers
does: Control every short cover of a random residual plane even under an exponential tilt of the deletion law.
use_when: Two types of multiplicities are confounded in a one-parameter exposure and the witness count costs a power of q per line.
kind: counting
field: Finite geometry
status: proved
checked: Codex checked the exponent separation, the incidence identities and the cancellation of the witness count by hand.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Balanced-Counterexamples-to-Rysers-Conjecture-at-Prime-Orders-September-27-2026/paper.pdf §3, profile counting lemma and robust deletion theorem
found: 2026-12-26
---

## Statement

PROVED. Let $q$ tend to infinity through prime powers. In $\mathbb F_q^2$ let $U$ choose independently in each direction a uniform set of $k$ distinct lines, with $k\ge1$ fixed. Under any law $Q(D)\le e^{Kq}U(D)$ for every deletion set $D$, fixed $K\ge0$, write $R$ for the points missed by $D$. Then

1. The empirical distribution of deletion multiplicities converges in probability in total variation to Poisson($k$).
2. For fixed $\lambda>0$ the number of lines outside $D$ with $\big||R\cap\ell|/q-e^{-k}\big|\ge\lambda$ is $o_{\mathbb P}(q)$.
3. For each fixed $\delta>0$, with probability tending to one every family $C$ of at most $q$ lines outside $D$ covering $R$ misses fewer than $\delta q^2$ points of the plane.

PROVED. The counting criterion behind these statements applies to any classes of disjoint pairs $D,C$ with $D$ as above and $m=|C|$ zero or between $aq$ and $q$, fixed $a>0$. Form the joint frequency array $P_{ij}$ of the two multiplicities on the plane and $X^\ell$ on line $\ell$. Pass to any simultaneous subsequential limits of $P$, $m/q\to c$, and the two measures $\nu_T=q^{-1}\sum_{\ell\in T}\delta_{X^\ell}$ for $T=D,C$. Call a profile invisible if it equals $P$ shifted up one unit in the index of its type, with zeros inserted. If in every such limit the sum of visible masses exceeds $c$, then under $U$ the probability of admitting any witness in the class is at most $\exp(-bq\log q)$ for some $b>0$ and large $q$.

## Why it works

PROVED. Randomly permute each type independently. Interleave by decreasing remaining fractions $z,z^{\sqrt2}$ respectively, sorting the corresponding $z$ values. At parameter $z$ the limiting untouched fraction is $\sum P_{ij}z^{i+\sqrt2 j}$. On the next line use its own array and subtract one from its own multiplicity. Sampling without replacement gives these limits by truncation, with conditional variance $O(1/q)$ by swaps. The mean of $i+j$ is bounded even on one line, giving compactness. 

CHECKED. With $z=e^{-s}$ distinct exponents are locally finite. Divide the difference by its first nonzero exponential and let $s\to\infty$. Absolute summability makes the limit nonzero. Thus an analytic difference for a visible profile vanishes on a null set. Compactness gives a fixed cutoff away from $z=0$ and a positive deviation threshold for which a positive fraction of orders have $m+\Omega(q)$ exceptional steps.

PROVED. Now sample $D,C$ independently and uniformly, allowing overlap. Given the past, a particular next line costs $O(q^{-2})$ above the parameter threshold. For the untouched point set $A$, double counting gives
$$
\sum_\ell (|\ell\cap A|-|A|/q)^2=q|A|-|A|^2/q.
$$
Only $O(q)$ lines can deviate by a fixed fraction of $q$. Multiply conditional bounds and sum over step subsets. The cost $q^{-m-\Omega(q)}e^{O(q)}$ absorbs both $\binom{q(q+1)}m\le q^me^{O(q)}$ and the tilt.

CHECKED. Incidences give $\int x_{ij}d\nu_D=iP_{ij}$ and the analogous $jP_{ij}$ for $C$. Total invisibility of $D$ forces $iP_{ij}=kP_{i-1,j}$, hence Poisson independent of $j$. With $C$ empty this forces (1). For (2) take a linear subset of deviating lines of the same sign. All are visible by (1), and the factorization would force their average occupancy to be $e^{-k}$. For (3), restrict to the typical conclusions of (1) and (2). Covering forces $P_{00}=0$ and $ce^{-k}=\sum_j jP_{0j}\ge e^{-k}$, so $c=1$ and $P_{01}=e^{-k}$. Almost every cover profile has $x_{01}=e^{-k}$, hence is visible. Total deletion invisibility would force $j=1$ everywhere, contradicting the missed fraction.

## Limits

PROVED. The rate criterion concerns a fixed forbidden class. The successive typical restrictions use slowly vanishing tolerances. No explicit rate for those tolerances follows. CITED. Converting near coverage to a large pencil here uses Szőnyi–Weiner over prime fields. I did not verify that external theorem.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct use seen. A defect-set analogy needs a conditional second moment for arbitrary exposed sets and a gain per exposure that pays for every shape. The Wilson measure supplies neither input in this argument.
