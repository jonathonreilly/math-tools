---
name: A trace bound from products of three distinct projections
does: Bound a positive trace by distinct projection products or split it exactly at the third residual projection.
use_when: Many choices of a separating grid are available and no single grid controls all low-energy vectors.
kind: decay-and-gaps
field: Spectral localization and transfer operators
status: conditional
checked: CHECKED by Codex by hand, Lean 4.36.0 for the scalar reduction and stopped sum, and exact noncommuting matrix tests.
source: https://doi.org/10.5281/zenodo.25650531 §3, grid argument (3.5), p. 6, inspiration for the trace extension
found: 2026-12-26
---

## Statement

**PROVED in the paper** for the grid step. For $q$ orthogonal projections $P_i$ (each self-adjoint and idempotent, no mutual orthogonality required) on a Hilbert space, let $A=q^{-1}\sum P_i$. If $\|P_{i_1}\cdots P_{i_k}f\|\le\epsilon\|f\|$ for all distinct indices, $1\le k\le q$, then
$$
q^{-1}\sum_i\|P_if\|^2\le\left(\epsilon+\binom{k}{2}/q\right)^{1/k}\|f\|^2 .
$$
Expand $A^k$, bound repeated indices by collisions, then use the spectral measure of $A$. The Ising paper obtains the distinct-index premise from a CITED energy localization estimate.

**CHECKED extension here.** For **any** positive trace-class $\sigma$, let $t=\mathrm{Tr}\,\sigma$ and
$$
a=\mathrm{Tr}\,\sigma(I-A),\qquad
b=\mathbb E_{\rm distinct}\mathrm{Tr}\,\sigma W^*W,\quad W=P_{i_1}\cdots P_{i_k}.
$$
Use uniform ordered sampling without replacement. With $p=(q)_k/q^k$ (falling factorial), one has
$$
t\le b+\frac{2k}{p}a .
$$
In particular for $q=12,k=3$ the coefficient is $432/55<8$. This trace estimate and the application below are my deductions, absent from the source.

**CHECKED exact alternative.** For $q\ge3$ let $V=\sqrt{\sigma}$ in the Hilbert–Schmidt space or use any $V$ with $VV^*=\sigma$. In a fixed order split each current vector $v$ into $E_i v$ and $P_i v$, $E_i=I-P_i$. End a branch immediately upon its third $P$, or when the list is exhausted. Sum the squared norms of the leaves with fewer than three residuals into $L$, and of those with three into $H$. Then $t=L+H$ with $1+q+\binom q2+\binom q3$ leaves. The terms reaching the third residual include the intervening $E$ factors. They are different from the terms in $b$.

## Why it works

**CHECKED.** Spectral calculus for $0\le A\le I$ gives $t-ka\le\mathrm{Tr}\,\sigma A^k$ by $x^k\ge1-k(1-x)$. Expand with replacement. Repeated words cost at most $t$ by contraction. For distinct words use $2\Re W\le I+W^*W$ from $(I-W)^*(I-W)\ge0$. Thus
$$
t-ka\le (1-p)t+p(t+b)/2 .
$$
No individual signed word has to be positive. This proof also works for noncommuting projections and includes all multiplicities.

**CHECKED.** The exact alternative uses only $\|E_iv\|^2+\|P_iv\|^2=\|v\|^2$ at a split. With noncommuting operators the two totals can change with the order. Fixing the first three residual positions specifies a stopped leaf, irrespective of how many tests remain.

**CHECKED implementation on independent interiors.** Take a square-integrable Hilbert-valued function $F$ of a separator $S$ and $q$ blocks independent conditional on $S$. Set $t=\mathbb E\|F\|^2$. Let $E_i$ integrate block $i$ conditional on $S$ and all other blocks, and $P_i=I-E_i$. These projections commute by conditional independence. Put $c_A=\mathbb E\|\mathbb E[F\mid S,(X_i)_{i\in A}]\|^2$. Then
$$
L=\sum_{i<j} c_{\{i,j\}}-(q-2)\sum_i c_{\{i\}}+\binom{q-1}{2}c_\varnothing,
\qquad
H=\sum_{i<j<k}\left\|P_iP_jP_k\!\!\prod_{\substack{h<k\\ h\ne i,j}}\!\!E_h F\right\|_2^2 .
$$
Indeed a complete split has orthogonal components indexed by their residual sets $B$. Each $c_A$ sums precisely the energies for $B\subseteq A$. The formula counts each component of size zero, one or two once. For $H$ assign each larger set to its first three indices. This avoids multiplying its energy by $\binom{|B|}{3}$. For upper bounds one may use $L\le\sum_{i<j}c_{\{i,j\}}$ or drop the earlier $E$ factors in $H$, at the cost of that overcount.

## Limits

**CHECKED.** Both $a$ and $b$ are at most $t$ by contraction. Thus $\max(a,b)\le t\le b+8a$ for the indicated triples. The alternative is an exact partition of the same difficulty. Small $q$ compared with $k^2$ makes $1/p$ expensive. The source's localization relies on a pre-existing spectral separation. I did not establish any such separation for Wilson theory.

## Tried on

- **Yang–Mills (2026-12-26) · CHECKED conditional reduction, open estimates.** For a rectangular torus, let $T$ be positive semidefinite with $0<\mathrm{Tr}\,T^D<\infty$. Set $\rho=T^D/\mathrm{Tr}\,T^D$. On two copies take $\sigma=Q(\rho\otimes\rho)Q$ with $Q=(I-\mathrm{swap})/2$. Then $2t=1-\mathrm{Tr}\,\rho^2$. The vacuum paired with itself contributes nothing. On the antisymmetric space use $P_i=I-(J_i\otimes J_i)$ for twelve single-slice projections $J_i$, each orthogonal, with no relation assumed between them. In a kernel model put $w(x)=\int|\sqrt\rho(x,y)|^2d\mu(y)$, where the square root is an operator. For $w>0$ almost everywhere one can transport conditional expectation given links outside collar $i$ from $L^2(w\,d\mu)$ by the unitary $f\mapsto\sqrt w f$. Use the full slice or verify that the projections preserve the chosen space.
- **CHECKED.** The first input averages $\tfrac12[(\mathrm{Tr}\,C_i)^2-\mathrm{Tr}\,C_i^2]$ where $C_i=J_i\rho J_i$. The second averages squared Hilbert–Schmidt norms $\|W(\sqrt\rho\otimes\sqrt\rho)Q\|_{\rm HS}^2$. If $a\le1/49152$ and $b\le1/6144$, or if $L,H\le1/6144$, then $t\le1/3072$ and $-\log(1-2t)\le 2t/(1-2t)\le1/1535$. Apply separately before each successive axis doubling at the same coupling. With $Z_j$ for $j$ doubled axes, $2\log Z_j-\log Z_{j+1}=-\log\mathrm{Tr}\,\rho_j^2$ under the transfer identification. Weighted by $8,4,2,1$ the sum is bounded by $15/1535<1/100$. This suffices only on the calibrated family when both tests persist. There is no claim of a weaker entrance.
- **CHECKED conditional realization.** For real kernels let $r_x=\sqrt\rho(x,\cdot)/\sqrt{w(x)}$. Draw two independent periodic configurations whose slice law is $w\,d\mu$. For their slices $x,y$ put $F=(r_x\otimes r_y-r_y\otimes r_x)/2$. The row norms equal one and the mean squared inner product is $\mathrm{Tr}\,\rho^2$, so $\mathbb E\|F\|^2=t$. Split the links of the **full lattices** in both copies into paired interiors and a separator with no plaquette meeting different interiors. Pinning the separator makes the interiors conditionally independent by factorization of the Wilson density. This gives the commuting version above. Independence on a slice after integrating out the other times cannot be assumed. A separator that reveals too much already fails when $c_\varnothing>1/6144$. Checking this first can save the other tests.
- **CHECKED two-function rejection test.** Take real orthonormal $f_0,f_1$ in $L^2(w\,d\mu)$ visible on the slice portion of the separator plus at most two interiors $A$. Put $B_{ij}=\langle\sqrt w f_i,\rho\sqrt w f_j\rangle$. Then $\det B\le c_A\le L$. Project $F$ onto the unit function $(f_0(x)f_1(y)-f_1(x)f_0(y))/\sqrt2$. Its coefficient is the antisymmetric tensor of the two vectors $\int f_i r_x w\,d\mu$ divided by $\sqrt2$, whose squared norm is the Gram determinant. Try a constant and a standardized plaquette or winding loop. A determinant above $1/6144$ rejects this split at this budget, without estimating any triple. It does not disprove the original box inequality.
- **CHECKED falsifiers.** On twelve uniform signs let $J_i$ average away sign $i$. Give orthonormal vectors $1,\chi$ spectral weights $1-u,u$, $0<u<1/2$. Then $t=u(1-u)$. For $\chi=x_1$ the sole occupied antisymmetric direction survives one residual projection, giving $a=11t/12,b=0,L=t,H=0$. For $\chi=\prod x_i$ it survives every residual, giving $a=0,b=t,L=0,H=t$. Thus neither test suffices alone. Bounds that work identically on the massless Abelian control would need rechecking. No non-Abelian gain has been shown.
- **CHECKED scope.** [Lean](../work/Checks.lean) and [log](../work/lean-4.log) check the cubic scalar minorant, word-count inequality given the two moment bounds, threshold, rectangle and four-axis arithmetic. Operator steps and logarithms are by hand. [Exact tests](../work/check_words.py) and [output](../work/words.log) include noncommuting rank-two projections and compare full tensors with exterior minors. Tests are diagnostic only.
- **CHECKED scope.** [Stopped sum](../work/Stopped.lean) and [log](../work/stopped-1.log) prove the recursion for arbitrary maps satisfying the local mass identity and the final threshold. [Exact tests](../work/check_stop.py) and [output](../work/stop-test.log) compare early stopping with full splitting in two noncommuting orders, and check the pair formula against a separate Walsh expansion on five signs.
