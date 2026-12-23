# The spin cutoff for a full Wilson time slice

**CHECKED by hand.** This is an application worked out for this reading batch. It concerns the normalized **full periodic trace** and a projection in the original link coordinates. It does not estimate how much of that trace belongs to the first eigenvector. The [rank argument](../../../tools/rank-cost.md) prompted the question of which common row spaces can even carry mass. The [imaginary shear argument](../../../tools/imaginary-shear.md) suggested evaluating a real family of probes off the real axis. Neither paper states a Wilson bound.

## Claim

Take a four-dimensional rectangular lattice torus, every period at least three, temporal period $d$, $N$ positively oriented spatial links on each time slice and $V=dN/3$ vertices. Use normalized Haar measure on SU(2) links and weight $\exp(\beta\,\mathrm{Re}\,\mathrm{tr}(U_p)/2)$ for each geometric plaquette, $\beta\ge 2$. Write $T$ for the symmetric one-step transfer, with half the spatial weight at each end and temporal links integrated. Use the whole link space, with the gauge projection in $T$. We use the positive, trace-class transfer representation $Z_d=\operatorname{Tr}T^d$ (CITED lane skeleton r1, S10 and S12). There is no twist or extra sector projector.

Put $A=T^d/Z_d$ and let $Q$ be the product over the slice of the one-link Peter–Weyl projections onto representation **dimensions** $1,\ldots,J$, with integer $J\ge1$. Equivalently the largest retained spin is $(J-1)/2$. Define
\[
 w=\operatorname{Tr}(QA),\qquad
 R=\frac{\operatorname{Tr}((QTQ)^d)}{Z_d},\qquad
 s_\beta=\frac{1+\log(\beta)/V}{\beta}.
\]
Then
\[
 \boxed{w^d\le R\le w.} \tag{1}
\]
For $1\le k\le \lfloor N/15\rfloor$, with an absolute $C$,
\[
 \boxed{\sqrt{w}\le
 \sqrt{Cs_\beta+k e^{-\beta}}+
 \exp\big(-k\,2^{-22J}/4\big).} \tag{2}
\]
For every real $s>0$,
\[
 \boxed{1-w\le 4N\exp\big(6\beta(\cosh(s/2)-1)-Js/2\big).} \tag{3}
\]

**Consequence.** Suppose $\beta\to\infty$ and for some constants $0<a\le b<\infty$ we have $a\beta\le\log N$ and $\log(Nd)\le b\beta$. There are $c_-,c_+>0$ depending only on these growth constants such that

- $J\le c_-\beta$ implies $w,R\to0$.
- $J\ge c_+\beta$ implies $w,R\to1$, with exponentially small loss.

Indeed choose $0<\gamma<\min(a,1)$, $k=\lfloor e^{\gamma\beta}\rfloor$ and $0<c_-<\gamma/(22\log 2)$. For the other direction take $s=2$ and $c_+>b+6(\cosh 1-1)$. Use $1-w^d\le d(1-w)$. Thus the order of the cutoff for retaining the full trace on these tori is linear in $\beta$. The constants need not be sharp. This conclusion uses only the stated volume growth, with no assumption of a mass gap.

## 1. Projection at every step

**CHECKED.** Let $\lambda_j,u_j$ be the eigenvalues and orthonormal eigenvectors of $T$ and write $q_j=\|Qu_j\|^2$. The operators $QTQ$ and $M=T^{1/2}QT^{1/2}$ have the same positive eigenvalues by factoring them as $X^*X$ and $XX^*$. Convexity of $x^d$ on $x\ge0$ first in the spectral measure of $M$ at each $u_j$, then with weights $\lambda_j^d/Z_d$, gives
\[
 R=\operatorname{Tr}(M^d)/Z_d
 \ \ge\ \sum_j\lambda_j^d q_j^d/Z_d
 \ \ge\ \Big(\sum_j\lambda_j^d q_j/Z_d\Big)^d=w^d.
\]
For the upper bound take an eigenbasis of $QTQ$ **inside** $\operatorname{ran}Q$. For each unit vector $v$ of this basis, $\langle v,Tv\rangle^d\le\langle v,T^dv\rangle$. Sum to get $R\le w$. These inequalities do not require $Q$ to commute with $T$.

## 2. Many links must simultaneously avoid unlikely caps

**CHECKED.** In one spatial direction every link has at most four other parallel links sharing a spatial plaquette. Greedy selection from $N/3$ such links gives at least $N/15$ links, no two on one plaquette. Mark any $k$ of them. Identify SU(2) with the unit sphere in $\mathbb R^4$. For a marked link $u$ write the four spatial plaquette traces, normalized by two, as $h_j\cdot u$ with unit vectors $h_j$. Their sum vector $H=\sum_j h_j$ depends only on the unmarked links of the slice.

Let $\nu$ denote the ordinary time-slice law. It has density $\int |B(x,y)|^2\,dy$ for $B=A^{1/2}$ by the trace identity in [coverage, §2](../../../coverage/2026-12-22.md). The plaquette estimate in [coverage, §3](../../../coverage/2026-12-22.md) gives
\[
 \mathbb E_\nu(4-|H|)\le\mathbb E_\nu(4-H\cdot u)\le C_0s_\beta .
\]
Call a marked link good if $|H|\ge3$. With probability at least $1-2C_0s_\beta$ at least half are good, by Markov's inequality for the number of failures. This does not require independence.

At a good link set $z=(H/|H|)\cdot u$. Condition on every other link of the full torus. The exponent depending on $u$ is $\beta(|H|z+G\cdot u)$ with $|G|\le2$ from the two temporal plaquettes. On $z\le-5/6$ it is at most $-\beta/2$. On $z\ge5/6$ it is at least $\beta/2$. The caps have equal Haar mass. Thus the conditional probability of the negative cap is at most $e^{-\beta}$. The event $E$ that at least half are good and **all good marked links** avoid their negative caps depends only on the slice. A union bound gives
\[
 \nu(E^c)\le 2C_0s_\beta+k e^{-\beta}.
\]

**Band limitation forces leakage.** For any function $f$ on one link in the retained span and any unit direction defining $z$,
\[
 \int_{z\le -5/6}|f|^2\,du\ \ge\ 2^{-22J}\int |f|^2\,du. \tag{4}
\]
Here is an elementary interpolation proof to keep uniformity in the direction explicit.

- CITED the dimension-$n$ coefficients are polynomials of degree $n-1$ in the four real coordinates, from the symmetric power of the fundamental representation. Average $|f|^2$ in the other coordinates at fixed $z$, writing them as $\sqrt{1-z^2}\,\omega$ on a unit two-sphere. Odd powers in $\omega$ integrate to zero. The result $p(z)$ is nonnegative of degree at most $m=2J-2$. Haar integration uses density $2\sqrt{1-z^2}/\pi$.
- On $[-15/16,-7/8]$, inside the cap, that density is at least $1/8$. Take $m+1$ alternating subintervals of equal length $r=1/(32(m+1))$ among the $2(m+1)$ equal parts. In each choose a node where $p$ is at most $8/r$ times the cap integral. Nodes $i,j$ are separated by at least $r|i-j|$.
- In Lagrange interpolation on $[-1,1]$ each numerator is at most $2^m$ in absolute value. The $i$th denominator is at least $r^m i!(m-i)!$ with indices from zero. Summing bounds the supremum by $(8/r)(4/r)^m/m!$ times the cap integral. For $m\ge1$, $m!\ge (m/e)^m$ by integrating $\log x$, so $(4/r)^m/m!\le (256e)^m\le 2^{10m}$. This last bound also holds for $m=0$. Now $256(m+1)2^{10m}\le2^{22J}$. This proves (4).

Fix the unmarked links. The list of good links and their cap directions are now fixed. For a vector in $\operatorname{ran} Q$, apply (4) successively with all other coordinates held fixed. Each good link contributes a factor at most $1-2^{-22J}$ to the upper bound for the mass avoiding all its caps. If there are too few good links the event is empty. Thus
\[
 \|1_E Q\|_{\rm op}\le(1-2^{-22J})^{k/4}.
\]
The order of conditioning matters. No assumption that the marked links are independent under $\nu$ was used. Since $\|B\|_{\rm HS}=1$, splitting the output of $B$ on $E$ gives
\[
 \sqrt w=\|QB\|_{\rm HS}
 \le\|Q1_E\|_{\rm op}+\|1_{E^c}B\|_{\rm HS}
 \le e^{-k\,2^{-22J}/4}+\sqrt{\nu(E^c)}.
\]
This proves (2).

## 3. Imaginary translations give a tail with no partition-function loss

**CHECKED.** Choose one link. Let $P_n$ be its isotypic projection of dimension label $n$ (all copies), and $a_n=\operatorname{Tr}(P_n A)$. These numbers are nonnegative and sum to one. Translate the link on the left by a conjugate of $g_t=\operatorname{diag}(e^{it},e^{-it})$, and average over the conjugating matrix with Haar law. For real $t$ the trace of this averaged translation against $A$ is
\[
 F(t)=\sum_{n\ge1}a_n\,\frac1n\sum_{j=0}^{n-1}e^{i(n-1-2j)t}.
\]
This follows from Schur averaging and the weights of a symmetric power. There is no assumption of invariance under a rotation of just this link.

In the kernel trace, write the two arguments of the chosen link as $g_{-t/2}u$ and $g_{t/2}u$ with the same conjugation understood, all other endpoint coordinates identical. This is an ordinary Haar change of variable for real $t$. The integral of the split kernel defines an entire function of $t$ on this finite lattice. Indeed every affected normalized plaquette trace on the real axis has the form $a\cos(t/2)+b\sin(t/2)$ with real $a,b$ and $|a|\le1$. Continue that polynomial in sine and cosine, including for inverse links. The operation is on the real-axis expression before continuation. At $t=is$ the change in its real part is $a(\cosh(s/2)-1)$. The four spatial plaquettes occur twice with weight $1/2$, and each end has one adjacent temporal plaquette of weight one. The other plaquettes are unchanged since $d\ge3$. Comparison pointwise to the positive integrand at zero gives
\[
 |F(is)|\le \exp(6\beta(\cosh(s/2)-1))F(0),\qquad F(0)=1.
\]
The real-axis character series converges absolutely. Its Fourier coefficients are nonnegative sums of the weights $a_n/n$. The entire continuation is periodic by uniqueness. Shifting the Fourier integrals to heights $\pm(s+1)$ gives absolute convergence at $is$, so one may regroup the nonnegative terms there. The symmetry of the weights allows either sign of $s$.

For $n>J$, at least $n/4$ of the weights $n-1-2j$ are at least $J/2$ (take $0\le j<\lceil n/4\rceil$). Therefore $F(is)\ge e^{Js/2}\sum_{n>J} a_n/4$. This bounds the one-link tail. The projections at distinct links commute, so the complement of their product is bounded by the sum of their complements. Taking the trace against $A$ gives (3).

**One-link check.** If $J\le12\beta$, take $s=J/(6\beta)$. The series for $\cosh x$ gives $\cosh x-1\le x^2$ on $[0,1]$. The single-link tail is at most $4e^{-J^2/(24\beta)}$. In combination with the single-link small-spin bound in coverage, the scale on one link is $\sqrt\beta$ when $\log\beta/V$ is bounded. A one-link error cannot be used unchanged on the full slice.

## 4. Error budget for the two boxes

**CHECKED.** For each cube of side $d=D,2D$, write $N_d=3d^3$ and $Z_d^Q=\operatorname{Tr}((Q T Q)^d)$ with that box's transfer matrix and the same $\beta,J$ on both. For example take
\[
 J\ge \left\lceil 6\beta(\cosh 1-1)+\log(25600\,D N_{2D})\right\rceil .
\]
Then (3) at $s=2$ gives $1-w\le1/(6400D)$ on both boxes. By (1) and $-\log(1-t)\le2t$ for $0\le t\le1/2$,
\[
 0\le\log Z_d-\log Z_d^Q\le\frac{2d}{6400D}.
\]
Thus for $\Phi=16\log Z_D-\log Z_{2D}$ and its compressed counterpart $\Phi^Q$,
\[
 -1/1600\le\Phi-\Phi^Q\le1/200.
\]
Proving $\Phi^Q\le1/200$ would suffice. The projection here compresses the original transfer matrix at each step. Truncating the plaquette density itself changes the argument.

**ARGUED limit.** The cutoff removes an infinite tail at controlled cost. Even before imposing gauge symmetry the retained dimension is $(\sum_{n=1}^J n^2)^{N_d}$. Equations (1)–(3) give no useful rank bound inside it. A similar competition between cap concentration and Fourier resolution occurs for circle-valued links. This does not distinguish weak SU(2) from weak U(1). The low-cost part of the rank argument still needs a group-sensitive estimate, uniform as the volume grows. CITED for context, the lane's gap-vir-down-e1band-obstruct, “The surviving estimate”, discusses a linear spin cutoff for a different observable with eigenvectors kept exact. No priority claim.

**CHECKED scope of formal work.** [Spin.lean](../../../work/2026-12-22/b00/Spin.lean) and kernel receipt cover the weight count, two cap inequalities, final integer interpolation loss, supporting line of each positive integer power, and last pressure arithmetic. They use propext, Classical.choice and Quot.sound. The measure, representation, analytic continuation, interpolation and spectral arguments here are hand proofs. They have not been independently reviewed.
