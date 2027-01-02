# A restriction on corrections in the Wilson test

**CHECKED by hand.** A correction of fixed polynomial degree in even one boundary link can save only a vanishing amount of the normalized positive-part cost as $\beta\to\infty$. This applies to the fitted angular correction in [the one-loop test](../../../work/2026-12-26/b39/wilson.md), including its optimal measurable amplitude. It is a restriction on a sufficient proof method. It gives no lower bound on the true swap defect.

## Statement

Take a periodic four-dimensional rectangular SU(2) Wilson box of volume $V$ in sites, with all sides at least three and the cut length even. Use product probability Haar, the action $\mathcal A=\sum_p(1-\mathrm{Re}\,\mathrm{tr}(U_p)/2)$ with one orientation per geometric plaquette, and weight $e^{-\beta\mathcal A}$, $\beta\ge1$. Use $G,m$ from the [four-boundary identity](wilson.md), either unchanged or averaged with a fixed simultaneous sign reversal on any subset of links. Bars cover both cases. Put
$$F=\bar G-a\bar m,\quad 0\le a\le1,\qquad M=\int\bar m,\qquad
 J(g)=\frac1M\int[F-g]_+,\qquad \|u\|_{1,M}=\frac1M\int |u|.$$
All these integrals use the four-boundary product Haar measure. Suppose $g$ is integrable and $\int g=0$. Choose **any one** boundary link. Let $p$ be integrable and, with all other variables fixed almost everywhere, a polynomial of total degree at most $k$ in the four real quaternion coordinates of that link. The coefficients can depend on every other variable. Then
$$
 J(g)\ \ge\ J(0)+\frac16\|p\|_{1,M}-\frac12\|g-p\|_{1,M}
 -4(k+1)^2\frac{276+24\log(\beta)/V}{\beta}. \tag{1}
$$

In particular for $g=p$ the gain is $o(1)$ whenever $(k+1)^2(1+\log(\beta)/V)=o(\beta)$. If $V\ge \log\beta$, a fixed positive gain forces $k+1$ at least a constant times $\sqrt\beta$ in **every** link in which the correction is polynomial. The same obstruction holds for approximations with $\|g-p\|_{1,M}=o(1)$. The degree refers to the correction in the unweighted integral, including density factors if present. A vector field of low degree multiplied by a highly concentrated density may escape the bound.

## One-plaquette estimate

**CHECKED by hand.** For any geometric plaquette use unit quaternions and chord distance. I get
$$\mathbb E_\beta|U_p-1|^2\le b_{\beta,V}:=(276+24\log(\beta)/V)/\beta.\tag{2}$$
Here are the counts and losses in the estimate.

1. Number directions in order and use coordinates from zero. A positive edge $(x,i)$ wraps if $x_i$ is the last coordinate value on that axis. Take as tree all nonwrapping edges with $x_j=0$ for $j<i$. Every nonzero site has a unique incoming tree edge along its first nonzero coordinate. Repeated decrements reach the origin. Fix those $V-1$ links to the identity. Indeed, with the gauge at the root fixed, the tree values determine the vertex gauges recursively. Conditional on the tree, the other links are multiplied on each side by fixed elements, preserving product Haar. The action is unchanged.
2. Of the $3V+1$ remaining edges, set aside one wrap per axis with all transverse coordinates zero. For every other nonwrapping edge $(x,i)$ choose the first $j<i$ with $x_j>0$, and take the square in directions $i,j$ based at $x-e_j$. The other two $j$-edges are nonwrapping and earlier in direction order. The other $i$-edge is earlier in coordinate sum. For a remaining wrap take the first $j\ne i$ with $x_j>0$ and the same square. The $j$-edges are nonwrapping and the previous wrap is earlier in transverse coordinate sum. Order all nonwraps first and then the wraps, with the four set-aside values available initially. Each chosen face has its chosen edge as its last unknown, so the $3V-3$ faces are distinct.
3. Discard other nonnegative action terms for an upper bound. Integrate these edges in reverse order. Multiplication, moving a factor around a trace and inversion preserve the one-edge integral. With $Z(b)=\int e^{-b\mathcal A}$ this gives
$$
Z(\beta/2)\le \left[\frac2\pi\int_0^\pi e^{-(\beta/2)(1-\cos\theta)}\sin^2\theta\,d\theta\right]^{3V-3}
\le(16\beta^{-3/2})^{3V-3}.
$$
Indeed $1-\cos\theta\ge2\theta^2/\pi^2$. The Gaussian integral with $\sin^2\theta$ replaced by $\theta^2$ and upper endpoint infinity gives coefficient $\pi^{5/2}/2<16$.
4. For a lower bound constrain all $3V+1$ free edges to spherical distance at most $r=\beta^{-1/2}$ from one. Each cap has probability at least $8r^3/(3\pi^3)\ge r^3/24$ by $\sin\theta\ge2\theta/\pi$ on this interval. Each plaquette has chord distance at most $4r$ from one by the product triangle inequality. The cost is half the squared chord, and there are $6V$ plaquettes. Thus
$$Z(\beta)\ge e^{-48V}(\beta^{-3/2}/24)^{3V+1}.$$
5. Jensen applied to $\mathbb E_\beta e^{\beta\mathcal A/2}$ gives
$$
\tfrac{\beta}{2}\mathbb E_\beta\mathcal A
\le\log Z(\beta/2)-\log Z(\beta)
\le 69V+6\log\beta,
$$
using $\log 24<4$ and $\log 16<3$. Translations make the expected cost of each plaquette at most $\mathbb E_\beta\mathcal A/V$, even on a rectangle. This proves (2).

## From a concentrated marginal to a cost bound

**CHECKED by hand.** Under $m/M$, any one boundary slice has exactly the spatial marginal of the stated periodic Wilson law. In the $A^2$ term this follows by gluing the two halves of each copy. Exchanging the endpoints in $B^2$ gives the same single-slice marginal. Choose a spatial plaquette through the selected boundary link $u$. The other three links give a transport $c$ with $|u-c|=|U_p-1|$. Write $z$ for all four-boundary variables except $u$. A fixed sign reversal gives at most a second centre $c'(z)$ by undoing those signs in the three-link transport and on $u$.

Take $E_z$ to be the union of the chord balls of radius $\rho=1/[2(k+1)]$ about these one or two centres. Let $E$ be their union over $z$. Markov and (2) give
$$
\frac{\int_{E^c}|F|}{M}\le\frac{\int_{E^c}\bar m}{M}\le b_{\beta,V}/\rho^2
$$
since $0\le\bar G\le\bar m$. This is an averaged estimate. No bound conditional on an atypical exterior is needed.

A chord ball on $S^3$ has spherical radius at most $\pi\rho/2$ and probability at most $\pi^2\rho^3/12\le4\rho^3/3$. Degree-$k$ restrictions have dimension $N\le\binom{k+3}3+\binom{k+2}3\le(k+1)^3$ by eliminating squares of the last coordinate. In an orthonormal basis their projection kernel has constant diagonal $N$ by rotation invariance and integration. Cauchy–Schwarz bounds its magnitude by $N$, giving $\sup_u|p(z,u)|\le N\int|p(z,u)|\,du$. Consequently
$$\int_E|p|\le(8/3)\rho^3(k+1)^3\int|p|=\tfrac13\int|p|.$$

The centered correction fixes the signed integral. The identity $2[x]_+=x+|x|$ gives
$$2M(J(g)-J(0))=\int(|F-g|-|F|)\ge
 \int|p|-2\int_E|p|-\int|g-p|-2\int_{E^c}|F|.$$
On $E$ use $|F-g|-|F|\ge-|p|-|g-p|$. Off $E$ use the reverse triangle inequality in the other direction. This proves (1). The [abstract tool](../../../tools/flux-bandwidth.md) also works away from gauge theory.

## Consequence for the proposed correction

**CHECKED.** The one-loop trial $g=CW(z)(Q^2-1/4)$ has degree at most two in a selected link, since the trace of a simple loop is linear in that link, with the other factors fixed. Therefore
$$0\le J(0)-\inf_{W\ge0}J(g)\le 36 b_{\beta,V}.$$
Even the best amplitude cannot repair a fixed positive shortfall along the cutoff sequence. If a trial of this form passes with a fixed margin, the uncorrected test eventually passes as well. This does not rule out a vanishing improvement precisely at the threshold.

**ARGUED next test.** Before fitting a field, check whether its *entire divergence*, including the Wilson density, concentrates around the local transports. Equation (1) rules out a fixed gain if that divergence is well approximated in the indicated norm by a low-degree function of one link. A score using $\bar m$ itself escapes this particular restriction. It still needs a signed estimate of its cost and a mechanism specific to the nonabelian theory. No such bound is established here.

## Verification

**CHECKED in Lean 4.33.1.** [Band.lean](../../../work/2026-12-26/b39/Band.lean) proves the two pointwise inequalities, their integrated combination with the one-third mass hypothesis and the integer counts. The integral is an abstract monotone functional with the needed sum identities supplied explicitly. Only a finite list of values matters. For an unbounded integrable list, extend those values monotonically to other functions by taking the largest listed value below the argument in pointwise order, or the smallest listed value if the set is empty. Band.log records the axiom report. The Wilson, Haar, dimension and calculus arguments remain hand proofs. [testtree.py](../../../work/2026-12-26/b39/testtree.py) independently checks the face incidences by eliminating ready faces on 16 box inputs, including one repeated size. See testtree.log. These finite checks cover neither all boxes nor the integral comparison.
