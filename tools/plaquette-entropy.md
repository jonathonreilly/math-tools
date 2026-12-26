---
name: Short cycles in the entropy of noisy gauge orbits
does: Isolate the four- and five-cycle terms in the relative entropy of two heat-smoothed gauge orbits with a volume-linear remainder.
use_when: Comparing orbit densities by a global squared norm costs an exponential of the number of surviving small loops.
kind: multiscale
field: Gauge probability and finite graph expansions
status: conditional
checked: Codex derived the expansion, its probability limits and the Wilson estimate by hand. Lean checked scalar steps in work/Cycles.lean. Early dissipation is open.
source: https://arxiv.org/pdf/2612.41089v1 §4 for two-flow entropy comparison only. Original argument here using gauge-heat-window.md and LIBRARY mask-core.md.
found: 2026-12-26
---

## Statement

CHECKED by hand. This is my application. Let $G$ be a simple graph on $N$ vertices of degree at most six with no triangles. Use one orientation per edge, product Haar probability on $\mathrm{SU}(2)^{E(G)}$ and independent heat of generator $\Delta_{S^3}/3$ on each link. Let $k_x$ be the time-$t$ density from the Haar vertex gauge orbit of a configuration $x$. Set $w=e^{-t}\le1/1440$. Count each simple unoriented cycle once. Write $a_C(x)$ for the fundamental trace of its ordered holonomy, using inverses on backward edges. With relative entropy $D(p\|q)=\int p\log(p/q)$,
\[
 \left|D(k_x\|k_y)-\tfrac12
 \sum_{|C|=4,5} w^{2|C|}(a_C(x)-a_C(y))^2\right|
 \le 2B N w^{12},
\]
where one conservative constant is
\[
 B=2\cdot720^{12}+3\cdot900^6+
 360(36^4+36^5)+2^{11}5^4\,180^8 .
\]
The sum ranges over lengths four and five. On a three-dimensional periodic rectangular slice with every side at least six only elementary plaquettes occur in the sum. The estimate is uniform in the starting points.

For vertex-invariant starting laws $p,q$ and any coupling $(X,Y)$ of them, write $p_t,q_t$ for the smoothed laws. Their binary contrast satisfies
\[
 V_t=\tfrac12\int\frac{(p_t-q_t)^2}{p_t+q_t}
 \le \tfrac14\sum_{|C|=4,5}w^{2|C|}\mathbb E(a_C(X)-a_C(Y))^2+B Nw^{12}.
\]
Indeed $4V_t$ is bounded by the sum of the two directed entropies since $(a-b)\log(a/b)\ge 2(a-b)^2/(a+b)$. Mixture convexity follows from Jensen with the denominator weights.

## Why it works

**1. CHECKED. Expand the logarithm locally.** At output $v$ set
\[
 h_e=H_t(((gy)_e)^{-1}v_e)-1,\qquad
 A_F(y,v)=\mathbb E_g\prod_{e\in F} h_e ,
\]
where $(gy)_{ij}=g_i y_{ij}g_j^{-1}$ and the $g_i$ are independent Haar. The one-link kernel obeys $H_t(b)=1+2w\operatorname{tr} b+R_t(b)$ with $\|R_t\|_\infty\le12w^2$. Indeed the first spherical eigenspace has projection kernel four times the quaternion inner product, and $\sum_{l\ge2}(l+1)^2w^l\le12w^2$ here. Thus $\|h_e\|_\infty\le5w$. See [the heat calculation](gauge-heat-window.md) for the spectrum. Integrating a vertex gauge kills every support with a leaf. Every $A_F$ has zero integral in each of its selected output links and factors over vertex-disjoint components.

For a vertex set $S$ let $Z_S(s)=\mathbb E_g\prod_{e\subset S}(1+s h_e)$ at fixed $y,v$. Its value on the whole graph at $s=1$ is $k_y(v)$. For $i\in S$, divide the expansion by whether the vertex $i$ is used. The summation below is over nonempty connected supports $F$ in $S$ containing $i$, with no leaves.
\[
 Z_S=Z_{S\setminus\{i\}}+\sum_F s^{|F|} A_F Z_{S\setminus V(F)} .
\]
On $|s|\le1/(720w)$ all ratios $Z_S/Z_{S\setminus\{i\}}$ lie within $1/8$ of one. Induct from the empty graph. For $k$ edges there are at most $36^k$ supports by a rooted Euler tour of doubled edges. There are at most $k$ vertices by the degree sum. Removing the other vertices one at a time in the smaller denominator costs at most $2^k$ by induction. The sum is at most $\sum_{k\ge4}(360w|s|)^k\le1/8$. This proves nonvanishing and gives a branch of $\log Z$ vanishing at zero with absolute value at most $N$, by summing the individual logarithms. At one it is the real logarithm by positivity on $[0,1]$.

**2. CHECKED. Only intersecting pairs remain.** Cauchy's estimate bounds the terms of degree at least twelve at $s=1$ by $2N(720w)^{12}$. Through degree eleven the logarithm is
\[
 \sum_{4\le |F|\le11} A_F
 -\tfrac12\sum_{\substack{|F|+|F'|\le11\\V(F)\cap V(F')\ne\varnothing}} A_F A_{F'} .
\]
Both sums now use only connected leafless supports. Pairs are ordered and include equality. Vertex-disjoint pairs cancel against the disconnected supports of the original series. Three components would require twelve edges.

Take the expectation under $k_x$. For a single support this gives exactly $\langle A_F(x,\cdot), A_F(y,\cdot)\rangle$ in Haar measure by centering on every selected edge. In a pair term replace the output marginal by Haar. On the union of at most eleven edges its density differs from one by at most $2^{11}(5w)^4$ since all nonconstant surviving supports have size at least four. Marking a common vertex bounds the number of ordered pairs of sizes $k,l$ by $N36^{k+l}$. The replacement thus costs at most
\[
 \tfrac N2\,2^{11}(5w)^4\left(\sum_{k\ge4}(180w)^k\right)^2
 \le N\,2^{11}5^4\,180^8 w^{12}.
\]
Under Haar all unequal supports are orthogonal. The remaining single and diagonal terms of sizes at least six together cost at most $\tfrac32N\sum_{k\ge6}(900w^2)^k\le3N900^6 w^{12}$.

**3. CHECKED. Evaluate a cycle exactly.** A connected leafless support of size four or five here is a cycle. A triangle-free simple graph on four vertices has at most four edges. On a cycle of length $l$, gauge invariance leaves only the conjugacy class of the holonomy, as one may set a spanning path to identity. The holonomy of independent noisy edges has the central heat noise at time $lt$ by convolution and conjugation invariance. Every proper nonempty subset has a leaf. Hence
\[
 A_C(y,v)=\int H_{lt}((g y_C g^{-1})^{-1}v_C)\,dg-1
 =w^l a_C(y)a_C(v)+O(12w^{2l}),
\]
where $y_C,v_C$ are holonomies and the absolute error is at most $12w^{2l}$. The trace factor follows from $\int g y_C g^{-1}dg=(a_C(y)/2)I$. Under Haar $a_C(v)$ has second moment one. Thus each inner product differs from $w^{2l}a_C(x)a_C(y)$ by at most $240w^{3l}$, by multiplying out with leading factors at most $4w^l$. Including the half diagonal costs at most $360N(36^4+36^5)w^{12}$.

Together these estimates put $\int k_x\log k_y$ within $BNw^{12}$ of the sum of $w^{2l}(a_C(x)a_C(y)-a_C(y)^2/2)$. Subtract from the formula with $y=x$. The leading terms complete a square.

## Limits

CHECKED by a separate calculation on disjoint squares. Take opposite central holonomies $I$ and $-I$ on one square. The output holonomy laws there are $H_{4t}(\pm b)$, since the four independent link noises convolve. The difference is $4w^4\operatorname{tr}b+O(w^8)$. Taylor expansion of relative entropy around Haar gives half its squared norm to leading order, hence $8w^8+O(w^{12})$. Independence multiplies this by the number of squares, in agreement with the formula.

The absolute constant is large. The heat parameter $w$ must be small, so the smoothing time is long. The remainder can dominate when all short traces agree. In particular a flat center twist through a periodic cut changes winding holonomies while preserving all contractible plaquettes. A bound at early times would need control beyond this expansion. [Cycles.lean](../work/2026-12-25/b14/Cycles.lean) kernel-checks scalar steps, including the geometric bound, disjoint pair subtraction given the coefficient partition, completion of the square, plaquette inequality, late bound and finite budget. The support expansion, Haar integrations, logarithmic estimate and limit arguments are by hand.

## Tried on

- Yang–Mills mass gap (2026-12-26) — CHECKED late-time estimate for the actual Wilson law. Consider the four rectangular doublings at side $D\ge6$ even, equal $\beta>1$, no twists, with $N$ vertices on the observed spatial slice. Use conditional laws $p,q$ at the opposite slice for two independent starting slices as in [the heat comparison](gauge-heat-window.md). Average over the starts. Each of $X,Y$ then has the unconditional Wilson slice law. For $c=8/(3\pi^3)$ put
\[
 u_\beta=\big[8+\log\beta+\tfrac23\log(1/c)\big]/\beta.
\]
The expected action $s_P=1-\tfrac12\operatorname{tr}U_P$ averaged over all plaquettes is at most $u_\beta$. Indeed for a short torus of $V$ sites, require all $4V$ links to lie within angle $\beta^{-1/2}$ of identity. Each Haar probability is at least $c\beta^{-3/2}$ by integrating $(2/\pi)\sin^2\theta$ with $\sin\theta\ge2\theta/\pi$. Each of $6V$ plaquettes has $s_P\le8/\beta$ by the triangle inequality. Hence $Z_\beta\ge(c\beta^{-3/2})^{4V}e^{-48V}$. The nonnegative entropy of the Wilson density relative to product Haar gives $\beta\mathbb E\sum s_P\le-\log Z_\beta$. Translation in the time direction bounds the expected spatial sum on one slice by $6Nu_\beta$ without assuming equal side lengths. Now $(a_C(X)-a_C(Y))^2\le8(s_C(X)+s_C(Y))$ since both actions are in $[0,2]$. This proves
\[
 \mathbb E V_t\le24N e^{-8t}u_\beta + BN e^{-12t}.
\]

CHECKED consequence. Put $L=\beta/(\log\beta)^2$, $t_*=\log(N/L)/8$. As $\beta\to\infty$ assume $N/L^3\to\infty$ for each rectangle. Then $t_*$ eventually lies in the permitted range and the bound $24Lu_\beta+B\sqrt{L^3/N}$ tends to zero. In particular the part of the contrast energy from $t_*$ to infinity tends to zero in expectation. The time saved compared with $(\log N)/8$ is unbounded. For the energy $J_{[0,t_*]}=V_0-V_{t_*}$, a bound $\mathbb E J_{[0,t_*]}\le1/3100$ on all four rectangles would give $\limsup\Phi\le15/1549<1/100$ since the purity loss is at most $2\mathbb E V_0$. At finite size require $e^{-t_*}\le1/1440$ and the displayed tail upper bound at most $1/100000$ on each rectangle. With the same early bound each loss is then at most $1/1501$, enough for $\Phi\le1/100$.

ARGUED, early interval open. Test a winding statistic against the remaining interval. Its conditional-mean variance divided by two is a lower bound on $\mathbb E V_0$, so subtract the displayed tail bound before testing the proposed early budget. The late-time argument has an abelian counterpart. It supplies no group-selective control of the early interval.

- Total variation cutoff for heat observed modulo gauge (2026-12-26) — CHECKED corollary. Let $N\to\infty$ on graphs as above, $t=(\log N)/8+s$ for fixed $s$, and suppose $N^{-1}\sum_{|C|=4}(a_C(x)-a_C(y))^2\to b$. Then the total variation between the two orbit laws tends to $2\Phi_{\rm Gauss}(\sqrt b\,e^{-4s}/2)-1$ with standard normal distribution function $\Phi_{\rm Gauss}$. Thus two starting configurations with the same short traces are invisible in this window. This statement concerns independent heat, with no dynamics of the Wilson measure assumed.

CHECKED. Put $\delta_C=a_C(x)-a_C(y)$ and $S=w^4\sum_{|C|=4}\delta_C(a_C(v)-w^4a_C(y))$. Under $k_y$ the sum is centered. Under $k_x$ its mean tends to $\sigma^2=b e^{-8s}$. Under either law traces can be sampled using independent noisy edges from the fixed configuration, since the initial gauge can be removed from the outputs. The square variables have bounded dependence degree by edge sharing. Their individual variances tend uniformly to one and covariances of distinct overlapping squares tend uniformly to zero, by convergence of at most eight noise variables to Haar and integration on an unshared edge. Thus under $k_y$ the variance tends to $\sigma^2$.

For each fixed order $r\ge3$, joint cumulants vanish on disconnected tuples by factorization of generating functions. Only $O_r(N)$ connected tuples remain, giving $O_r(N^{1-r/2})$ for the cumulant of $S$. Hence moments converge to those of $Z\sim\mathcal N(0,\sigma^2)$. Exponential moments at any fixed argument are uniformly bounded. Color the squares with a bounded number of colors so each color uses disjoint edges, use Hölder across colors and independence within each color. Each centered summand is $O(N^{-1/2})$, so its exponential mean at any fixed argument is $1+O(1/N)$ by Taylor. This also gives uniform integrability for the exponential tilt.

Tilt $k_y$ by $e^S/\mathbb E_y e^S$ to obtain $Q$. Then
\[
 D(k_x\|Q)=D(k_x\|k_y)-\mathbb E_x S+\log\mathbb E_y e^S
 \longrightarrow \sigma^2/2-\sigma^2+\sigma^2/2=0 .
\]
Here five-cycles and the remainder vanish since their counts are $O(N)$ and $Nw^{10}\to0$. Jensen gives $\int\sqrt{k_x Q}\ge e^{-D(k_x\|Q)/2}$, so Cauchy–Schwarz gives vanishing total variation to $Q$. Finally $\|Q-k_y\|_{\rm TV}\to\tfrac12\mathbb E|e^{Z-\sigma^2/2}-1|$. Integrate above $Z=\sigma^2/2$ for the stated normal formula, with zero at $\sigma=0$.
