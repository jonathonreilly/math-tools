---
name: Counting irreducible signed tests through one coordinate
does: Reduce all ternary support tests to a family with a local count independent of the ambient dimension.
use_when: A union bound over cuts loses volume and the error allowance comes from a coercive quadratic form.
kind: counting
field: Probabilistic combinatorics
status: proved
checked: Codex rederived the segment estimate and an explicit entropy constant
source: https://hexagonmath.org/2612.05935v1 §§9.1–9.2, Lemma 9.1 and (12), pp. 17–19
found: 2026-12-22
---

## Statement

PROVED. Let $I$ be finite and $Q$ a real quadratic form satisfying $2x_i^2\le Q(x)$ for every $i$ and $\delta\|x\|_2^2\le Q(x)\le C\|x\|_2^2$, $0<\delta\le1$. Call nonzero ternary $x\in\{0,\pm1\}^I$ irreducible if every partition of its support into $r+1\ge2$ nonempty pieces with restrictions $w_j$ has $\sum Q(w_j)\ge Q(x)+r$. For fixed $i_0$ and $K\ge2$, the number $N$ of such vectors with $x_{i_0}\ne0,\ Q(x)\le K$ is at most $\exp(O_C(K\log(2/\delta)))$. For any additive-on-disjoint-support test $Z$, checking $|Z(x)|\le\eta(Q(x)-1)$ on all irreducibles suffices for all nonzero ternary vectors, $\eta\ge0$.

## Why it works

Split recursively along a violating partition. The one-unit reserve pays the extra parts. For counting, take a uniform member of the nonempty family. Expose the anchor first, then query the coordinate with greatest conditional nonzero probability $q$, predicting the nearest ternary value to its mean. The mean starts at zero by sign symmetry. For increments $h$ of the conditional mean, $E\sum Q(h)=EQ(x)$, also at bounded stopping times. A mistake spends at least $1/2$.

CHECKED. For $p\le\delta/4$ cut the exposure into segments just before each step with $q\le p$. For segment restriction $w$ and total increment $h$, $w\cdot h\ge(1-p)\|w\|^2$. Hence $E\sum\|w-h\|^2\le2pK/\delta$. Each rare mistake starts a nonempty segment beyond the first. Irreducibility and Cauchy–Schwarz bound their expected number by $2K\sqrt{2Cp/\delta}+2CpK/\delta$.

Code the three replies with weights $1,\delta q,\delta q$ favoring the prediction. Since $E\sum q\le K/\delta$, summing rare costs at $p=2^{-j}\delta/4$ gives explicitly
$$
\log N\le K\left(2+2\log(4/\delta^2)+(\log2)\left[\sqrt{2C}/(1-2^{-1/2})+C\right]\right).
$$

PROVED construction in (12). Let $\Delta_i f=f(a_i)-f(b_i)$ for pairs in a finite vertex set $B$. Given linear $R$, nonnegative quadratic energy $\mathcal E$ and $\tau\ge0$ such that $(\Delta_i Rf)^2\le\tau\mathcal E(f)$, take $\delta\le w_i\le1$ and
$$
 Q(u)=\sum_i w_i u_i^2+
 32\min_f\{\tau\mathcal E(f)+\|f-Rf\|_2^2+\|u-\Delta f\|_2^2\}.
$$
The minimum is a squared projection distance. Setting $f=0$ gives $C=33$. Split $u_i$ into the residual $u_i-\Delta_i f$, the two endpoint errors and $\Delta_i Rf$. Its square is at most eight times the braces by Cauchy–Schwarz, including coincident endpoints.

## Limits

The pieces need not remain cuts. Extend Q and the test to arbitrary ternary vectors before splitting. The count fixes an anchor. A global union bound can still cost the number of anchors. I did not verify the whole Hamilton construction.

## Tried on

- Yang–Mills mass gap (2026-12-22) · ARGUED. Open. Represent a seam change by ternary switches, penalizing distance to compatible gradients as in (12). First test a flat winding vector for uniform coercivity and check additivity of the response. A vanishing lower constant or mixed cumulants without an error allowance invalidate this reduction.
- Lovász Hamilton path conjecture (2026-12-22) · ARGUED. The paper uses simultaneous tests for large degree. For bounded degree compare local failure rates with the entropy exponent before trying its selection scheme.
