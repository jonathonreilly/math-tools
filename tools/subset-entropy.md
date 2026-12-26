---
name: Entropy comparison by independent subset exposure
does: Remove an unknown assignment marginal from a random-order entropy bound at an explicit relative entropy cost.
use_when: A permutation or exclusion constraint reveals a random set containing the selected coordinate.
kind: comparison
field: Permanents and information theory
status: proved
checked: CHECKED the pair variance inequality, entropy integration, heavy-coordinate split and two-point equality.
source: https://arxiv.org/pdf/2612.40351v1 §§2–4.1, Lemmas 2.2 and 2.4, Proposition 2.5 and (4.1)–(4.3), pp. 5–9
found: 2026-12-26
---

## Statement

**PROVED.** On a nonempty finite set take a strictly positive probability $a$ and any probability $p$. Form $S_t$ by retaining coordinates independently at rate $t\in(0,1)$ and write $p(S)=\sum_{i\in S}p_i$. Use natural logs and zero terms for zero mass. Put $\eta(x)=-x\log x$. For $w(t)=1$ or $1-t$, define
\[
L_w(p)=\int_0^1 w(t)\mathbb E\eta(p(S_t))\,dt/t,\quad
B_j^w(a)=\int_0^1 w(t)\mathbb E[\log a(S_t)\mid j\in S_t]\,dt,
\quad c=1-\int_0^1w(t)(1-t)\,dt .
\]
Then $c=1/2$ or $2/3$, respectively, and
\[
-D(p\|a)-L_w(p)\le \sum p_j B_j^w(a)-cD(p\|a)
\le c\log\sum a_j\exp(B_j^w(a)/c).
\]
For a positive row-stochastic square matrix the log permanent is at most the sum over rows $a$ of $\max_p[-D(p\|a)-L_1(p)]$.

## Why it works

**CHECKED.** For positive probabilities $r$ and $\sum h_i=0$, set $z_i=h_i/r_i$. Subtract $h(S)^2/r(S)$ from $\sum_{i\in S}r_i z_i^2$. The result is $\sum_{i<j\in S}r_ir_j(z_i-z_j)^2/r(S)$. Dropping the denominator on nonempty sets and averaging retains at least $t^2\sum h_i^2/r_i$. Along $r=a+\theta(p-a)$ integrate twice to get
\[
\mathbb E[p(S_t)\log(p(S_t)/a(S_t))]/t\le(1-t)D(p\|a).
\]
Both first-order terms at zero cancel. Two coordinates give equality by considering the two singletons and the full set. Split off $\log a(S_t)$ and optimize against the Gibbs tilt. **CITED** the random-order entropy argument bounds a permutation's conditional surprise using each row marginal renormalized on unused columns. Averaging a uniform reveal order gives the above $L_1$ penalty under the permanent Gibbs law.

**CHECKED.** Split $p=(r,(1-r)q)$ with $0\le r<1$. Conditioning on inclusion of the first coordinate and using the chord of $\eta$ from $r$ to $1$ gives
$L_1(p)\ge H_2(r)/2+(1-r)L_{1-t}(q)$, with binary entropy $H_2$. This explains the second weight. **PROVED** the paper uses a further scalar analysis to get the sharp row bound $\sqrt2\prod_j(1-a_j)^{1-a_j}$ after exponentiation. I did not audit all its decimal inequalities.

## Limits

The channel contraction is known. The gain here is paying for the unknown marginal while retaining its exposure penalty. The subset law matters. Revealing disjoint labels can preserve all information. A fixed positive error per row is extensive.

## Tried on

- **CHECKED — Yang–Mills (2026-12-26).** Dimension-weighted spin addition by a fundamental has a common output for adjacent spins in the same parity class. The global version fails on spins 0 and 2, which have disjoint outputs. **ARGUED** try only on a restricted conditional law with a uniform estimate for the exceptional mass. See the transfer tests in the reading ledger. No such Wilson law is established.
