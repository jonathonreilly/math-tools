---
name: A trace bound along a path of projections
does: Propagate one Hilbert–Schmidt estimate or several weaker Schatten estimates into a bound on the sum of squared endpoint correlations.
use_when: Neighboring conditional redraws interact, distant ones commute, and an operator norm alone would miss multiplicities.
kind: decay-and-gaps
field: Operator theory and reversible Markov chains
status: conditional
checked: CHECKED by Codex by hand, including a sharp binary chain test, and by exact rational matrices on three paths. The trace extension is derived here. No Wilson estimate is assumed verified.
source: https://arxiv.org/pdf/2612.40929v1 §5 Theorem 5.1, pp. 16–17 for the row comparison only. See parabolic-angle. The trace extension and application are local.
found: 2026-12-26
---

## Statement

**CHECKED by hand.** Let $P_0,\ldots,P_m$ be orthogonal projections on a separable Hilbert space, $m\ge1$, with zero common kernel. Suppose nonneighbors commute. Assume the sums of the projections with either endpoint omitted and the full sum have closed range. This is automatic in finite dimension. Put
\[
 E_i=\bigcap_{a\ne i}\ker P_a,\quad \Pi_i=\operatorname{proj}_{E_i},\quad
 R_a=P_{a+1}P_a-F_a\quad(0\le a<m),
\]
where $F_a$ projects onto the common image of the two projections. Suppose $\|R_a\|\le c_a$ and the symmetric tridiagonal $C$ with diagonal one and neighboring entries $-c_a$ is positive definite.

Define a forward pass. For $f\in E_0$ solve
\[
 \sum_{a<m}P_ag=f-\Pi_m f,\qquad g\perp E_m.
\]
For $a<m$ let $W_a$ be the closed span of all $P_a g$ so obtained, and $W_m=P_m E_m$. Form $B_a=\operatorname{proj}_{W_{a+1}}R_a|_{W_a}$. Enlarging any of these subspaces for the norm estimates is safe. For any $2\le p_a\le\infty$ with $\sum 1/p_a=1/2$ put
\[
 H_{\to}=\frac{\prod_{a<m}\|B_a\|_{S_{p_a}}}{\det C_{[0,m-1]}} .
\]
Use operator norm at infinity. Define $H_{\leftarrow}$ by **reversing the entire path**, including the solve and the subspaces. Its denominator is $\det C_{[1,m]}$. For finite right-hand factors,
\[
 \boxed{\ \|\Pi_m\Pi_0\|_{\rm HS}^2\le H_{\to}H_{\leftarrow}.\ }
\]
In either pass one can spend a single Hilbert–Schmidt estimate and use the ordinary $c_a$ elsewhere. Alternatively take all exponents $2m$. The inputs need not have the same singular vectors.

## Why it works

**CHECKED.** For the endpoints $U_i=P_i|_{E_i}$ is an isomorphism onto its closed image. Indeed the full sum is bounded below by a positive constant and its quadratic form on $E_i$ is $\|P_i f\|^2$. Write $u=U_0 f$, $x_a=P_a g$ for $a<m$ and $x_m=U_m\Pi_m f$. Put $D_s=\det C_{[s,m-1]}$ and $D_m=1$.

For each suffix $s,\ldots,m-1$ pair the solve with $x_t$ in row $t$ of this suffix. For commuting pairs the cross term is a nonnegative square. For neighbors the common image gives the same kind of square and the residual costs at most $c_a\|x_a\|\|x_{a+1}\|$. At the left edge of the suffix keep the sharper bound $\|x_s\|\|B_{s-1}x_{s-1}\|$ for the residual. The original right side pairs to zero except at $t=0$, where it costs at most $\|u\|\|x_0\|$. After division by the row norms, with zero rows satisfying the inequality automatically, the suffix comparison matrix times the vector of norms is bounded above by its first coordinate vector times $\|u\|$ if $s=0$, or $\|B_{s-1}x_{s-1}\|$ otherwise. Its inverse is nonnegative by the geometric series for $I-C_{[s,m-1]}$ and has first diagonal entry $D_{s+1}/D_s$. Thus
\[
 \|x_s\|\le (D_{s+1}/D_s)
 \begin{cases}\|u\|&s=0,\\ \|B_{s-1}x_{s-1}\|&s>0.\end{cases}
\]
Pair the full solve with $-x_m$. The right side gives $\|x_m\|^2$ since $P_m f=0$. Every common image with an earlier projection is orthogonal to $x_m$ because $\Pi_m f$ is killed by every earlier projection. Only the last residual remains, so $\|x_m\|\le\|B_{m-1}x_{m-1}\|$.

The key is that **all these vectors depend linearly on the same input**. If $\|Xv\|\le b\|Yv\|$ for all $v$, the rule $Yv\mapsto Xv$ extends from the range by continuity and by zero on its orthogonal complement, with norm at most $b$. Consequently $A=U_m\Pi_m|_{E_0}U_0^{-1}$ factors through all $B_a$ in order, separated by bounded maps whose norm product is at most $1/D_0$. CITED Schatten Hölder gives $\|A\|_{\rm HS}\le H_{\to}$. The reverse map $A'$ satisfies the opposite estimate. Their product is similar to $\Pi_0\Pi_m|_{E_0}$, so cyclicity of the trace and Hilbert–Schmidt Cauchy–Schwarz give
\[
 \|\Pi_m\Pi_0\|_{\rm HS}^2
 =\operatorname{Tr}(A'A)\le\|A'\|_{\rm HS}\|A\|_{\rm HS}.
\]
No condition number of $U_i$ occurs. Applying only operator norms would recover the path case of [parabolic-angle](parabolic-angle.md) and would leave the trace uncontrolled.

**Three slices without the global solve.** For a Markov path $(X_0,X_1,X_2)$ with the redraw projections below, put $Q=I-P_0$ and $V=I-P_1$. For a centered endpoint input $f(X_0)$ let $z=f-E[f\mid X_2]$ and
\[
 a=\sum_{k\ge0}(VQV)^k z .
\]
On the image of $V$ orthogonal to functions of $X_2$, the norm of $VQV$ is at most $c_0^2$ by complementing both projections. Hence the tail starting at $k=N$ is bounded by $c_0^{2N}\|z\|/(1-c_0^2)$. The solution is $g=a+Qa$ since $P_0 g=a-Qa$ and $P_1 g=Qa-VQa$ sum to $z$. Both summands of $g$ are orthogonal to functions of $X_2$. This describes the forward spaces fiber by fiber with a common input $f$. An operator norm bound on the series tail alone gives no Schatten error bound.

## Limits

**CHECKED sharp test.** Take three stationary uniform signs with one-step correlation $0<r<1$ and kernel $(1+rxy)/2$. On centered path functions use $P_a=I-E[\cdot\mid\text{all coordinates except }a]$. The endpoint spaces consist of functions of their respective signs. Given the third sign, the first two have covariance $r(1-r^2)$ and variances $1-r^4,1-r^2$. Each remaining one-sign centered space on this fiber is a line, so the residual angle cosine is $c=r/\sqrt{1+r^2}$ on either edge. Complementing both projections preserves their nontrivial angles by the two-line decomposition. Each forward or reverse $W_a$ has dimension at most one. Hence $H_{\to},H_{\leftarrow}\le c^2/(1-c^2)=r^2$. The actual squared endpoint correlation is $r^4$.

**CHECKED independently in finite matrices.** The local script `work/path_test.py` constructs the whole path probability table, solves the two linear systems exactly with weighted projections and compares the bound with the trace of a power of the one-step matrix. For the two-edge binary chain at $r=3/4$ both sides are $81/256$. The two-edge three-state chain with rows $(5,3,2),(3,4,3),(2,3,5)$ divided by ten has left side $41/5000$ with strict inequality. The three-edge binary chain at $r=1/2$ gives $1/64$ with strict inequality.

For $n$ independent copies, updating the whole time slice, the conditional one-edge angle stays $c$ by the tensor product singular values. The squared Hilbert–Schmidt norm on centered endpoint functions is $(1+r^4)^n-1$ by expanding in sign products. The trace can therefore diverge at fixed comparison matrix. On continuous path spaces an uncompressed residual acting separately on each exterior configuration usually has infinite Hilbert–Schmidt norm. The compression or another bound retaining multiplicity is essential.

## Tried on

- **Yang–Mills (2026-12-26). CHECKED reduction, ARGUED application.** On each rectangle let $T$ be the positive spatial transfer operator with strictly positive continuous symmetric kernel, leading eigenvalue $\lambda_0$ and positive normalized eigenfunction $h$. For any time length $D\ge3$, use a stationary open chain of $m$ transitions with positive integer durations summing to $k=\lfloor D/2\rfloor$, transition operators $h^{-1}(T/\lambda_0)^d h$ for each duration $d$ and law $h^2$ times the base spatial measure. Work on centered functions. Use the redraw projections above. Distant redraws commute by conditional independence. At each fixed cutoff the joint density is bounded above and below relative to product measure by compactness and strict positivity. This gives closed range for each required sum by the product variance inequality on the updated coordinates and comparison of the squared distances to the same subspaces in the two measures. It also identifies $E_i$ with functions of the single retained slice. No uniform density comparison is used in the estimate.

  The endpoint conditional expectation is unitarily equivalent on the centered space to $(T/\lambda_0)^k$ off the leading eigenvector. Hence $\operatorname{Tr}(T/\lambda_0)^D-1\le\operatorname{Tr}(T/\lambda_0)^{2k}-1=\|\Pi_m\Pi_0\|_{\rm HS}^2$, with equality for even $D$, since every normalized eigenvalue lies in $[0,1]$. If $H_{\to}H_{\leftarrow}\le1/3000$ on each of the four rectangles at the same coupling then each rectangular log defect is at most $2\log(1+1/3000)\le2/3000$. The weights $8,4,2,1$ give $\Phi\le1/100$.

  First try three slices at equal durations when $4\mid D$. Check $c_0^2+c_1^2<1$ in the true conditional measure. If it holds, bound the singular values on the subspaces reached by the two solves, or on tractable superspaces. A large angle on a positive-measure exterior set or proliferation of nearly independent modes can defeat the test. The solve can itself be as hard as the original problem. No cutoff-uniform bound on these costs, nor a distinction from U(1), is proved here.
