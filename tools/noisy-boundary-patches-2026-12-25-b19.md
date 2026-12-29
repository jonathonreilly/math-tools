---
name: Boundary prediction by covariance deficits on omitted directions
does: Turn an entrywise posterior bound into curvature on a subspace and an error bound for prediction from block averages.
use_when: The conditioned covariance varies with rough data and is bounded only entry by entry.
kind: local-to-global
field: Constructive field theory
status: proved
checked: CHECKED the block constant and a Wilson link example by hand, and the signed pair and triangle algebra in Lean (assistant)
source: https://mathpreprints.org/PDZFK.HPTZD/v1.pdf §10.3, Proposition 10.2 and Lemma 10.3, pp. 45–46 · Prior library source at https://mathpreprints.org/BKLBZ.GBSDP/ v1 §4 Lemma 4.3 and Proposition 4.1 proof pp. 10–12 especially (4.8)
found: 2026-12-26
---

## Statement

PROVED. On a finite space with masses $w_i>0$, use $\langle f,g\rangle=\sum w_i f_i g_i$ and kernel action $(Cu)_i=\sum_jw_j C_{ij}u_j$. Suppose symmetric kernels satisfy $0\le C_{ij}\le G_{ij}$ and $\sum_j w_jG_{ij}\le\chi$. For $\kappa>0$,
$$\langle u,(\kappa I-\kappa^2 C)u\rangle\ge(\kappa-\kappa^2\chi)\|u\|^2+
\frac{\kappa^2}{4}\sum_{ij}w_iw_jG_{ij}(u_i-u_j)^2.$$
If the weighted sum of $u$ vanishes on each block $B$ of a partition and $G_{ij}\ge g_B\ge0$ within it, add $\kappa^2\min_B[g_B w(B)]/2$ to the scalar lower bound.

CHECKED signed extension here. With $|C_{ij}|\le G_{ij}$ instead, put $s_{ij}=\operatorname{sign} C_{ij}$, choosing $+1$ at zero. Replace $G_{ij}(u_i-u_j)^2$ by $(G_{ij}+|C_{ij}|)(u_i-s_{ij}u_j)^2$ in the displayed inequality. With unit weights, if disjoint triples cover the sites and on each triangle the sign product is negative and $G_{ij}+|C_{ij}|\ge a$ along all edges, the scalar bound gains $\kappa^2a/2$ on **all** vectors.

**Earlier prediction result with nonnegative entries.** **PROVED** for the quartic field via the following finite estimate. Let \(X\) be a real vector on a finite weighted set with masses \(m_i>0\) and weighted \(L^2\) norm. Observe \(Y_i=X_i+N_i\) with independent Gaussian noises of variance \(1/(km_i)\), independent of \(X\). Suppose \(f(X)\) is square integrable and each posterior given \(Y=y\) is associated, with entrywise covariance \(0\le C_y(i,j)\le G(i,j)\) for symmetric \(G\). Suppose \(|\partial_i f|\le m_i g_i\), \(g_i\ge0\). Assume
\[
 \max_i\sum_j m_j G(i,j)\le k^{-1}(1+Ck^{-1/2}),\quad
 G(i,j)\ge ck\text{ within each patch},\quad
 m(B)\ge b/k^2
\]
for a partition into patches, \(b,c>0\). Let \(\Pi\) average within patches. For \(k\) large enough that \(C/\sqrt k\le\min(1,cb/4)\),
\[
 \mathbb E|f(X)-\mathbb E[f(X)\mid\Pi X]|^2\le (2+16/(cb))\|g\|^2/k .
\]

## Why it works

CHECKED. With $D=G-C$, the exact remainder after subtracting $\kappa I-\kappa^2\operatorname{diag}(G1)$ is $\kappa^2/2$ times the weighted pair sum of $C_{ij}(u_i-u_j)^2+D_{ij}(u_i^2+u_j^2)$. The second bracket pays half a squared difference. Within a block the unweighted-kernel pair sum is $2w(B)\sum_B w_i u_i^2$. In the paper $C$ is the posterior covariance given $Y=X+\kappa^{-1/2}\xi$ with standard Gaussian noise in the weighted inner product (coordinate variances $1/w_i$). Differentiation gives exactly this negative log-density Hessian for $Y$. Positive curvature on fibers of block averages permits conditional Brascamp–Lieb.

CHECKED. In the signed case take $c=|C_{ij}|$, $g=G_{ij}$, $x=u_i$, $y=s_{ij}u_j$. Twice the pair cost equals $(g+c)(x-y)^2+(g-c)(x+y)^2$. On a triangle of negative product change vertex signs to make every edge negative. The three unordered squares then sum to $x^2+y^2+z^2+(x+y+z)^2$. The ordered sum counts each twice. See signedCost and triangleCost in work/Trace.lean.

**Earlier prediction result with nonnegative entries.** **CHECKED.** In weighted coordinates the negative log density Hessian is \(kI-k^2 C_y\), with kernels integrated against the masses. Expand its form in differences. The row deficit costs at most \(C\sqrt k\|v\|^2\). Replace \(C_y\) by \(G\) in the difference term at half strength since \(2(v_i^2+v_j^2)\ge(v_i-v_j)^2\) and the spare diagonal contains the row sums of \(G-C_y\). This leaves \(k^2/4\) times the double integral of \(G(i,j)(v_i-v_j)^2\). On \(\ker\Pi\) it contributes at least \(cbk\|v\|^2/2\).

Association applied to \(\sum m_i g_i X_i\pm f\) yields posterior variance \(\le2\|g\|^2/k\) and predictor gradient bounded in norm by \(k\|Gg\|\le2\|g\|\). **CITED** Brascamp–Lieb on each affine fiber bounds the remaining variance by \(16\|g\|^2/(cbk)\). Predicting from exact patch means can only improve the error of the noisy means, by averaging out their independent noise.

## Limits

CITED in the paper. The pointwise comparison depends on ferromagnetic inequalities. I did not verify its continuum estimates. CHECKED sharp failure under absolute majorization. With unit weights take $G$ all ones, $C=vv^T$ and $v=(1,-1)$. Then $C$ is positive semidefinite but on $v$ the scalar lower bound is exact, leaving nothing for differences.

**Earlier prediction result with nonnegative entries.** The row sum needs the leading constant one. Small posterior variance alone is insufficient. **CITED** the paper uses ferromagnetic covariance comparison with arbitrary applied fields. I did not check that input, the uniform boundary Green estimates or reconstruction in infinite volume.

The positive prediction argument uses association. A signed Hessian estimate by itself gives no such hypothesis. See [the fixed-subspace obstruction](tight-frame-tilt.md) for one Wilson link.

## Tried on

- Yang–Mills mass gap (2026-12-26) · CHECKED · Failed for a sign choice uniform over one-link conditionings. On a periodic four-dimensional SU(2) Wilson lattice of side at least three, fix all links except one unit quaternion $u$. The six incident half-traces are $a_i\cdot u$ with $a_i$ unit quaternions. Set the transverse links of these plaquettes to identity. Their six distinct opposite parallel links can specify the $a_i$ independently. Take two copies of $((e_1-e_2),(e_2-e_3),(e_3-e_1))/\sqrt2$ in an orthonormal coordinate system. The sum vanishes, so the conditional Wilson law is Haar for every finite coupling. Within a triple the variance is $1/4$ and the off-diagonal covariance is $-1/8$. Even weighting by $\exp(-\kappa\sum_i(a_i\cdot u)^2/2)$ for any finite precision leaves cyclic symmetry and zero sum, hence common covariance $-v/2$ for variance $v>0$. The product of signs stays negative under every sign choice. Continuity gives an open set of exterior data of positive probability at each finite coupling and precision. The algebra is checked in triangle in work/Trace.lean.
- Yang–Mills mass gap (2026-12-26) · ARGUED · Try the signed estimate on larger blocks. All aligned staples give positive signs on every triangle, killing a uniform triangle covering argument for these same variables. A lower bound on the signed quadratic form on a fixed complement would be enough if its gain beats $\kappa^2\chi-\kappa$. Open. These one-link examples make no claim about unconditional correlations.
- Yang–Mills (2026-12-26) — **ARGUED, open for smoothed data.** Replace the scalar boundary by gauge-invariant smeared observables and test a uniform lower Hessian on directions orthogonal to patch data. A surviving flat winding variable or an error bound proportional to the number of fine pixels kills that compression. For a trace one must sum prediction errors over a full basis. This also compresses free fields and cannot separate SU(2) from U(1) alone.
- Continuum spatial Markov property of other interacting fields (2026-12-26) — **ARGUED, untested.** First test the posterior comparison for a vector-valued order parameter where association is unavailable.
- Yang-Mills mass gap (2026-12-29), row 2746, gpt-6.3-astra max, three sessions, author only, not checked. Centering two copies supplies neither the sign nor the row bound that is needed after conditioning. [Write-up](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/astra63-gln-method.md).
