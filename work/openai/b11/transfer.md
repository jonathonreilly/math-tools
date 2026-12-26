# How much of a transfer trace can finite probes miss?

**CHECKED · Conditional hand argument, 2026-12-22.** One bounded cube defect at half the side controls the total number of states weighted by a half-period transfer on **all four** rectangles. With that bound, estimating a missing trace reduces to estimating the largest missed quadratic form. This is my application of the [observation principle](../../../tools/observation-transfer.md) from [371, §5.4](https://github.com/openai/math/blob/25d68c071b/preprints/Stable-Self-Similar-Blowup-for-a-Supercritical-Defocusing-Schrodinger-Equation-on-the-Torus-September-24-2026/paper.pdf). The manuscript makes no Wilson claim.

**ARGUED · Start here for measurements.** The [trial-vector version](../../../tools/probe-trace.md) removes the need to know the top eigenpair. It applies the same one-anchor argument below. Use the centered version here when the vacuum is identified or when testing for missed symmetry sectors.

## One smaller cube suffices

**CHECKED** Fix the coupling throughout. Require even $D\ge6$. For each axis and spatial shape used below assume a common positive self-adjoint transfer $T$ for the different time lengths, $Z(t)=\operatorname{Tr}T^t$, finite and positive for the lengths used. Write $Z_j$ for the partition function with $j$ sides $2D$ and $4-j$ sides $D$. Put $Z_-=Z((D/2)^4)$ and

$$
 \Phi(D)=16\log Z_0-\log Z_4,\qquad
 \delta_j=2\log Z_j-\log Z_{j+1},\qquad
 \Phi(D)=\sum_{j=0}^3 2^{3-j}\delta_j .
$$

In step $j$ take the axis being doubled as time. Remove **one** normalized top eigenvector, with eigenvalue $\lambda_0>0$, and work on its orthogonal complement. Define
$$
 A_j=(T/\lambda_0)^{D/2},\qquad
 B_j=\operatorname{Tr} A_j,\qquad R_j=\operatorname{Tr} A_j^2 .
$$
Keep all multiplicities, including other top vectors. Since $0\le A_j\le I$,

$$
 \log(1+R_j)\le\delta_j=2\log(1+R_j)-\log(1+\operatorname{Tr}A_j^4)\le 2R_j .
$$

Let $t_j$ be the defect of doubling time from $D/2$ to $D$ on this **same** spatial shape. Then $\log(1+B_j)\le t_j$ and $\delta_j\le t_j$. For the latter put $m_k=1+\operatorname{Tr}A_j^k$. Two Cauchy inequalities $m_2^2\le m_1m_3$ and $m_3^2\le m_2m_4$ give $m_2^3\le m_1^2m_4$, the required comparison after taking logs.

Define the total cost $d_j=2^{4+j}\log Z_- -\log Z_j$. Starting from the half cube, double each spatial side to its indicated value, and time **last**. Each edge cost $2\log Z(t)-\log Z(2t)$ is nonnegative because $\sum x_i^2\le(\sum x_i)^2$ for nonnegative eigenvalue powers. In the telescoping sum the last edge has coefficient one. Thus $t_j\le d_j$. Now
$$
 d_0=\Phi(D/2),\qquad d_{j+1}=2d_j+\delta_j\le3d_j.
$$
In particular $\Phi(D/2)\le S$ alone gives
$$
 B_j\le \exp(3^j S)-1,\qquad j=0,1,2,3 .
$$
The upper bound can be enormous. Its value here is uniformity in the cutoff. The argument never assumes smallness of $\Phi(D)$.

## A test with no commutation assumption

**CHECKED** Let $P$ project orthogonally onto any finite list of centered probes in this complement, $Q=I-P$, $A=A_j$, $q=\|QAQ\|$, $V=\operatorname{Tr}(PA^2)$. Then
$$
 \boxed{\quad q^2\le R_j-V\le q B_j.\quad}
$$
Indeed $R_j-V=\|QA\|_{\rm HS}^2\ge\|QAQ\|^2$. For the upper bound, factor $QA=(QA^{1/2})A^{1/2}$ and use $\|QA^{1/2}\|^2=\|QAQ\|$. Independently, each eigenpair $(x,e)$ with $\|e\|=1$ gives $x\|Qe\|^2\le q$ by compressing $A\ge x|e\rangle\langle e|$. Multiply by $x$ and sum. For probes given as columns of $W$, $V=\operatorname{tr}[(W^*W)^\dagger W^*A^2W]$ using the Moore–Penrose inverse. Dependent probes are allowed. The normalization uses the true top eigenvalue.

A finite sufficient test is
$$
 \sum_{j=0}^3 2^{3-j}\big[V_j+q_j(\exp(3^jS)-1)\big]\le1/200.
$$
In particular $1/3000$ per bracket suffices. Without the half-period bound, $N$ unobserved eigenvalues $1/\sqrt N$ give $q\to0$ and $R=1$. With a single invisible eigenvalue one the observed trace can vanish while the omitted trace stays one.

## What to try in physical units

**CHECKED** Fix a physical side and a common infinite sequence of cutoffs $k$ satisfying the half-side hypothesis. For each shape take increasing probe spaces $P_{j,k,m}$ of finite rank at each $m$. The two-sided inequality gives the equivalence
$$
 \lim_{m\to\infty}\limsup_{k\to\infty}q_{j,k,m}=0
 \quad\Longleftrightarrow\quad
 \lim_{m\to\infty}\limsup_{k\to\infty}(R_{j,k}-V_{j,k,m})=0 .
$$
Thus **no rate in $m$** is needed if the limiting visible bound is strict. If the left side holds for each shape and $\sum_j 2^{3-j}\lim_{m\to\infty}\limsup_k V_{j,k,m}<1/200$, then $\Phi(D)\le1/100$ eventually along that sequence. Exhausting each individual lattice before taking the cutoff limit would prove nothing. Equivalently, the first condition rules out a sequence $m,k\to\infty$ with unit vectors orthogonal to the first $m$ probes and a half-period quadratic form bounded away from zero.

**CITED · Scope.** The team record in LANE, cmtev-skeleton-r1.md, S1b, S9 and S14, reports a finite anchor on the fixed-observable family at $D/2=nL^k$ for a sufficiently large admissible $n$ fixed in advance. This suggests $D=2nL^k$ with the same construction witnesses and $\beta$ at every shape. This uses only one anchor. I did not replay its proof or certify the matching of witnesses. The consumer there reaches the selected scalar hierarchy. For the October full-field route S1a and S10 one must supply the input on that route's own cofinal periods and arbitrarily fine good meshes, subject to its side restrictions. The bound on one family does not transfer by matching a leading beta function.

## A fast way to reject the wrong probes

**CHECKED** Suppose a spatial center flip $U$ is a unitary involution commuting with $T$, the chosen top vector is even and all probes are even. Then the odd subspace lies in $Q$. Set $Z^{\rm tw}_j=\operatorname{Tr}(UT^D)$ on the full space. Since $(I-U)/2$ projects onto that subspace,

$$
 R_j-V\ \ge\ (1+R_j)\frac{1-Z^{\rm tw}_j/Z_j}{2}.
$$

On a periodic SU(2) lattice, multiplying every spatial link through a fixed transverse seam by the central element $-I$ preserves each plaquette weight when applied to every time slice. It acts trivially on contractible Wilson loops and changes the sign of a loop winding once transversely. With an even vacuum, contractible-loop probes alone therefore face the displayed test. A twisted deficit bounded below on a subsequence rules out their uniform exhaustion, even if the deficit is small enough to allow a gap. This rejects that probe choice only.

**ARGUED** Include winding sectors before attempting the observation inequality. Next look for bounded-energy states orthogonal to the enlarged probes. The trace comparison itself also works for U(1). A successful mechanism has to distinguish the dynamics in the visible trace or in the control of omitted modes. A center argument alone would also miss centerless simple groups. Neither estimate has been proved here for the weak Wilson family.

**CHECKED · Formal scope.** [Checks.lean](../../../work/openai/b11/Checks.lean) checks telescoping and numerical weights. [Trace.lean](../../../work/openai/b11/Trace.lean) checks the ordered-ring consequences of the two moment inequalities, the one-anchor induction, the finite eigenvalue sum given $x\|Qe\|^2\le q$, and the threshold. The operator hypotheses, spectral comparison, analytic limits and Wilson application are hand arguments or stated conditions. The library's two-lag-slack entry bounds an operator by a Schur complement. Its affinity-compression entry compares two report laws assuming a trace bound. Here the output is missed trace and the half-time bound comes from a smaller cube.
