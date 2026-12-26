---
name: Relative entropy of overlapping adaptive transcripts
does: Bounds the summed relative entropy of many adaptive searches using a read multiplicity bound only on the selected law.
use_when: Searches share data, their query paths are random and the observed multiplicity can correlate with the bit.
kind: concentration
field: Information theory and percolation
status: proved
checked: CHECKED here by recomputing the priority polynomial, an extremizer, a bounded-test extension and a linear bound under balanced selection.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/No-percolation-at-criticality-on-quasi-transitive-graphs-September-24-2026/paper.pdf — §3, entropy of overlapping transcripts, used in §4 for the two ancestral chains
found: 2026-12-22
---

## Statement

**PROVED.** Let $\mu$ be the Bernoulli($p$) product law on finitely many bits, $0<p<1$, and $Q$ any law on them. For finitely many deterministic terminating query algorithms, each reading any bit at most once, let $Q_i,\mu_i$ be laws of the ordered transcript including answers and stopping. On every configuration in the support of $Q$ suppose no bit is read by more than $a\ge1$ algorithms. Then in nats
$$\sum_i D(Q_i\|\mu_i)\le \frac{a^2}{2p(1-p)}D(Q\|\mu).$$

**CHECKED · Variant.** For finite product coordinates with arbitrary finite alphabets and $Q\ll\mu$, let each pre-query node $h$ test a deterministic $g_h$ of the next coordinate with $0\le g_h\le1$. Then
$$\sum_h Q(h)\big(\mathbb E_Q[g_h\mid h]-\mathbb E_{\mu_e}g_h\big)^2\le(a^2/2)D(Q\|\mu)$$
where $e$ is the queried coordinate and the sum includes all algorithms' nodes. This version controls biases, not full transcript entropy.

## Why it works

**CHECKED.** Run the algorithms in independent uniform priority order, caching answers. For each fixed order the chain rule charges at most $D(Q\|\mu)$ to all fresh queries. At each such query Pinsker gives at least twice the squared bias of the relevant test, since the product reference is still fresh. Let $K_e$ count the users on the actual configuration. Conditional on visiting a given local node and that algorithm having priority $t$, the weighted bias is
$$z_h(t)=\mathbb E_Q[(g_h-\mathbb E_{\mu_e}g_h)(1-t)^{K_e-1}\mid h].$$
Indeed all other users have to come later. Pool all global histories that reach this node fresh. Cauchy–Schwarz lower bounds their squared-bias charge by $Q(h)z_h(t)^2$ since their mass is at most $Q(h)$. Do not factor the two random terms inside $z_h$.

Degree is at most $a-1$ under $Q$. In the orthonormal shifted Legendre basis the squared values at zero are $2j+1$, whose sum through $a-1$ is $a^2$. Thus $|z_h(0)|^2\le a^2\int_0^1 z_h^2$. Sum and apply the global budget. In the binary case $g_h=X_e$ and $\log t\le t-1$ give $d(r\|p)\le(r-p)^2/[p(1-p)]$ at each node. The local chain rules give the first assertion.

### When a linear overlap cost suffices

**CHECKED · Additional deduction by hand.** In the finite-alphabet setting define $r_h$ to be the answer law at node $h$ under $Q$, $m_h=\mathbb E_Q[1/K_e\mid h]$, and
$$r_h^*(x)=r_h(x)\,\mathbb E_Q[1/K_e\mid h,X_e=x]/m_h$$
on its support. Omit nodes of zero mass. Then
$$\sum_h Q(h)m_h D(r_h^*\Vert\mu_e)\le D(Q\Vert\mu).$$
In particular, if the conditional expectation in the numerator is **constant in the answer** at every node, then $\sum_i D(Q_i\Vert\mu_i)\le aD(Q\Vert\mu)$ for arbitrary finite product references. For approximate balance, let $\epsilon_h$ be the total variation distance between $r_h$ and $r_h^*$. With $\Delta_h$ the original test bias,
$$\sum_h Q(h)(|\Delta_h|-\epsilon_h)_+^2\le (a/2)D(Q\Vert\mu).$$

To see this, first condition on the complete input under $Q$. Among the $K_e$ algorithms reading $e$, the given one is first with probability $1/K_e$. Thus the mass of global histories reaching $h$ fresh, averaged over orders, is $Q(h)m_h$, and their pooled answer law is exactly $r_h^*$. Under the product reference each such history still uses $\mu_e$. By convexity in the first argument, pooling the fresh KL charges can only decrease their sum. The chain rule pays for that sum once. Now $m_h\ge1/a$. Under exact balance the local chain rules give the linear bound. Otherwise use Pinsker on the pooled distribution and the total variation error for a $[0,1]$ test. This derivation uses selection under $Q$ throughout. Being independent of the selector under the reference alone is insufficient.

## Limits

**CHECKED · Sharpness at a single node.** Even the transcript structure allows the entire factor $a^2$ in the endpoint step. Write $L_j$ for the orthonormal shifted Legendre polynomials on $[0,1]$ and expand
$$R(t)=\sum_{j=0}^{a-1}L_j(0)L_j(t)=\sum_{k=0}^{a-1}c_k(1-t)^k,\qquad S=\sum_k|c_k|.$$
Take a fair product reference on a bit $X$ and $a-1$ selector bits. The first algorithm immediately reads $X$. Each other algorithm reads its own selector and reads $X$ only if selected. Under $Q$ choose $k$ with mass $|c_k|/S$, set the first $k$ selectors to one and the rest to zero, and set $X=\mathbf1_{c_k>0}$. At the first algorithm's initial node, $K_X=1+k$ and $z(t)=R(t)/(2S)$. Since $R(0)=\int_0^1 R^2=a^2$, the endpoint inequality is an equality. For $a=2$ choose $(X,\text{selector})=(1,1)$ with probability $3/4$ and $(0,0)$ otherwise. Then $z(t)=1/4-3t/8$ and $z(0)^2=1/16=4\int_0^1 z(t)^2\,dt$. This establishes sharpness of **one step**. The selector queries also consume entropy, so it leaves open the optimal dependence of the full bound on $a$.

The bound deteriorates quadratically in overlap. Multiple reads within one algorithm must first be cached. Coarse transcripts cannot justify a bound on unseen multiplicity. The entire interpolation application has not been independently verified.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open.** Condition on links outside one color class with at most one free link per plaquette, so the remaining link laws factor. For finite partitions of those links use the variant on bounded local diagnostics of an exceptional two-replica sample. Test whether $a^2\log(1/P(E))$ is small compared with the number of trials under the same conditional reference. Common boundary reads or a rare exterior can consume the entire budget. No contraction follows merely from estimating the conditional biases.
- **ARGUED · Percolation on dependent media (2026-12-22), untested.** Apply to latent independent inputs if every examined cluster can be decoded with bounded input overlap. Long coding radii are the first obstruction.
