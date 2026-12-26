---
name: Trace bound from a two-copy comparison
does: Turn a rank-one loss and a comparison with two copies of the same operator into an excited trace bound without assuming a gap.
use_when: A gradient or splitting map retains all but one direction and produces two smaller factors with a summable cost.
kind: decay-and-gaps
field: Spectral theory and lattice field theory
status: conditional
checked: Reader derived the comparison and examples by hand. Lean 4.37.1 checked the scalar induction, constants and four-axis arithmetic only.
source: https://arxiv.org/pdf/2612.40824 §4 pp. 12–14 for inspiration only. The paper does not state this trace test.
found: 2026-12-26
---

## Statement

CHECKED by hand, conditional on the operator comparison below. Let $A\ge0$ be compact on a separable Hilbert space $\mathcal H$ with $\|A\|=1$. List its eigenvalues $1=p_0\ge p_1\ge\cdots$ including multiplicity and pad by zeros. Take $B\ge0$ trace class on $\mathcal K$ with $b=\mathrm{Tr}\,B$. Let $J:\mathcal H\to\mathcal K\otimes\mathcal H\otimes\mathcal H$ be a partial isometry whose kernel has dimension at most one. Suppose, in form order,
$$JAJ^*\le B\otimes A\otimes A+R,\qquad R\ge0,\qquad \mathrm{Tr}\,R=r<\infty.$$
For any $\varepsilon\ge0$ satisfying $r+b(1+\varepsilon)^2\le\varepsilon$ one has
$$\mathrm{Tr}\,A-1\le\varepsilon.$$
In particular $3003(r+b)\le1$ suffices for $\varepsilon=1/3000$. No trace bound on $A$ is needed in advance. One can take $R$ to be the positive part of the operator difference if it has the required trace.

## Why it works

CHECKED. Write $x_n=\sum_{i=1}^n p_i$. By min–max the compression to the initial space of $J$ has its first $n+1$ eigenvalues summing to at least $x_{n+1}$. This uses only codimension one, so $J$ need not kill the true top vector. By the variational formula for eigenvalue sums, the error contributes at most $r$. In the other term every eigenvalue is $b_\alpha p_i p_j$ for an eigenvalue $b_\alpha$ of $B$. For the largest $n+1$ products one may restrict to $i,j\le n$. Any omitted product is dominated by $n+1$ retained products at its own $\alpha$, using $j=0$ and $i=0,\ldots,n$. Hence
$$x_{n+1}\le r+b(1+x_n)^2,\qquad x_0=0.$$
Induct before taking the limit. Applying the quadratic inequality only to the full trace would allow a spurious large branch. More generally it suffices to establish this prefix bound directly.

CHECKED example. On the basis of finite ordered full binary trees, including the single leaf, put $A_{tt}=b^{m(t)}$ for $0<b<1/4$ with $m$ counting internal nodes. Send each nonleaf to its ordered subtrees and annihilate the leaf. This realizes equality with scalar $B=b$ and zero error. Truncating by tree height iterates $z\mapsto1+bz^2$ from one, so the trace is the smaller fixed point. The barrier is sharp here.

## Limits

CHECKED. A lower bound on a generator by a scalar alone cannot play the role of $B$. With $N$ channels of equal attenuation $c$ the cost is $Nc$. Even $A=\mathrm{diag}(1,c,\ldots,c)$ has excess $Nc$. Nor can one exponentiate a noncommuting form inequality in operator order. Use min–max instead if a generator comparison is available. Choosing $B=0$ and charging the entire compression to $R$ merely repackages the original problem.

[Lean source](../work/2026-12-25/b11/Trace.lean) and passing log check the abstract ordered-ring prefix induction, convenient threshold and linear combination. Operator interlacing, product ordering, limits, logarithms and all physical inputs are outside that check.

## Tried on

- Yang–Mills (2026-12-26), ARGUED, open. For the four rectangles with $j=0,1,2,3$ spatial sides doubled and the other spatial sides $D$, use $A_j=T_j^D/\|T_j\|^D$ for the positive physical transfer. If the test passes on each, the cost $q_j=2\log\mathrm{Tr}\,A_j-\log\mathrm{Tr}\,A_j^2$ is at most $2/3000$. With $Z_j$ the partition mass with $j$ doubled directions, $q_j=2\log Z_j-\log Z_{j+1}$, so $8q_0+4q_1+2q_2+q_3\le1/100$. This calculation is conditional on the rectangular trace identities at one common coupling.
- First test an isometric split on a gauge-invariant spin-network basis at the first occupied block, carrying the cut representation and intertwiner in $\mathcal K$. Check whether the two pieces actually meet the same Gauss law as the children. Open ends generally violate it. Even after repair, a separate positive cost bounded below per lattice site makes $b$ grow like the number of sites. A candidate needs physical-scale channels and a bound on the positive residual including off-diagonal terms. The algebra works for U(1) too. No nonabelian estimate, uniform comparison or Yang–Mills progress is claimed.
