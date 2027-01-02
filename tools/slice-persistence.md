---
name: Excited trace from persistence of a binary slice observable
does: Bound a long-period trace defect by comparing one short-period purity with the chance of staying on either side of a cut.
use_when: Periodic paths are accessible but the vacuum vector and the number of excited modes are unknown.
kind: decay-and-gaps
field: Transfer operators and statistical mechanics
status: conditional
checked: Codex derived the sign compression and trace bounds by hand. Lean checked the scalar amplification, budgets and two-state comparisons. Wilson inputs open.
source: https://arxiv.org/pdf/2612.36127v1 pp. 4–6, Lemmas 2.1 and 2.3 for the sign split only. The transfer argument below is a separate derivation.
found: 2026-12-28
---

## Statement

CHECKED by hand · Take a compact metric slice space with a full-support Borel probability measure. Let $T$ on real $L^2$ be positive semidefinite with continuous, symmetric, strictly positive integral kernel. Let $u\ge1,m\ge2$ be integers, $H=T^u$, $d=mu$ and $Z_l=\operatorname{Tr} T^l$ for integer $l\ge2$. Write $H(x,y)$ for its kernel. Give $m$ slices the periodic joint density
$$Z_d^{-1}\prod_{j=1}^m H(x_j,x_{j+1}),\qquad x_{m+1}=x_1.$$
For measurable $A$ let $p(A)$ be the probability that **all** $m$ slices are in $A$. Compute
$$B=\sup_A\min\{p(A),p(A^c)\},\qquad P=Z_{2d}/Z_d^2.$$
If $2B\le P$, then at every integer $L\ge10d$,
$$0\le 2\log Z_L-\log Z_{2L}\le 2/4096.$$
No vacuum normalization enters the hypothesis. The paper proves a [weighted sign estimate](shifted-signs.md) for a different problem. It makes no such claim about transfer operators.

## Why it works

CHECKED · Order the eigenvalues $\lambda_0\ge\lambda_1\ge\ldots\ge0$ with multiplicities. Compactness supplies a top eigenfunction. Taking its absolute value strictly increases the Rayleigh quotient if it changes sign. Strict kernel positivity then makes it strictly positive after a sign choice, and orthogonality gives simplicity. Rank one is immediate.

Take a real eigenfunction $f$ for $\lambda_1>0$. Both its signs occur. With $f_\pm=\max(\pm f,0)$, nonnegative cross terms give
$$\langle f_\pm,Hf_\pm\rangle\ge\lambda_1^u\|f_\pm\|^2.$$
For $A=\{f>0\}$ the compressions to $A$ and $A^c$ thus each have a top eigenvalue at least $\lambda_1^u$. They are positive semidefinite. The cycle integral on $A$ equals $\operatorname{Tr}[(1_AH1_A)^m]=Z_dp(A)$, hence is at least $\lambda_1^d$. The same holds for the complement. These trace identities follow by pairing Hilbert–Schmidt kernels, valid also for $m=2$. Therefore $\lambda_1^d/Z_d\le B$. Restricting the supremum to an invariant class requires that it contain such a sign cut.

Put $w_i=(\lambda_i/\lambda_0)^d$, $x=w_1$, $b=\sum_{i>0}w_i$ and $c=\sum_{i>0}w_i^2$. The sums converge since $d\ge2$. Substituting into the test gives
$$2x(1+b)\le 1+c\le1+xb,\qquad xb\le1-2x.$$
This controls multiplicity at the same time as the ratio. The long-period excited sum relative to the vacuum obeys
$$t=\sum_{i>0}(\lambda_i/\lambda_0)^L\le x^9b\le x^8(1-2x)\le1/4096.$$
Indeed set $z=2x\in[0,1]$. Then $4z^4(1-z)\le1-z^4$ by the geometric sum and $z^4(1-z^4)\le1/4$. The defect lies between zero and $2\log(1+t)\le2t$ by keeping only the vacuum in $Z_{2L}$.

CHECKED · An alternative for $B\le qP$, $0<q<1$, uses $a_i=\lambda_i^d/Z_d$. Then $\sum a_i^2=P$, and for $k\ge2$ integral, $\sum a_i^k\ge P^{k-1}$ by Jensen under weights $a_i$. The excited part is at most $(qP)^{k-1}$. Its fraction $r$ at $kd$ is at most $q^{k-1}$, giving defect at most $-2\log(1-r)\le2r/(1-r)$. For $q=1/2,k=13$ this gives $2/4095$.

## Limits

CHECKED · Screen by $P$ first. If $P\ge29/49$, no cut estimate is needed. With $p=\lambda_0^d/Z_d$ one has $p\ge P>1/2$ and $P\le p^2+(1-p)^2$, so $p\ge5/7$. Consequently $b\le2/5$ and $t\le b^{10}<1/4096$. This is a convenient sufficient threshold ([Lean arithmetic](../work/2026-12-23/b09/Screen.lean)), with no optimality claim.

CHECKED · With two slices and nonatomic one-slice marginal $\mu$, $2B$ equals the largest possible agreement probability (supremum) of a balanced binary observable at the two slices. Indeed $p(A)-p(A^c)=2\mu(A)-1$. Enlarge the smaller set to mass $1/2$. At balance the two all-in probabilities are equal. The joint kernel is proportional to the pointwise square of $H$, positive semidefinite by the Schur product theorem (or expand the Hilbert–Schmidt series and square finite sums before taking the $L^1$ limit). Applied to a centered indicator this gives $p(A)\ge\mu(A)^2$. Thus $P<1/2$ already kills this two-slice test. A lower bound on $P$ is itself a short-period free-energy estimate.

CHECKED · Ten cannot uniformly be replaced by nine **for the one-axis budget $1/1500$**. On two points use operator matrix $\operatorname{diag}(1,9/14)$ in the normalized atom basis, $u=1,m=2$. At $x=81/196$ the test is strict since $2x+x^2<1$. Yet with $v=x^9$ the defect at $9d$ is $2\log(1+v)-\log(1+v^2)\ge 2v(1-v)>1/1500$. Add the same sufficiently small positive off-diagonal entry in both positions. Positive definiteness and both strict inequalities persist by continuity, and now the kernel is strictly positive.

CHECKED · The test can also reject a good box. For the symmetric two-state Markov matrix with eigenvalues $1,h$ in $(0,1]$ and $h<1$, still with $u=1,m=2$, it reduces to $(1+h)^2(1+h^2)\le2(1+h^4)$. It passes at $h=1/4$ and fails at $1/2$, though the latter has defect at $10d$ at most $2^{-19}$.

CHECKED · Lean checked [the tenfold bound](../work/2026-12-23/b09/Ten.lean), [box arithmetic and the ninefold obstruction](../work/2026-12-23/b09/TenBudget.lean), [the alternative normalized moment bound](../work/2026-12-23/b09/Persistence.lean) and [its budget and the Markov examples](../work/2026-12-23/b09/Box.lean). The inputs concerning spectra, integration, logarithms and continuity are hand arguments. The library's trace-tent-sweep uses ground-state conductance and sector traces. This test uses probabilities on the short periodic circle itself.

## Tried on

- CHECKED · Many excited states (2026-12-28) — Worked. On 512 equiprobable points take $T=(I+\Pi)/2$ with $\Pi$ global averaging, $d=10$. Then $Z_d=1+511/2^{10}$, $Z_{2d}=1+511/2^{20}$, so $1/3<P<1/2$. The two-slice test fails by taking exactly half the atoms. With $m=10,u=1$, permutation invariance and monotonicity make any half set optimal. Its compression has eigenvalues $3/4$ once and $1/2$ with multiplicity 255, hence $B=((3/4)^{10}+255/2^{10})/Z_d$. Now $2B<P$ ([Lean arithmetic](../work/2026-12-23/b09/ManySlices.lean)). Purity alone at this same value allows two almost tied leading eigenvalues. Indeed the vector $(a,a,1-2a)$, $1/3<a<1/2$, sweeps this whole purity interval. Take the tenth roots as diagonal entries, add small equal positive off-diagonal entries and retune $a$ by continuity. The roots remain positive and the long defect stays far above budget as the perturbation vanishes.
- CHECKED · Finite Wilson transfer (2026-12-28). Use product probability Haar measure on spatial links. Let $M$ multiply by the square root of the product of the spatial plaquette weights. On each spatial link use the kernel $\exp[\beta(\operatorname{Re}\operatorname{tr}(gh^{-1})/2-1)]$ for $\beta>0$. In unit-quaternion coordinates the trace term divided by two is a dot product. The exponential series is a positive sum of tensor-power Gram kernels. Their product $K$ over links commutes with vertex gauge transformations by simultaneous left and right invariance. Gauge averaging $G$ is an orthogonal projection. Thus $T=MKG M$ is positive semidefinite and has a continuous strictly positive kernel. In the cycle integral the vertex Haar variables at each step are precisely the temporal links, giving each temporal plaquette once. The adjacent half factors give each spatial plaquette once. This proves the periodic representation in this convention. Nonzero eigenfunctions are gauge invariant.
- ARGUED · SU(2) Wilson mass gap (2026-12-28) — Open. At one fixed coupling double the four sides of a $D$-cube successively. On step $j=0,1,2,3$ the other sides are $j$ copies of $2D$ and $3-j$ copies of $D$. Keep that spatial shape fixed for all time periods used. Take e.g. $m=2$, $u=\lfloor D/20\rfloor$ for $D\ge20$. Then $D\ge10d$. If all four tests pass, the defects telescope with weights $8,4,2,1$ to give $16\log Z(D)-\log Z(2D)\le30/4096<1/100$ for the cubes. The short circles are rectangles. The cutoff sequence and physical side restrictions still apply.
- CHECKED · Cheap falsifier for $m=2$. Use the sign of the trace of a fundamental spatial winding loop. Multiplying by $-I$ all links crossing a transverse sheet on every time slice preserves the Wilson action and Haar measure and reverses that sign. Its zero set has zero measure by conditioning on one link. If this observable agrees on opposite slices with probability greater than $P$, the test fails. Passing a single loop leaves the supremum open, including neutral cuts.
- CHECKED · Massless control. The test implies $x\le1/2$. A free oscillator of energy $2\pi/D$ above the vacuum already gives $x\ge e^{-2\pi d/D}\ge e^{-\pi/5}>1/2$. Here $\pi/5<2/3\le\log 2$, the last inequality by the integral of $1/t$ on $[1,2]$ and Jensen. This excludes that mode. It does not establish the spectrum of compact Wilson U(1) or supply any SU(2) dynamics.
