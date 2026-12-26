---
name: A common midpoint rate for a dense set of fields
does: Infers a gap in a specified limiting Hilbert space from one long-separation bound per field and period.
use_when: The continuum limit is taken on tori first and the full thermal trace includes states invisible to fixed observables.
kind: decay-and-gaps
field: Euclidean field theory
status: conditional
checked: Codex · Checked centering of the spectral sum, interpolation at a positive anchor and exclusion of spectral weight. The needed uniform rate is open.
source: https://github.com/zainkhan20078-spec/yang-mills-mass-gap-attempt/blob/1d284b2a4f3fb6a4ffd0407a2b10fc3101ee3d98/Zain-Khan-Yang-Mills-paper.pdf §5, Theorem 5.3 and condition Mid, p. 6
found: 2026-12-26
---

## Statement

**PROVED as an implication.** In a common limit theory let $H\ge0$ be self-adjoint, $H\Omega=0$ with $\|\Omega\|=1$. For a family of fields let $v_F$ be their vacuum-centered vectors, spanning a dense subspace of $\Omega^\perp$. Let $G_{F,L}(t)$ be nonnegative log-convex connected reflected torus correlations on $[0,h_L]$, $h_L=L/2-w_F$ with fixed slab width $w_F$. Assume pointwise convergence at each fixed $t\ge0$ to $\langle v_F,e^{-tH}v_F\rangle$ and a common $M>0$ with
\[
 \limsup_{L\to\infty}\frac{2}{L}\log G_{F,L}(h_L)\le -M
\]
for each $F$, allowing $\log 0=-\infty$. Then $H|_{\Omega^\perp}\ge M$. The paper obtains log-convexity from positive transfer matrices and takes the cutoff limit at fixed period first.

**CHECKED variant.** It suffices for each $F$ to have a fixed $t_0>0$ with $\limsup_L G_{F,L}(t_0)<\infty$, log-convexity from $t_0$ to $h_L$ and the stated convergence on any unbounded set of fixed times $t>t_0$. The rate and limit theory must still be common.

## Why it works

**CHECKED.** For an insertion $A$ and its adjoint, diagonalize the transfer operator. The terms of a reflected trace have factors $|A_{ij}|^2\lambda_i^{a-t}\lambda_j^{b+t}/Z$ at fixed $a,b$ for that period. At positive separations these are positive exponentials or vanish. Centering the slab by its mean times the empty slab preserves the squared-amplitude form. Hölder gives log-convexity and the inequality survives pointwise limits.

For any eventual upper bound $C_F>0$ at the anchor, put $\theta=(t-t_0)/(h_L-t_0)$. Interpolation bounds $G_{F,L}(t)$ by $C_F^{1-\theta}G_{F,L}(h_L)^\theta$. At each allowed fixed $t$ take the limit to get at most $C_F e^{-M(t-t_0)}$. Any positive spectral mass on $[0,M-\epsilon]$ would exceed this for large allowed $t$. Thus each spectral projection below $M$ annihilates each centered vector and hence their closed span.

## Limits

The theorem does not give the endpoint estimates or a nontrivial continuum limit. A fixed list of probes can miss an entire sector. Separate positive rates with infimum zero are insufficient. In a direct sum with energies $1/n$, individual eigenvectors pass their own exponential test but there is no gap.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, open.** In a torus-first construction identify a total family of positive-time gauge-invariant words with one common limiting state. First test whether a centered scalar retains between-phase variance at the midpoint. A positive floor rules out the estimate for that state. If only scalar words are total in the reconstructed scalar space, the conclusion stops there.
