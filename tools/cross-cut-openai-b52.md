---
name: Pressure comparison by cutting to a common law
does: Cancel common bulk terms and bound the portion of a two-cut pressure comparison close to either deleted seam.
use_when: Two partition integrals agree on both axes of a coupling rectangle and a separate estimate on the full faces would grow with the cutoff.
kind: comparison
field: Lattice statistical mechanics
status: proved
checked: Codex derived the Wilson strip estimate by hand. Lean checks selected algebra, the sum of collar errors and the final conditional arithmetic. The remaining integral is open.
source: OpenAI math [260.09 §4, weighted graph current, inspiration only](https://github.com/openai/math/blob/25d68c071b/preprints/The-spacetime-Penrose-inequality-and-enclosing-area-September-27-2026/paper.pdf) and [260.07 §4, Uniform area transfer, inspiration only](https://github.com/openai/math/blob/25d68c071b/preprints/The-Penrose-inequality-for-maximal-asymptotically-hyperbolic-initial-data-October-5-2026/paper.pdf) and prior cross-cut sources [O(4) §3.12](https://github.com/openai/math/blob/25d68c071b/preprints/Sharp-mass-bounds-for-the-two-dimensional-O4-model-September-23-2026/paper.pdf) and [O(3) §2.5](https://github.com/openai/math/blob/25d68c071b/preprints/The-canonical-massive-continuum-limit-of-the-two-dimensional-O3-model-October-4-2026/massive-continuum-o3.pdf). New Wilson proof below.
found: 2026-12-28
---

## Statement

**CITED** This extends the library entry of the same name. For bounded exponents $H_i+tB_i$ and bounded observables $A_i$ on finite positive measure spaces, if the two means of $A_i$ agree at zero, their difference at one is the integral from zero to one of the difference of $\operatorname{Cov}(A_i,B_i)$. For nearest-neighbor $S^3$ spins with bond exponent $b\,q_x\cdot q_y$ on periodic squares of sides $n,2n$ ($n\ge4$ even), the pressure difference $4\log Z_\beta(n)-\log Z_\beta(2n)$ equals $8n^2\int_0^\beta(e_b(n)-e_b(2n))\,db$ for their respective mean bond products $e_b$.

**CHECKED** Write $H(s,t)=F_+(s,t)-F_\times(s,t)$ for the difference of two log integrals with respective bounded exponents $J+sA+tB$, agreeing on both axes. Then
\[
 H(b,b)=\int_{[0,b]^2}(\operatorname{Cov}_+(A,B)-\operatorname{Cov}_\times(A,B))\,ds\,dt .
\]
Differentiate under the integral and subtract the other three corners. This is the existing two-cut identity.

**CHECKED** New Wilson estimate in this entry. None of the listed papers asserts it. Use SU(2) Haar probability per link, $q(U)=\frac12\operatorname{Re\,tr} U$, action $1-q$ once per geometric plaquette, strength $\beta\ge1$. Let $F_j$ be log partition on a four-torus with $j$ periods doubled from $D\ge6$. In step $j=0,1,2,3$ use the next direction as time, with $N=2^j D^3$ sites per spatial slice. Take two copies of time length $D$. Wire them straight or exchange them at one time interval. Give all temporal plaquettes on that interval strength $s$ and on another interval $\lfloor D/2\rfloor$ away strength $t$, on both copies. The other plaquettes retain strength $\beta$. Thus $A,B$ are the negatives of the respective sums of unit actions. Deleting either seam allows a sheet relabeling, with unused links integrating to one. Consequently $H_j(\beta,\beta)=2F_j-F_{j+1}$.

For $1\le m\le\lfloor D/2\rfloor-1$, $0<h\le 1/480$, put
\[
 b_m=\min\left(6,\frac6m+
 \frac{(45/2)\sum_{k=1}^m1/k+6h}{\beta}\right),\qquad
 W_j=\int_{[h,\beta]^2}\partial_s\partial_t H_j .
\]
Then
\[
 \left|16F_0-F_4-\sum_{j=0}^3 2^{3-j} W_j\right|
 \le 6D^3 b_m h^4+768D^3(240h)^6 .
\]
This bounds the signed contribution from the union of the two thin strips, including their overlap.

## Why it works

**CHECKED · 1. Cancel before estimating.** Move the exchange to whichever seam has small strength $x\le h$ by interchanging labels between cuts. After deleting that seam the outside measure is common. At fixed outside links $X,Y$ on the two adjacent slices, integrate the temporal links $u_i$ of one sheet. In unit quaternions the result, up to the common constant $e^{-3Nx}$, is
\[
 K_x(X,Y)=\int\exp\left(x\sum_{ij}\langle u_i,R_{ij}u_j\rangle\right)\prod_i du_i,\quad
 R_{ij}z=X_{ij}zY_{ij}^{-1}.
\]
The sum uses one orientation per spatial bond. Define $d$ to be the sum of the two straight log kernels minus the two crossed ones. Jensen in each direction gives
$\mathbb E_\times d\le H_j(x,t)\le\mathbb E_+ d$
under the actual outside marginals. The same holds with parameters reversed.

**CHECKED · 2. Isolate the first term with a uniform remainder.** For a complex parameter $|z|\le1/240$ expand the product of $1+(\exp(z f_e)-1)$, where $f_e=\langle u_i,R_{ij}u_j\rangle$. Each difference has modulus $\le |z|e^{|z|}$. On any induced subgraph, divide its integral by that with one vertex removed. Separate the connected selected component at that vertex. For $k$ selected edges there are at most $36^k$ choices by a tour of the doubled edges. Integrating the component leaves the induced graph on the remaining vertices. By induction, deleting the other at most $k$ vertices costs a ratio of at most $2^k$. Thus the original ratio differs from one by at most $\sum_{k\ge1}(72e^{1/240}/240)^k<1/2$, starting with the empty graph. Summing the analytic logarithms of the ratios gives $|\log K_z|\le N$ throughout this disk.

A proper forest of distinct bonds with arbitrary repeated factors has an integral independent of the transports, by changing frames from the leaves. Through degree five the only transport-dependent terms are simple squares at degree four. Indeed every vertex must have even multiplicity by $u_i\mapsto-u_i$. There are no odd cycles of length at most five when $D\ge6$. The logarithm only subtracts common terms at these orders. Integrating a square uses $\mathbb E uu^\top=I/4$ four times, and the real trace of $z\mapsto LzR^{-1}$ is $4q(L)q(R)$. Thus with $l_i(P),r_i(P)$ the normalized traces of a spatial square on the two sides in copy $i$,
\[
 d=\frac{x^4}{64}\sum_P(l_1(P)-l_2(P))(r_1(P)-r_2(P))+\mathcal E,\quad
 |\mathcal E|\le \frac{4N(240x)^6}{1-240x}.
\]
This follows by Cauchy estimates for four logarithms. The leading product is bounded in absolute value by $2[(1-l_1)+(1-l_2)]$.

**CHECKED · 3. Pay for the adjacent slice by a collar.** In either wiring follow one copy away from the cut. Let $a_i$ be the expected sum of spatial actions on layer $i$, divided by $N$, starting with the adjacent layer, and $S_k=\sum_{i=1}^k a_i$. I get
\[
 \beta S_k\le (45/2) k+6x+\beta k a_{k+1},\qquad
 \beta S_k\le (45/2) k+6x+6\beta,\quad 1\le k\le m.
\]
Condition on everything except the first $k$ spatial layers and the $k$ temporal intervals from them toward layer $k+1$. These intervals are all at strength $\beta$. The weak cut links are held fixed. Use the Gibbs minimum of expected action plus entropy relative to product Haar. For any law the entropy plus these temporal actions with strength included is at least $-3kN\log Z_1$, where $Z_1=\int e^{-\beta(1-q)}du$. Indeed fixing the temporal links leaves independent chains of spatial links with one fixed endpoint. Integrating inward gives exactly this normalization.

For the trial law keep the $kN$ temporal links independent Haar. Copy the fixed last spatial slice backwards by parallel transport, then multiply each of the $3kN$ spatial targets by independent noise of density $e^{-\beta(1-q)}/Z_1$. Its entropy is $3kN(-\log Z_1-\beta e)$ for $e=\mathbb E_{\rm noise}(1-q)$. The mean noise matrix is $(1-e)I$ with $0\le1-e\le1$. Each spatial action increases in expectation by at most $4e$, each temporal one by at most $2e$. There are $3kN$ of each. After the entropy subtraction the cost per layer per site is at most $15\beta e\le45/2$. Indeed $1-q$ has tilted density proportional to $y^{1/2}e^{-\beta y}\sqrt{(2-y)_+}$ on $y\ge0$. The decreasing last factor bounds its mean by the gamma mean $3/(2\beta)$, by covariance with $y$. The cut costs at most $6Nx$. For the second trial start with a flat target on layer $k$ and copy it backwards. Discard the match to layer $k+1$ at cost at most $6N\beta$. Average the conditional comparisons.

For $M_k=S_k/k$ the first inequality gives
\[
 M_k-M_{k+1}\le\frac{45}{2\beta(k+1)}+
 \frac{6x}{\beta}\left(\frac1k-\frac1{k+1}\right).
\]
Sum through $m-1$, use the second bound at $m$, and cap by the trivial $6$. This proves $a_1\le b_m$ for each copy without any assumption on the strength of the remote cut.

**CHECKED · 4. Count corners.** Each of $H_j(h,\beta),H_j(\beta,h),H_j(h,h)$ has magnitude at most $N[b_mh^4/16+8(240h)^6]$. Their signed sum with the last corner subtracted is the omitted part. The four weights times $N$ sum to $32D^3$. This gives the claimed bound.

**CHECKED · Independent current calculation.** Here is a way to recover the fourth power without a graph expansion, for any nonnegative strength $x$ and fixed exterior. For an edge $ij$ write $v_j=R_{ij}u_j$, $f_j=u_i\cdot v_j$, $P_i=I-u_i u_i^\top$. Integrate the weighted spherical divergence of the gradient of $f_j$ at vertex $i$. Since $\Delta f_j=-3 f_j$,
\[
 3\mathbb E f_j=x\left(1-\mathbb E f_j^2+
 \sum_{k\sim i,\ k\ne j}\mathbb E\langle P_i v_j,P_i v_k\rangle\right).
\]
Conditioned on the other vertices each spin has a linear tilt of strength $0\le z\le 6x$. For the axial coordinate $T$ in that tilt,
\[
 0\le\mathbb E_z T^2-1/4\le z^2/32,\qquad
 0\le\mathbb E_z T=z(1-\mathbb E_z T^2)/3\le z/4.
\]
Indeed the untilted even moments satisfy $m_{2n+2}/m_{2n}=(2n+1)/(2n+4)$ by integrating the spherical Laplacian of $T^{2n+2}$. In the exponential series for $\int(T^2-1/4)e^{zT}$ the coefficient of $z^{2n}$, divided by the coefficient of $z^{2n-2}$ in $\int e^{zT}$, is $3/[16(n+1)(n+2)]$ for $n\ge1$. The other three eigenvalues of the second moment matrix are equal, so the same absolute deviation bound holds in every direction.

Condition at $i$ for the diagonal term. For each off-diagonal term instead fix all spins except $j,k$. These two neighbors are nonadjacent, so their conditional expectations factor. Each has norm at most $6x/4$. Thus
\[
 |\mathbb E f_j-x/4|\le (x/3)(6x)^2(1/32+5/16)=33x^3/8 .
\]
Integrating over $x$ cancels the common quadratic term in the four log kernels and gives $|d|\le(99/8)Nx^4$. This check applies without the collar. It does not recover the extra factor $b_m$.

## Limits

**CHECKED** The worst exterior really can give a volume term at order four. On even transverse periods choose all links in copy one trivial. In copy two on both faces use the central sign $(-1)^{n_2}$ on direction-one links at site $n$, and identity otherwise. Exactly the $N$ squares of orientation $(1,2)$ have opposite traces. The coefficient of $d$ is $N/16$. This tests the conditional calculation, with no assertion about the probability of this exterior.

**ARGUED** The proof controls only the deleted-cut end of the interpolation. Abelian spins also have a short-cycle expansion and a temporal normalization. A group-selective estimate must still control the rest. The argument makes no assumption of positivity for a signed covariance difference.

## Tried on

- **CHECKED** Yang–Mills (2026-12-28) — Choose $m=\min(\lfloor\beta\rfloor,\lfloor D/2\rfloor-1)$. Require $12000D^3b_m h^4\le1$ and $1536000D^3(240h)^6\le1$. Then the two discarded parts together cost at most $1/1000$. A signed sum of the remaining integrals at most $9/1000$ suffices. **ARGUED** Open. Test any proposed bound on the retained square against the fixed-background example and the weak Abelian theory. The powers in the discarded bill cannot justify replacing $h$ by a fixed positive number.
- **CHECKED** Lean checks the prefix algebra, harmonic summation from its one-step hypothesis, real trace expansion, square pairing and final pressure arithmetic in work/Transfer.lean. The entropy comparison, complex expansion, probability and integration are hand arguments. The original two-cut identity is inherited. The new strip proof above is my derivation, inspired by the separation of signed currents and bad-region costs in 260.09 and 260.07.
