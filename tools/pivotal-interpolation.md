---
name: Binary interpolation by pivotal-weighted contacts
does: Moves a two-cluster event from distant endpoints to one deterministic edge at logarithmic entropy cost.
use_when: Opening a whole connecting path is exponentially expensive but all shorter anchor pairs connect with probability bounded below.
kind: local-to-global
field: Bernoulli percolation
status: proved
checked: CHECKED here by recomputing contact normalization, the tilted variance comparison and the forward and reverse weight cancellation.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/No-percolation-at-criticality-on-quasi-transitive-graphs-September-24-2026/paper.pdf — §§3–4, lazy search pivotal moment, interpolation along a path and inverse guesses
found: 2026-12-22
---

## Statement

**PROVED.** On a finite undirected graph with iid bond parameter $0<p<1$ and $q=1-p$, fix a simple path $x_0,\ldots,x_d$, $d\ge2$. Assume $P(x_i\leftrightarrow x_j)\ge c>0$ whenever $0<j-i<d$. For integer $s\ge1$ write $H_s(u,v)$ for distinct endpoint clusters each of size at least $s$. If $P(H_s(x_0,x_d))=\delta>0$, some deterministic consecutive pair satisfies
$$-\log P(H_s(x_i,x_{i+1}))\le C(\log(1/\delta)+\lceil\log_2d\rceil+1),$$
where $C$ depends only on $c$ and lower bounds on $p,q$.

## Why it works

**PROVED.** Start by exposing the two conditioned clusters with all incidence bits. Bisect the remaining interval whose endpoints have opposite assigned sides. A new midpoint inherits its side if exposed. Otherwise run a depth-first search toward all earlier anchors, skipping edges to reached vertices without querying them. Compute the success probability $h$ under the original product measure given this search's own prefix. Put $d_f=h_1-h_0$ for the two bit continuations. Contacts with the exposed union are forced closed. Give each such contact weight $a_f=pd_f$.

**CHECKED.** At a forced closure $h$ loses exactly $a_f$, elsewhere the expected increment is zero, and the terminal search fails. Thus the exterior expectation of $A=\sum a_f$ is the original success probability $h_*\ge c$. The expected future sum after each query is at most one, so $\mathbb E A^2\le3$. Sample the exterior and a contact with density $a_f/h_*$ against product law times counting measure. Only the new cluster incidence is used, keeping its exterior fresh.

**PROVED.** After at most $J=\lceil\log_2d\rceil$ bisections fix a descriptor (sides, holds and active indices) of probability at least $8^{-(J+1)}$. Open just the contacts on the two ancestral chains to the final edge. Reverse in descending order, guessing among queried actual open pivots with weights $b_f=qd_f$ and probability $b_f/(1+S_f)^2$, $S_f$ cumulative pivot weight through $f$. **CHECKED** these probabilities sum to at most $\int_0^\infty(1+t)^{-2}dt=1$ and $(q/p)a_f=b_f$. Thus opening leaves only a logarithmic inverse cost $2\log(1+S_f)$ per active guess and $\log^+ A$ for inactive choices.

**PROVED** the essential second moment is $\mathbb E W^2\le3$ for total queried actual open pivotal weight $W$. First moment equals the Doob variance budget $\mathbb E\sum pq d_f^2$. For an earlier open query $f$, isolate its old root from the new head and target with $f$ removed. During the head's depth-first phase let $U_0,U_1$ be probabilities of that isolation with the next edge $e$ closed or open, $U=qU_0+pU_1$. Let $\alpha$ be the probability with $e$ deleted that old root, new explored set and target are separate and the head of $e$ reaches the target. The paper's avoidance inequalities give $d_e\le\alpha/U_0$ and a conditional success increment at least $\alpha/U_1$ under isolation where $\alpha>0$. **CHECKED** the tilted variance then pays at least $pq\,U_0\alpha^2/(U U_1)\ge pq\alpha d_e$. This bounds the later pair contribution by one copy of the variance budget before doubling.

For reproduction of the entropy step, the forward density is bounded by $e^L\prod a_f$ with $L=\log(1/\delta)+(J+1)\log8+J\log(1/c)$. Writing $X=\sum\log^+ A$, $\mathbb E_\mu e^{2X}\le4^J$ implies configuration entropy $\le2L+J\log4$. The active pair transcripts read any edge at most four times. Apply [adaptive transcript entropy](adaptive-transcript-entropy.md). Under each reference pair transcript weighted by $a_f$ the integral of $1+S_f$ is at most $\mathbb E[W(1+W)]\le4$ by opening $f$. The entropy inequality for $\log(1+S_f)$ and conditional subadditivity for guessing marks thus cost $O_p(L+J)$ in total. A law supported on the final event pays at least its negative log probability.

## Limits

The depth-first phase and avoidance correlation are substantive. I did not reprove the latter or audit all inverse histories. Recomputing $h$ with all exposures included would give zero success. The constant is not uniform near $p=0,1$.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), untested.** No direct transfer. There is no identified positive connectivity representation with forced contacts and pivot monotonicity. Test those properties on a single blocked plaquette before attempting bisection.
