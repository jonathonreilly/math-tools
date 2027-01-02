# Which part of the Wilson trace can partial observations miss?

**ARGUED · Recommendation.** Keep the [Jaffe–Witten problem, §§2–3, pp. 5–6](https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf#page=6). Fix the field algebra, reconstruction, vacuum sector and coupling normalization before importing a lattice estimate. I would ask whether the **sum of squared normalized correlations** of two separated, partially observed slabs can be made small on all four spatial sections of one construction. The error from a particular omission of links can be estimated. The smallness of the observed sum is open. The experiment has a definite rejection threshold and accounts for multiplicities.

**CITED · Scope of the record.** LANE, cmtev-skeleton-r1, rows S1a, S1b, S3, S4, S9–S10 and S13–S15, distinguishes the full-field October construction from the fixed-observable construction denoted SA. S1b uses one choice of the construction parameters, one coupling datum and one integer radius at infinitely many refinements. S9 consumes that input for the specified scalar hierarchy. S1a has its own quantifiers over periods and good meshes, with extra premises in S10. An estimate on the SA family alone does not supply the bridge S3. The short-distance requirements in the same phase and the other compact simple groups also remain. I did not replay those releases. The gap-obstruction inventory, especially K2, warns about prefactors growing under refinement.

## 1. Why the known expensive vectors do not settle this question

**PROVED in the source, CHECKED by hand on the card.** The [omitted-star construction](../../../tools/omitted-star-cost.md) gives normalized time-zero $f$ with
$$
\|E[f\mid\mathcal Z]\|_2\le\delta,\qquad
\delta=e^{12\beta k}\big(2(c\beta)^n/n!\big)^{2mk},
$$
where $c=3/4$ for the paper's $SU(3)$ normalization. **CHECKED by hand** for $c=1$ in the analogous $SU(2)$ normalization. Here $k$ counts separated roots, $m$ the selected pairs per root and $n$ the representation degree. The exterior $\mathcal Z$ in the proof omits only the time-zero spokes and adjacent root time links. Even a full spatial slice at time one is measurable there.

**ARGUED · Add stationarity and a positive transfer.** For $0\le T\le I$ realizing the correlations, pair with $f_1$, a unit vector in path norm. Then
$$
 e^{-aE}\|1_{[e^{-aE},1]}(T)f\|^2
 \le\langle f,Tf\rangle=E[\overline f_0 f_1]\le\delta.
$$
If only self-adjointness is given, use slice two and $T^2$, bounding the corresponding band of $|T|$ with $e^{2aE}\delta$. For $n\ge\lceil12\beta\rceil$ the factorial bound $n!\ge(n/e)^n$ gives $2(c\beta)^n/n!\le2\cdot4^{-n}$. Thus the high cost can be spectacular precisely where the fixed-energy weight vanishes. This rules out using these witnesses **by themselves** to obstruct low-energy observation. It gives no upper bound for the cost on other states.

## 2. A different omission gives an explicit error

**ARGUED · Finite spatial sections.** Use the hypotheses of [Recovering a transfer trace from incomplete slabs](../../../tools/retained-slab-trace.md), including its vacuum path law and normalized-trace convention. The proposed test retains every time link in each slab. Omit spatial links parallel to axis one whose transverse coordinates have even sum. On even periodic sections the deleted fraction is $1/6$ and no spatial plaquette contains two omitted links. Whole stars fail the last condition. The transfer argument needs one-dimensional chains only after the complement is fixed.

Take $D$ even, $D/2\ge4$. All partition functions below use the **same** coupling. Write $Z_j$ for the four-torus with $j$ sides $2D$ and the rest $D$, $j=0,\ldots,4$, and set $h_j=2\log Z_j-\log Z_{j+1}$. Read each doubling along that axis with spatial section $R_j=(2D)^j\times D^{3-j}$, where exponents count repeated directions. Normalize its transfer $T_j$ by the largest eigenvalue, with a chosen unit vacuum. Require positive rectangular transfers and the trace formula on every shape used here. Write $p_j(s)=\operatorname{Tr}T_j^s$ including the vacuum and $F_j(s)=p_j(s)-1$. Then
$$
\Phi(D)=16\log Z_0-\log Z_4=\sum_{j=0}^3 2^{3-j}h_j,\qquad
h_j=2\log(1+F_j(D))-\log(1+F_j(2D)).
$$
The vacuum normalization cancels. Since $p_j(2s)\le p_j(s)$, $\log p_j(D)\le h_j\le 2F_j(D)$.

On $R_j$ let $H_{j,s}$ be the squared Hilbert–Schmidt covariance in the card, for the two reflected retained records with near faces $s/2$ steps apart. Equivalently it is their $\chi^2$ divergence from independence. For $s=D,2D$ the card gives
$$
 H_{j,s}\le F_j(s)\le H_{j,s}+b_{j,s},\qquad
 b_{j,s}=\frac{2C_j}{s/2+1}\,p_j(D/2).
$$
Here $C_j$ is the explicit constant for that section. The card even permits the smaller centered trace in the error. Hence a direct sufficient test is
$$
\sum_{j=0}^3 2^{3-j}
\left[2\log(1+H_{j,D}+b_{j,D})-\log(1+H_{j,2D})\right]\le1/100.
$$
For a less expensive first pass it is enough to have $H_{j,D}+b_{j,D}\le1/3000$ on each section since $2(8+4+2+1)=30$. Replacing both $F$'s by the observed quantities changes $\Phi$ by at most $\sum_j2^{3-j}(2b_{j,D}+b_{j,2D})$. This estimate keeps a possible cancellation in the log ratio.

## 3. Where to get a bounded shorter trace

**ARGUED · Two finite bounds suffice.** Write $X(t)=\log Z(t,t,t,t)$, $s=D/2$, $M_j=2^{4-j}$ and $W_j(t)=\log Z(t,R_j)$. In any direction doubling a periodic side increases its log partition function to at most twice the original, by positivity of the transfer spectrum. Starting at the small cube, make the three spatial sides of $R_j$ by successive doublings. Starting at $(D,R_j)$, increase the remaining short sides to $2D$. Thus
$$
 W_j(s)\le 2^{3+j}X(s),\qquad X(2D)\le M_j W_j(D).
$$
These comparisons hold for negative logs as well. Consequently
$$
 \log p_j(s)\le 2W_j(s)-W_j(D)
 \le\frac{256 X(s)-X(2D)}{M_j}
 =\frac{16\Phi(s)+\Phi(D)}{M_j}.
$$
Uniform finite upper bounds at $s$ and $D$ suffice. Their numerical size affects how fine the cutoff must be. This does not turn an arbitrary finite bound into a small one.

**CITED premises, ARGUED consequence.** S13 of the record reports a limit $11/(3\pi^2)$ for the ratio of the coupling to the log refinement. S14 reports finite upper bounds at sufficiently large admissible radii. Use a common family with both radii, for example $s=nL^i,\ D=2nL^i$ for a sufficiently large admissible multiple $n$ of $8L$, and require the reported coupling to be the coefficient of $\Re\operatorname{tr}(U)/2$ in the exponent. These matching hypotheses are explicit. No parameter or action identification with another release is assumed.

Write $k_j=|R_j|/2$, $q=\tanh\beta$ and choose $l_j=\lceil\log(\max(e,4k_j\beta))/(1-q)\rceil$. Then $\eta_j\le1$ and $1/(1-q)=(e^{2\beta}+1)/2$. For $\beta/\log D\to c<1/2$ with $\beta>0$,
$$C_j=O((1+e^{2\beta})\log D)=o(D).$$
In particular $11/(3\pi^2)<1/2$. Each slab has physical thickness tending to zero at fixed physical $D a$, and the trace error tends to zero. The constants from S14 need only stay finite. A strict margin in the observed test along infinitely many common refinements would therefore suffice on this family. Equality of a limiting upper bound to the target gives no margin.

## 4. First failure tests

- **ARGUED · Rejection.** Choose a nonconstant real part of a fundamental loop winding around the second spatial direction, center and normalize it in the retained marginal. Repeat with a sum of centered plaquettes in directions two and three. Either squared reflected correlation at separation $D/2$ lower bounds $H_{j,D}$. If it exceeds $1/3000$, reject the equal allocation on that shape. For rejection of the box estimate itself, $2^{3-j}\log(1+H_{j,D})>1/100$ suffices. A small lower bound passes neither test.
- **ARGUED · Multiplicity.** A family of $N$ orthonormal observed functions with diagonal correlations $u_i$ costs at least $\sum_i|u_i|^2$. An upper bound on one Rayleigh quotient cannot replace this test. The missing estimate is an upper bound on the entire observed sum with the nonabelian dynamics included.
- **ARGUED · Abelian control.** The conditional-chain estimate needs only a bound on the interaction and the geometry. It survives in $U(1)$. The first claim of small observed covariance should be tested against charge-one winding functions and long-wavelength transverse flux there. A derivation equally forcing smallness in a photon phase would fail the brief's filter.

**Verification boundary.** [CrossRatio.lean](CrossRatio.lean) checks the scalar total-variation step. [TraceLoss.lean](TraceLoss.lean) checks the loss estimate on any finite list of eigenvalues given the visibility and diagonal bounds. The conditional chain analysis, spectral identification, limit and box transfers are by hand. No Wilson correlation was computed, no seed or continuum gap was obtained and no claim of priority is made.
