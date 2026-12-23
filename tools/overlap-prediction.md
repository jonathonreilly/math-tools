---
name: Compression of prediction tables on weakly intersecting sets
does: Approximate most conditional prediction advantages by a fixed dictionary independent of the observation alphabets.
use_when: Different observation sets have small intersections and the average total correlation is budgeted.
kind: counting
field: Information theory
status: proved
checked: CHECKED by Codex for the entropy decrement, shared sample dependence, clipping and counting.
source: [118 · approximation lemma, steps 1–6](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000118-secret-sharing-superlinear-shares/tex/superlinear.tex#L123-L186)
found: 2026-12-22
---

## Statement

**PROVED.** Let $J_1,\dots,J_M$ be $d$-subsets of $[T]$ with pairwise intersection size at most $d/2$. Let $S$ be a bit and $X_{t,x}$ jointly finite-valued observations, $t\in[T], x\in[u]$, all integer parameters positive. Write $X_{J,i}=(X_{t,i_t})_{t\in J}$. Suppose under a uniform independent index $i\in[u]^T$ the mean of $\sum_t H(X_{t,i_t})-H(X_{[T],i})$ is at most $\kappa-\ln2$ nats. Fix $\eta>0$, $L=\lceil e^{4\kappa/\eta}/\eta^2\rceil$. Before choosing the law one can fix binary dictionaries $\mathcal G_k$ on $[u]^{J_k}$ with
$$
\log_2|\mathcal G_k|\le2ML^2 u^{d/2}+\log_2(u^d+1).
$$
Except for at most $\lfloor\kappa/(2\eta^2)\rfloor$ indices $k$, the table $i\mapsto \mathbb E|\mathbb E[(-1)^S\mid X_{J_k,i}]|$ is within uniform mean absolute error $3\eta$ of $\operatorname{conv}(\mathcal G_k)$.

## Why it works

**PROVED.** Start with a fair bit times the product of the marginals of $(i_t,X_{t,i_t})$. KL from the true joint law is at most $\kappa$. Visit any list of distinct allegedly bad sets. Whenever a marginal on the bit and a set differs by more than $\eta$ in total variation, tilt the current law by $e^{4\eta 1_E}$ on a witnessing event with excess true mass. Hoeffding's lemma charges at most $2\eta^2$ to normalization, so KL falls by at least $2\eta^2$. A longer list must yield a close marginal before it is updated.

For this set take independent product samples for its entries (one per $t,x$ per row $\alpha\le L$) and independent samples of the exterior (one per column $\beta\le L$). The unnormalized tilt $w$ is between one and $e^{2\kappa/\eta}$. Form the row mean of the absolute column mean of $(w(0)-w(1))/2$. Take all threshold cuts of such tables, allowing each earlier event for each bit and sample pair to be an arbitrary truth table on its intersection with the current set. This defines the dictionary.

**CHECKED.** Each of the two sampling errors costs at most $e^{2\kappa/\eta}/(2\sqrt L)$ in expectation. Shared columns require only conditional expectation and the triangle inequality. Division by the normalization costs at most one. Replacing the true marginal costs $2\eta$. Clip at one and integrate thresholds to get a convex mixture. There are at most $2ML^2$ small truth tables and at most $u^d+1$ cuts per resulting table.

## Limits

The exception count may exhaust the family. The dictionary cost is exponential in $\kappa/\eta$. The whole prediction table is controlled in mean, with no pointwise error guarantee. I did not check the source's final asymptotic counting reduction.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), untested.** Use a common binary flux marker and many sparse patch sets on a middle slice after [Latin reveals](latin-reveal.md). To disprove weak dependence one needs prediction tables far from every such mixture. If constant predictions already fit or $2ML^2u^{d/2}\ge u^d$, stop. No physical gap follows from this compression alone.
