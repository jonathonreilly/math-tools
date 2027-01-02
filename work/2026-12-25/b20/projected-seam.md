# A test of the fully averaged one-step Wilson comparison

**ARGUED · 2026-12-26.** This is a local hand derivation, separate from the surveyed papers. It addresses the order of minimization and Haar integration left open by [the sign argument](../../../work/2026-12-25/b20/periodic-cuts.md). The conclusion concerns a particular *upper bound* on a trace defect. It supplies no lower bound on the defect itself.

## 1. Statement

Use the four-dimensional periodic $SU(2)$ Wilson law with spatial periods $L_i\ge4$, time period $n\ge3$, Haar probability on links and plaquette action
$$s(U)=1-\tfrac12\operatorname{ReTr} U=\tfrac12|1-U|^2$$
in unit quaternion notation. Write $T$ for the **fully averaged** one-step kernel, including half the spatial action at either end, and $Z_n=\operatorname{Tr} T^n$. For two independent ordinary period-$n$ configurations and one seam from slices $X,X'$ to $Y,Y'$ put
$$A=T(X,Y)T(X',Y'),\qquad B=T(X,Y')T(X',Y),\qquad N=L_1L_2L_3.$$

There are absolute constants $\beta_0<\infty$ and $C,c>0$ such that for $\beta\ge\beta_0$,
$$\mathbb E \min(1,B/A)\le C e^{-cN}.\tag{1}$$
The constants are qualitative. The proof does not require an estimate of the correlation length, a choice of physical scale or a limit in one direction first.

Therefore the right side of the [exchange inequality](../../../tools/slab-switch-product.md) with its largest common part on every single step is at least $1-nCe^{-cN}$. Also, if $0\le R(x,y)=v(x)w(y)\le T(x,y)$, the mean of $R/T$ on an ordinary loop edge is at most $\sqrt C e^{-cN/2}$. Indeed the product of the two $R$'s is invariant under exchanging the outputs and is dominated by both $A$ and $B$. Independence of the loops gives the square of that mean. A sum of $k$ nonnegative product components costs a factor $k$ in the last bound.

The obstacle is local. The four spatial links around a plaquette predict the magnitude of the opposing plaquette even after integrating out the relative gauge rotation. Many disjoint tests identify which of two slices is the actual neighbor. The optimum exchange at one step then has very little mass.

## 2. What can be observed

Let $P$ denote the ordinary pair law and $Q$ the normalized law obtained by crossing the seam once. In both, **hide only the temporal links across the chosen seam in both copies**. Return links may still be observed. The observed likelihood ratio satisfies
$$\alpha\,dQ/dP=B/A,\qquad \alpha=Z_{2n}/Z_n^2\le1.$$
Indeed all other factors are identical, crossing joins the two cycles, and positivity of $T$ follows from the Gram expansion and projection in [§3](../../../work/2026-12-25/b20/periodic-cuts.md). Thus any observed test event $E$ gives
$$\mathbb E_P\min(1,B/A)\le P(E^c)+\alpha Q(E).$$
It is legitimate to condition on the hidden links in proving error bounds for a test **defined without them**. The test below needs some common return data, so (1) alone does not bound affinity of a joint two-slice marginal with every product law.

## 3. Controlling a whole layer

**CHECKED · hand bound.** Let $S_t$ be the sum of all temporal plaquette actions between $t,t+1$ and half the spatial sums at each end. In an ordinary torus of time length $l\ge3$,
$$
\mathbb E_\beta e^{\beta S_t/2}
=\frac{\operatorname{Tr}(T_{\beta/2}T_\beta^{l-1})}{Z_l(\beta)}
\le \left(\frac{Z_l(\beta/2)}{Z_l(\beta)}\right)^{1/l}
\le \exp(C_0 N\log(2\beta)),\quad \beta\ge1.
$$
For the first inequality diagonalize $T_\beta$, use scalar Hölder on the diagonal sum and bound the $l$th power of each nonnegative diagonal element of $T_{\beta/2}$ by the corresponding element of $T_{\beta/2}^l$ by Jensen. For the second, the numerator partition function is at most one. Restrict every link to a ball of radius $\beta^{-1/2}$ about the identity. Its Haar mass is at least $c_0\beta^{-3/2}$ by the sphere chart. Each plaquette then costs at most $8/\beta$. There are $4Nl$ links and $6Nl$ plaquettes. This proves the claimed logarithmic cost independent of $l$.

Take $b=\beta^{1/16}$ and $\delta=b/\sqrt\beta$. Use the direction-$(1,2)$ unit squares of the first slice $X$ with base coordinates $4k_i$, $0\le k_i<\lfloor L_i/4\rfloor$. Their number $m=\prod_i\lfloor L_i/4\rfloor$ is at least $N/343$. For each square use all plaquettes incident to its four edges and the parallel square translated by one in direction 3. The chosen patches have disjoint plaquettes, and no plaquette uses edges from two chosen squares. The transverse connecting plaquettes are already among the incident ones. Use the actual seam neighbors for the given law.

For any fixed $\epsilon>0$, the probability that more than $\epsilon m$ patches contain a plaquette with $|1-U_p|>\delta$ is $\le C_\epsilon e^{-c_\epsilon N}$ for all sufficiently large $\beta$. Indeed each such patch contributes at least $\delta^2/4$ to one of the two neighboring layer sums. One layer must carry at least $\epsilon m\delta^2/8$. Apply the exponential moment above and use $b^2/\log(2\beta)\to\infty$. This works in $P$ and in the joined $2n$-cycle of $Q$. The same estimate applies to more than $\epsilon m$ bad opposing plaquettes in the ordinary $Y$ slice. These bounds do not use statistical independence of plaquette errors.

## 4. A conditional observation with the seam hidden

Freeze everything except the four directed links of each chosen square in $X$, **including** the true seam links among the frozen data. Orient the four around their square. Use a frame on its four vertices obtained by trivializing the four vertical connectors in direction 3 and three edges of the translated square forming a tree. This tree has eight vertices and seven edges. Fix its root frame once. It reads only spatial links outside the chosen variables. On a good patch the missing translated edge is within $\delta$ of identity. Thus all four chosen links $x_i$ are within $2\delta$ by their transverse plaquettes.

Each chosen link belongs to the central plaquette and five other plaquettes. Write $w_{ij}$ for the three-link path oriented like $x_i$ on the $j$th other plaquette, so its action is $|x_i-w_{ij}|^2/2$. Four of these paths are observable, including the one towards the preceding slice. The fifth goes across the tested seam. Use the same enumeration of the first four under both laws. A good patch implies
$$|1-w_{ij}|\le3\delta\quad(1\le i\le4,\ 1\le j\le5). \tag{2}$$
This last condition depends only on the frozen data. By §3 the probability that over $\epsilon m$ patches fail (2) is exponentially small. **Do not condition on the original good-plaquette event** when computing the next distribution. It involves the sampled links.

Given the frozen data, different chosen squares are independent. Each has Haar density proportional to
$$
\exp\left[-\frac\beta2\left(|1-x_1x_2x_3x_4|^2+
\sum_{i=1}^4\sum_{j=1}^5|x_i-w_{ij}|^2\right)\right].
$$
Write $z_i=\sqrt\beta\,\operatorname{Im} x_i$ and $v_{ij}=\sqrt\beta\,\operatorname{Im}w_{ij}$, vectors in $\mathbb R^3$. Uniformly under (2), the conditional law of the $z_i$ differs in total variation by $o_{\beta\to\infty}(1)$ from the Gaussian with exponent
$$-\tfrac12\left(\left|\sum_i z_i\right|^2+\sum_{ij}|z_i-v_{ij}|^2\right).\tag{3}$$

Here are error details. On $|1-x_i|\le D\delta$ for fixed large $D$, work in the positive hemisphere with real part $\sqrt{1-|z_i|^2/\beta}$. The Haar Jacobian is a constant times $\beta^{-3/2}(1+O_D(b^2/\beta))$ per link. The four-link product equals $1+\sum_i z_i/\sqrt\beta+O_D(b^2/\beta)$ with the vectors viewed as imaginary quaternions. The total error in the exponent is $O_D(b^3/\sqrt\beta+b^4/\beta)=o(1)$. For the complement, the conditional normalizing integral is at least $c\beta^{-6}e^{-C_1 b^2}$ by putting each $x_i$ in a ball of radius $\beta^{-1/2}$. One staple term alone on the complement gives an unnormalized integral at most $e^{-(D-3)^2b^2/2}$. Choose $D$ large once. The corresponding Gaussian tail is also $o(1)$ because its covariance is bounded, its mean is $O(b)$ uniformly, and the chart image contains $|z_i|\le Db/2$. This yields total variation control including normalization and the unused hemisphere. No multiplication of an $o(1)$ approximation over all squares is needed.

For each spatial coordinate the precision in (3) is $5I+\mathbf 1\mathbf 1^t$. Its eigenvalue on the constant vector is 9. Therefore the **observed** vector
$$U=9\sum_i z_i-\sum_{i,j\le4}v_{ij}$$
has Gaussian approximation with mean $\sum_i v_{i5}$ and covariance $36I_3$. The four unobserved paths telescope around the neighboring square, so $w_{15}w_{25}w_{35}w_{45}$ is conjugate to its holonomy $H$. Consequently
$$\left|\,\left|\sum_i v_{i5}\right|-\sqrt\beta\,|\operatorname{Im}H|\,\right|\le C b^2/\sqrt\beta.$$
This is again uniform by (2), using the same product expansion. The norm of a Gaussian with scalar covariance depends on the mean only through its length. The change in probabilities under a shift of that length is $O(b^2/\sqrt\beta)$ by integration of the Gaussian directional derivative. Thus for every real threshold $a$, the conditional probability of $|U|\le a$ equals
$$F_r(a)+o(1),\qquad F_r(a)=\Pr\{|r e_1+6G|\le a\},\quad G\sim N(0,I_3),\quad r=\sqrt\beta|\operatorname{Im}H|.$$
The error is uniform in $a$ and in frozen data satisfying (2). The parameter $r$ is observable from the corresponding slice. It comes from $Y$ in $P$ and $Y'$ in $Q$. This is where the gauge rotation drops out.

## 5. Ensuring that the alternatives differ

Write $r,r'$ for the two observed opposing radii at a selected square of $Y,Y'$. There is an absolute $d>0$ such that, under $P$, at least $m/2$ have $|r-r'|\ge d$ except on a set of probability $\le Ce^{-cN}$. For this claim only, freeze everything except one specified link of each selected square in $Y$. Their conditional laws are independent. After left and right multiplication and possibly inversion, each holonomy has density proportional to $e^{h\cdot q}$ on $S^3$ with $H=|h|\le6\beta$.

**CHECKED · uniform small-interval bound.** The density of $\sqrt\beta|\operatorname{Im}q|$ at $r\le\sqrt\beta/2$ is bounded by an absolute constant. The normalizing integral is at least $c e^H(1+H)^{-3/2}$ by a cap about the maximizing direction. Write $u=r/\sqrt\beta$ and $v=|\operatorname{Im}h|/H$ for $H>0$. On either hemisphere the radial surface factor is proportional to $u^2/\sqrt{1-u^2}$. Averaging $e^{Huv\cos\theta}$ on $S^2$ gives $\sinh(Huv)/(Huv)\le C e^{Huv}/(1+Huv)$ with the continuous value at zero. The maximum exponent at that radius falls short of $H$ by at least $H(u-v)^2/2$, by squared chordal distance. Thus for $H\ge1$ the density is at most
$$C\sqrt{H/\beta}\ \frac{Hu^2}{1+Huv}\ e^{-H(u-v)^2/2}.$$
For $v\ge u/2$ the fraction is at most 2. Otherwise use $Hu^2 e^{-Hu^2/8}\le8/e$. Bounded $H$ follows directly from the surface factor. This proves the estimate uniformly in the exterior.

Choose $d$ so that each event $r\le\sqrt\beta/2,\ |r-r'|<d$ has conditional probability at most $1/8$. The probability that more than $m/4$ such events occur is exponentially small by the independent bounded-sum inequality. More than $m/4$ radii exceeding $\sqrt\beta/2$ already cost exponentially by §3, since $|1-H_{\rm square}|\ge|\operatorname{Im}H_{\rm square}|$ and $\delta<1/2$ for large $\beta$. This proves the claim. Only $P$ needs to supply enough differing alternatives.

## 6. The test and its cost

For $a>0$ the function $F_r(a)$ decreases strictly for $r\ge0$. Condition on the two transverse coordinates and slide a centered one-dimensional interval away from the maximum of the Gaussian. For the $d$ just fixed there is a uniform gap
$$\eta=\inf_{r\ge0}\big[F_r(r+6)-F_{r+d}(r+6)\big]>0.$$
Indeed the difference is continuous and positive on compact intervals. At infinity it tends to $\Phi(1)-\Phi(1-d/6)>0$ by subtracting $r$ inside the radial observation and taking the limit. Here $\Phi$ is the standard normal distribution function.

Use a score of zero when $|r-r'|<d$. Otherwise let $a=6+\min(r,r')$ and score
$$
V=\operatorname{sgn}(r'-r)\left(1_{\{|U|\le a\}}-\frac{F_r(a)+F_{r'}(a)}2\right).
$$
It lies in $[-1,1]$. Select $E$ if at least $m/2$ alternatives differ by $d$ or more **and** the total score is positive. All ingredients use the observed data of §2.

Freeze as in §4. On every differing square satisfying (2), for all sufficiently large $\beta$, the conditional mean score is at least $\eta/4$ under $P$, and at most $-\eta/4$ under $Q$, with their respective hidden fields. At most $\epsilon m$ failures of (2) and at least $m/2$ differing squares therefore give absolute conditional mean of the total at least $\eta m/16$ with the correct sign, taking $\epsilon=\eta/64$. Apply the independent bounded-sum inequality conditionally. For clarity, a variable in $[-1,1]$ has centered log moment generating function at most $t^2/2$ since its second derivative is a variance under a tilt, bounded by one. Multiplication and optimization bound either wrong-sign probability by $e^{-m\eta^2/512}$. This also gives the indicator estimate in §5. Integrate over the frozen fields. Pay the exceptional probabilities in §3 for both laws and in §5 for $P$ only. The resulting error sum proves (1).

## 7. What this rules out

**ARGUED.** For $\beta\to\infty$ and bounded-aspect rectangles with all sides diverging, neither a one-step product minorant nor the largest one-step common exchange can make the respective missed-success bound small. The loss persists after gauge projection. This improves the scope of the elementary sign calculation at the cost of an unspecified lower threshold on $\beta$. The two estimates are consistent. The sign calculation has explicit constants already at $\beta=1$ for the restricted raw comparison.

The argument uses two observed adjacent slices and the common incoming links. It does not apply to thick slabs whose interior is integrated out. The negative estimate supplies no non-Abelian mechanism producing a gap. An abelian small-angle analogue is entirely compatible with the obstruction. It does not decide the requested pressure inequality, even its sign beyond ordinary transfer positivity.

**Checks and provenance.** The link count, covariance, order of conditioning, chart tails, uniform radial density and likelihood normalization are hand arguments. This is a proposed proof for review, with no claim of priority. It is separate from the fixed-coupling, long-slice result in LANE library/gap-m1r-astra62.md and from the source paper's percolation recurrence. No external paper is being credited with (1).

**CHECKED · kernel scope.** Lean 4.37.1 with Std, [source](../../../work/2026-12-25/b20/ProjectedSeam.lean), final log. The rational identity `translation` checks square completion along a common shift of the four links in each coordinate. A second calculation first omits the central plaquette, so the sum has covariance $4I/5$ and mean $\sum v_{ij}/5$. Multiplying its density by $e^{-|\sum z_i|^2/2}$ gives covariance $4I/9$ and mean $\sum v_{ij}/9$ as in §4. The declarations `forecast`, `point`, `addTrials`, `testMargin` check the finite rational score and exceptional-count inequalities. `productToOverlap` and `overlapToErrors` check the two finite weighted comparisons with the return weights included in their arguments. No formalization here covers the analytic estimates or proves (1) for the Wilson law.
