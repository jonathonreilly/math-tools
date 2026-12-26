---
name: Cancelling Fourier overlap against spectral growth
does: Uses one overlap count to pay both a normalization cost and a loss in the number of new near-trivial frequencies.
use_when: Multiplying positive kernels tightens phases but many translates of a spectral ball can overlap.
kind: bound
field: Harmonic analysis
status: proved
checked: Codex checked the convolution and counting inequalities by hand. The compact-group extension is separate. Lean checks its integer packing argument from character identities.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Almost-everywhere-Fourier-convergence-in-L-log-L-September-23-2026/paper.pdf §5.1 and §5.4, spectral update, packing pair
found: 2026-12-26
---

## Statement

**PROVED** mechanism, **CHECKED** finite form. On the circle with probability Haar measure let $A,S$ be finite nonnegative combinations of $1-\cos(2\pi sy)$, $s\in\mathbb Z$. Write
\[
 q_A(u)=\widehat{e^{-A}}(u),\quad F(A)=-\log q_A(0),\quad
 \Delta_A(u)^2=2(1-q_A(u)/q_A(0)),\quad B_A(r)=\{\Delta_A\le r\}.
\]
Take $0\le r,s_0<\sqrt2$, $r+s_0<\sqrt2$, $U=B_A(r)$ and nonempty $V\subset B_S(s_0)$. Set $L=(U-U)\cap(V-V)$, and assume $q_A(l)\ge a q_A(0)$, $q_S(l)\ge b q_S(0)$ on $L$, $a,b>0$. Then
\[
 F(A+S)-\log|B_{A+S}(r+s_0)|
 \le F(A)-\log |U|+F(S)-\log |V|-\log(ab).
\]
For $r,s_0<1/\sqrt2$ take $a=1-2r^2,b=1-2s_0^2$. The potential is bounded below by $\log(1-r^2/2)$ at radius $r$.

## Why it works

The exponential has nonnegative summable Fourier coefficients of sum one. For the normalized density $e^{-A}/q_A(0)$, differentiating a cosine moment in a coefficient gives a cosine covariance. In two independent copies substitute $(x+z,x-z)$ for the angles, preserving Haar. Each cosine difference becomes a product of sines. Expanding the joint exponential in products of cosines gives a sum of squares with positive weights (**CITED** Ginibre method, **PROVED** here). Thus distances decrease on adding forms. The normalized $L^2$ triangle inequality gives $U+V\subset B_{A+S}(r+s_0)$.

Convolution gives $q_{A+S}(0)\ge ab|L|q_A(0)q_S(0)$. Each sum has at most $|L|$ representations by comparison with a fixed one, so $|U+V|\ge |U||V|/|L|$. Multiplication cancels the overlap. The lower bound follows by summing coefficients on the ball.

### If some labels leave the ball

**CHECKED** extension by Codex. The source proves the circle argument above. Here is a version without monotonicity. Use probability Haar measure on a compact group. Take continuous nonnegative central $f,g$ normalized to one at identity, with absolutely convergent nonnegative character coefficients. Put $Z_f=\int f>0$, $s_i(f)=\int f\overline{\chi_i}/(Z_f d_i)$ for irreducible characters of dimensions $d_i$. Define $\Delta_f(i)^2=2(1-s_i(f))$ and $B_f(r)=\{\Delta_f\le r\}$. Use the same definitions for $g,fg$. Write $W(U)=\sum_{i\in U}d_i^2$ and $U*V$ for the union of tensor product supports. The bar on a set denotes duals.

For nonempty $U\subset B_f(r),V\subset B_g(r)$ with $0<r<\sqrt2/6$, let $L=(U*\bar U)\cap(V*\bar V)$ and
\[
 \tau=\frac{Z_{fg}}{Z_f Z_g W(L)}.
\]
If $\tau\le1+r^2$, then
\[
 W(B_{fg}(6r))W(L)\ge\tfrac{16}{81}W(U)W(V),\qquad
 Z_{fg} W(B_{fg}(6r))\ge\tfrac{16}{81}\tau Z_f W(U)Z_g W(V).
\]
Also $\tau\ge(1-2r^2)^2$. This is an explicit sufficient condition, with no assumption that labels move monotonically.

To verify it, put $P_U=\sum_{i\in U}d_i\chi_i$, $u=W(U)$, $v=W(V)$ and let $c_k$ be the coefficients of $P_UP_V$. Evaluation at the identity gives probability weights $\pi_k=d_k c_k/(uv)$. By character orthogonality
\[
 \sum c_k^2=\int |P_U|^2 |P_V|^2\le uv W(L).
\]
Indeed the coefficient at $l$ of $|P_U|^2$ is at most $d_lu$. For each $i$ the multiplicity of $l$ in $i\otimes\bar j$ equals the multiplicity of $j$ in $\bar l\otimes i$, so summing against $d_j$ costs at most $d_l d_i$. Only common labels contribute.

For any irreducible and any unit vector, $\Delta_f$ is its root mean square displacement under the probability $f/Z_f$, by centrality. Splitting the tensor displacement into two terms and using Minkowski gives $\Delta_f(k)\le\Delta_f(i)+\Delta_f(j)$ on constituents of $i\otimes j$. Duals have the same value. On $L$ both distances are at most $2r$, giving the lower bound on $\tau$ by orthogonality.

On $l\in L$ the coefficient of $fP_U$ is at least $Z_f u d_l(1-9r^2/2)$. Expand $\int f\chi_i\overline{\chi_l}$ using the constituents of $i\otimes\bar l$, each of distance at most $3r$. Sum over $i$ with weights $d_i$. The same estimate holds for $gP_V$ on $\bar L=L$. All remaining coefficients are nonnegative. Pair the two expansions to get
\[
 \sum_k \pi_k s_k(fg)
 =\frac{\int(fP_U)(gP_V)}{uv Z_{fg}}
 \ge\frac{(1-9r^2/2)^2}{\tau}\ge1-10r^2 .
\]
Outside $H=B_{fg}(6r)$ the deficit exceeds $18r^2$. Thus $\pi(H)\ge4/9$. Cauchy–Schwarz restricted to $H$ gives $(uv\pi(H))^2\le W(H)\sum c_k^2$, as required. The argument gives a factor $\pi(H)^2$ for any retained set.

## Limits

Positivity alone does not imply the covariance assertion. Pointwise order of functions cannot replace adding a form. To iterate one must budget radius growth and exhibit extra separated translates to obtain any strict decrease. I did not check all steps of the Fourier convergence proof.

The extension loses a factor $16/81$ and multiplies the radius by six. It requires an upper estimate on $\tau$ or a direct retained-mass bound. For independent kernels on disjoint coordinates $\tau=1$, but the conclusion alone gives no strict gain and repeated use can exhaust the allowed radius.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, open for a restricted kernel.** Replace cardinality by sums of squared representation dimensions for central kernels. See the [fusion test](../coverage/openai.md). A scalar trace bound loses multiplicities. First check centrality and positivity after the actual seam integration. Arbitrary trace powers already violate the cosine covariance rule. The overlap cancellation also holds in the abelian case, so it cannot supply the required selective decrease.

