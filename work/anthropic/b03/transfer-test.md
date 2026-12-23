# Four midpoints against the Wilson pressure test

**ARGUED · Decision.** Try to disprove the four-midpoint bound before investing in a coupling. A covariance test on one observable can reject every proposed coupling of this kind. If it survives, a positive result needs a construction for all relevant observables plus control of multiplicities. This is a sufficient test with unproved inputs. There is no new Wilson bound here.

**CITED.** The geometric idea is the shared pair of endpoints from [note 46, four middle points](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000046-code-equivalence-search-to-decision/tex/decay.tex#L61-L71). The spectral argument and the following application are separate deductions. The target is the untwisted pressure in the team's `cmtev-skeleton-r1.md`, S1a or S1b, with the quantifiers of the chosen construction.

## A test that needs no coupling

**CHECKED.** Let $P$ be a stationary reversible Markov step on a standard Borel space, and $(X,M,Y)$ its stationary two-step path. Let
\[
 A=\mathbb E\,\operatorname{Var}(f(M)\mid X),\quad
 B=\mathbb E\,\operatorname{Var}(f(M)\mid X,Y),\quad
 W=\mathbb E[f(M)\mid X,Y]-Pf(X).
\]
For $f\in L^2$, $\mathbb EW^2=A-B$. Given any four midpoints with this individual path law, the mean of $\sum_i U_i$ conditional on both endpoints is $4W$, where $U_i=f(M_i)-Pf(X)$. Consequently
\[
  16(A-B)\ \le\ \mathbb E(\sum_i U_i)^2=4A+2c,\qquad
 c=\sum_{i<j}\mathbb E U_i U_j .
\]
Thus $c\le6\rho A$ requires $4B\ge3(1-\rho)A$. For $\rho=1/9$ first test $3B\ge2A$. **One violation excludes all such couplings.** This is stronger as a diagnostic than rejecting one construction because its sampled midpoints correlate. A first test function on a spatial slice is a centered average of traces of spatial Wilson loops of fixed physical extent. A successful test on just that observable certifies nothing for other modes.

**CHECKED.** There is a simpler sufficient form. For a normalized real eigenfunction with eigenvalue $\lambda$ and $x=\lambda^2<1$, put $V=f(Y)-P^2f(X)$. Since $\mathbb EWV=\lambda(1-x)$ and $\mathbb EV^2=1-x^2$, projecting $W$ onto $V$ gives
\[
 A-B\ge x(1-x)/(1+x),\qquad B/A\le 1/(1+x).
\]
It follows that $3B\ge 2A$ **for all** $f$ already yields $x\le1/2$, without constructing replicas. A fixed $B/A\ge b>1/2$ gives $x\le (1-b)/b$. Exclude $A=0$ modes separately. The eigenfunction argument suffices for compact self-adjoint transfers. The covariance needed for this check only uses the two-step path. In a family with $\lambda\to1$ it forces $\limsup B/A\le1/2$. This is the massless control, with no claim here of proving which gauge model has such modes.

**CHECKED** model calibration. For a Gaussian autoregression of coefficient $\lambda$ and the coordinate function, the two endpoint observations have Gaussian linear regression. Equivalently, $W,V$ are jointly Gaussian linear forms of the endpoints, both orthogonal to $X$, and so are proportional if $|\lambda|<1$. Equality holds in the last display. A cutoff-uniform estimate using one microscopic step would therefore fail even for a massive Gaussian mode with $\lambda=\exp(-a m)\to1$. Use a time thickness with a nonzero physical limit.

## First test using only three correlations

**CHECKED.** For a centered $f$ write $C_j=\langle f,P^j f\rangle$, $j=0,1,2$. For nonzero $f$, reversibility gives $C_2=\|Pf\|^2\ge0$, so $C_0+C_2>0$. Predict $f(M)$ by $t(f(X)+f(Y))$. Its error has mean square $C_0-4tC_1+2t^2(C_0+C_2)$. With $t=C_1/(C_0+C_2)$,
\[
 A=C_0-C_2,\qquad B\le C_0-\frac{2C_1^2}{C_0+C_2}.
\]
Thus
\[
 \boxed{6C_1^2>(C_0+C_2)(C_0+2C_2)\quad\Longrightarrow\quad 3B<2A.}
\]
For a unit eigenfunction, the difference between the left and right sides of the strict test is $(1-x)(2x-1)$, so it detects precisely $1/2<x<1$. In general a nonlinear predictor may detect failure when this test does not. These are correlations in the stationary chain. Correlations from a finite periodic time circle cannot be substituted without an error bound.

**ARGUED.** To test a proposed Wilson estimate, fix the physical thickness and the observable before the cutoff. Form the three correlations on the same spatial box and at the same coupling. A rigorous strict violation for even one admitted observable rejects the bound there. A numerical trend would only suggest what to prove. One failure at one cutoff does not preclude the subsequence required by the team's target.

## A fast positive chain that fails the midpoint test

**CHECKED · Counterexample to necessity.** Take the points of the projective plane over $\mathbb F_q$ with $q=4096=2^{12}$. **CITED** existence of a field of prime-power order. These are lines through the origin in three dimensions, so $n=(q^3-1)/(q-1)=q^2+q+1$. Let $H_{uv}=1$ when representatives have dot product zero and zero otherwise, keeping the loops. Each row has $d=q+1$ ones (a two-dimensional orthogonal complement), and distinct rows have exactly one common neighbour (two independent equations). Thus $H$ is symmetric with $H^2=qI+J$, where $J$ is all ones.

Set
\[
 P=(1-1/d)\frac{H+128I}{d+128}+\frac1d\,\frac Jn .
\]
This is symmetric stochastic, strictly positive entrywise, and positive definite. The constant eigenvalue is simple. On its complement all eigenvalues are $(1-1/d)(128\pm64)/(d+128)$, strictly between zero and $1/20$. A small nonconstant eigenvalue does not imply a large bridge variance.

To see this, choose $f$ taking $+1,-1$ equally often and zero at the one remaining point. It is centered under uniform measure, so
$A\ge(399/400)(1-1/n)>9/10$.
Predict the midpoint value from $X,Y$ by the value at their unique common $H$-neighbour if they differ, and zero otherwise. A step of $P$ uses $H/d$ with probability $\alpha=q/(d+128)$. If both steps use it and the endpoints differ, the prediction is exact. Given both such steps, the endpoints coincide with probability $1/d$. The squared error is always at most four. Conditional expectation minimizes mean square error, hence
\[
 B\le 4\left(1-\alpha^2(1-1/d)\right)
 =4\left(1-\frac{q^3}{(d+128)^2d}\right)<1/4 .
\]
Thus $2B<A$. No coupling with $\rho<1/3$ can pass at this step size. This rejects the **necessity** of the criterion even with positive, rapidly mixing transfers. Changing the step size changes the test.

**CHECKED** pressure comparison in a different model. Take independent periodic copies of this chain along one axis, one per transverse site. The partition function on a side-$D$ torus is $(\operatorname{Tr}P^D)^{D^3}$. At $D=28$ the defect is bounded above by $16D^3(n-1)20^{-D}<1/100$, since $\log\operatorname{Tr}P^{2D}\ge0$. It passes even though the midpoint test fails for $s=1$. This example is neither a gauge theory nor a continuum construction.

## Combining the midpoint test with Schur weights

**CHECKED conditional implication.** For a stationary reversible Markov step, let $L$ map $f$ to the conditional mean of $f(M)$ given $(X,Y)$, with its target norm taken in the endpoint law. Put $R=L^*L$ and let $\Pi$ be projection onto constants. Then $R$ is a positive semidefinite Markov operator, and $B=\langle f,(I-R)f\rangle$. For a centered unit function, $\|R-\Pi\|\le t<1$ gives $B\ge1-t$. The preceding predictor on an eigenmode then forces
\[
 1-t\le\frac{1-x}{1+x},\qquad x\le\frac{t}{2-t}.
\]
This is a stronger hypothesis than a relative variance bound. In particular $t=1/3$ gives $x\le1/5$.

**CHECKED.** For a symmetric transition density $p$ relative to $\pi$, set $p_2(x,y)=\int p(x,z)p(z,y)\,d\pi(z)$. The kernel of $R-\Pi$ is
\[
 K(m,m')=\int\!\!\int
 \frac{p(x,m)p(m,y)p(x,m')p(m',y)}{p_2(x,y)}
 \,d\pi(x)d\pi(y)-1 .
\]
Take the quotient as zero where $p_2=0$. This follows by multiplying two bridge densities and then integrating against the endpoint law $p_2\,d\pi\,d\pi$. The subtraction must precede absolute values.

**ARGUED · A specific place to try [vanishing-schur](../../../tools/vanishing-schur.md).** Split the midpoint slice into a regular set $G$ and its complement $F$ at fixed physical resolution. For $U,V\in\{G,F\}$ seek a positive finite weight $w$ with
\[
 \int_V |K(m,m')| w(m')\,d\pi(m')\le d_{UV} w(m)
 \quad\text{for almost every }m\in U .
\]
Weighted Cauchy–Schwarz in $m'$ and then the reverse bound in $m$ give block norm at most $\sqrt{d_{UV}d_{VU}}$. In the regular block a direct signed operator bound $g$ may be substituted. With $h=d_{FF}$ and $u=\sqrt{d_{GF}d_{FG}}$, the full norm is at most the largest eigenvalue of the two-by-two matrix with diagonal $g,h$ and off-diagonal $u$. Indeed the quadratic form is bounded in absolute value by its form on the two norms of the restricted function. Taking all three numbers at most $1/6$ suffices, since $2ab\le a^2+b^2$. This is where a polynomial construction of weights could help for a discrete surrogate. There is no polynomial model of the Wilson kernel established here.

**CHECKED · Rejection test.** Rarity of $F$ is insufficient. With $0<\pi(F)<1$ test the bad block against its normalized indicator. Its norm must be at least
\[
 \frac{\mathbb E[\Pr(M\in F\mid X,Y)^2]}{\pi(F)}-\pi(F).
\]
If this exceeds $1/6$, no weight can prove the proposed bad-block budget for that split. Endpoint predictability of a rare event, even at very small probability, is the obstruction. In particular, perfect predictability gives $1-\pi(F)$. A different split or different allocation of constants is still possible.

## Exact rectangle bookkeeping

**CHECKED** under the following hypotheses. Fix the lattice spacing, coupling and integer $D$. Let $Z_i$ be the partition function on the four-torus with its first $i$ directions of length $2D$ and the rest of length $D$. Use the same normalized Haar convention and Wilson weight on all five tori. Assume, for $i=0,1,2,3$, a positive self-adjoint compact transfer $T_i$ in the next direction with
\[
 Z_i=\operatorname{Tr} T_i^D,\qquad Z_{i+1}=\operatorname{Tr} T_i^{2D}.
\]
Require a simple top eigenvalue $t_{i0}>0$, a positive ground state giving the Markov normalization, and finite indicated traces. If $T_i$ acts in $L^2(\mu)$ with strictly positive unit top eigenfunction $g_i$, this normalization is
$P_i f=g_i^{-1}T_i^s(g_if)/t_{i0}^s$ on $L^2(g_i^2\mu)$, assuming positivity preservation. It is unital and reversible by direct conjugation. The midpoint conditional law given the endpoints cancels the ground-state factors, but the endpoint distribution still involves them.

Write $a_{ij}=t_{ij}/t_{i0}$ with multiplicity, $S_i(u)=\sum_{j>0}a_{ij}^u$, $z_i=\log Z_i$. For an integer $s\ge1$, suppose on **each** rectangle that $S_i(2s)\le C$ and $a_{ij}^{2s}\le q<1$ for every $j>0$. Then for $D\ge 2s(k+1)$ with integer $k\ge0$,
\[
 S_i(D)\le Cq^k,\qquad
 2z_i-z_{i+1}=2\log(1+S_i(D))-\log(1+S_i(2D))\le2Cq^k.
\]
Consequently
\[
 16z_0-z_4=\sum_{i=0}^3 2^{3-i}(2z_i-z_{i+1})\le30Cq^k .
\]
Two sample budgets are $C=2$, $q=1/2$, $k=13$, $D\ge28s$ with the $3B\ge2A$ criterion, or $C=2$, $q=1/3$, $k=8$, $D\ge18s$ with the exact pair property. Both give at most $1/100$. These are illustrative sufficient constants. Neither $C=2$ at short time nor the covariance bound is known here. Enlarging $D$ also changes the spatial operator, so choosing $k$ after measuring $C$ on a different box is invalid.

**CHECKED** combined budget. With $t=1/3$ above, take $q=1/5$, $C=2$, $k=6$, $D\ge14s$. Then $30Cq^k\le60/15625<1/100$. The shorter box uses the stronger absolute operator hypothesis. [SchurBudget.lean](../../../work/anthropic/b03/SchurBudget.lean) checks the scalar norm and exponent calculations. All three proposed budgets remain unverified for Wilson data.

**CHECKED** obstruction. Take the product of $N$ independent copies of the sharp Gaussian example in [four-midpoints](../../../tools/four-midpoints.md). Product coupling still gives conditional independence, but there are at least $N$ orthogonal linear eigenfunctions of eigenvalue $1/\sqrt3$. The sum of their squared eigenvalues alone is $N/3$. Pair decorrelation cannot supply a uniform trace budget. This remains true at any fixed power. Conversely, a sum bound of two allows one excited eigenvalue close to one.

## A direct route if a continuum phase is already constructed

**CHECKED conditional implication.** Suppose an identified vacuum phase has a nonnegative self-adjoint Hamiltonian $H$ with simple vacuum and nonzero excited space. Suppose the full transfer $e^{-\tau H}$ at fixed $\tau>0$ is unitarily represented by the reversible Markov step above on $L^2(\pi)$, sending the vacuum to the constant one. It suffices to prove $B\ge bA$ for one $1/2<b<1$ on a norm-dense set of centered functions. Both sides are bounded quadratic forms since conditional expectations are orthogonal projections. Extend by continuity. For a spectral value $0\le\lambda<1$ use unit approximate eigenvectors. Then $A\to1-\lambda^2$ and the three-correlation bound gives $\limsup B\le(1-\lambda^2)/(1+\lambda^2)$. Hence $\lambda^2\le (1-b)/b$. A possible endpoint $1$ is now isolated and contributes only the vacuum. **CITED** spectral calculus gives the full gap at least $\log(b/(1-b))/(2\tau)$.

**ARGUED.** This route avoids the trace sum at the price of a full-phase Markov representation and a uniform form bound. Reflection positivity alone has not supplied that representation here. A representation on a scalar subspace would give only that subspace's conclusion. No such direct bound, identification of fields or short-distance comparison has been obtained.

## What remains

**ARGUED.** For the full-field route use one fixed construction and its own positive couplings. Seek the hypotheses for a common physical upper bound on $aD$, $3\le D\le P/a$, on cofinally many refined periods $P$ and arbitrarily fine good meshes at each. The fixed-observable route instead requires $D=rL^k$ at one fixed admissible $r$ on infinitely many construction indices $k$. The letter $k$ here is the construction index, independent of the illustrative exponent above. A simple leading asymptotic for the coupling does not select these witnesses. No passage between the two routes is asserted.

**CHECKED · Scope of formal work.** [Midpoints.lean](../../../work/anthropic/b03/Midpoints.lean) and [BridgeTests.lean](../../../work/anthropic/b03/BridgeTests.lean) check scalar implications over a linearly ordered commutative ring and natural-number margins. [LocalChecks.lean](../../../work/anthropic/b03/LocalChecks.lean) includes the side-28 pressure margin. The path laws, orthogonal projections, transfer representation, spectral sums, logarithms and continuum statements are written mathematics or hypotheses. No proof development from the notes or the team's record was replayed.
