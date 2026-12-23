---
name: Marginal surprisal by a real spectral tilt
does: A global gap bounds the centered log moment of Schmidt probabilities using only cut interactions.
use_when: Marginal rank is huge but each interaction crosses a cut on a small support.
kind: concentration
field: Quantum many-body theory
status: proved
checked: Codex verified the strip constants, cancellation of the real linear term and the dyadic recurrence by hand.
source: https://github.com/openai/math/blob/main/preprints/A-two-dimensional-area-law-from-a-global-spectral-gap-September-24-2026/build/sections/02-initial.tex §2 marginal moment and tail lemma via https://arxiv.org/html/2610.17090v1 §9.2.3
found: 2026-12-22
---

## Statement

**PROVED.** On a finite tensor product of finite-dimensional sites let $H=\sum_i h_i$ be a finite sum of self-adjoint interactions of norm at most $c_0$ with support dimensions $d_i$. Let $\Psi$ be its unique normalized ground state up to phase, with gap at least $g_0>0$. On either side of a bipartition let $\rho$ be the marginal. Sample $K=-\log p$ with probability $p$ for each positive eigenvalue $p$ counted with multiplicity. Set $\theta=c_0/g_0$ and $B=1+\sum_{i\text{ crossing}}\log^2(\mathrm e d_i)$. Then
\[
 \log\mathbb E\exp[u(K-\mathbb E K)]\le512\mathrm e\,\theta B u^2,\qquad
 |u|\le[32\sqrt{(1+\theta)B}]^{-1}.
\]

## Why it works

**CHECKED.** Put $M(u)=\operatorname{Tr}\rho^{1-u}$, $F=\rho^{-u/2}$ on the support and identity on the kernel. The unit vector $\Theta=F\Psi/\sqrt{M(u)}$ has marginal $\sigma=\rho^{1-u}/M(u)$ and is an eigenvector of $FHF^{-1}$. Noncrossing expectations are unchanged by conjugation since $\sigma$ commutes with $F$.

For a crossing term let $f(z)=\langle\Theta,\sigma^z h_i\sigma^{-z}\Theta\rangle$ using support powers. Its value at $x=-u/[2(1-u)]$ is the conjugated expectation. It is bounded by $c_0$ on the imaginary axis and $2c_0d_i^2$ on $|\Re z|\le1/4$. Indeed expand into at most $d_i^2$ matrix-unit products with norm products at most $c_0$. In Schmidt coordinates with probabilities $s_j$, each coefficient has modulus at most $s_j+s_k$. The absolute entrywise products sum to at most the norm product in each row and column by Cauchy–Schwarz.

Three lines gives $\mathrm e c_0$ on $|\Re z|\le d=1/[8\log(\mathrm e d_i)]$. Since $f(-\bar z)=\overline{f(z)}$, only even terms affect real parts on the real line. Cauchy bounds their sum beyond the constant by $2\mathrm e c_0 x^2/d^2$ for $|x|\le d/2$, which holds here. Summing and applying the gap gives
\[
 M(u/2)^2/M(u)=|\langle\Psi,\Theta\rangle|^2
 \ge1-128\mathrm e\,\theta B u^2.
\]
The subtracted term is below $1/2$. Taking logs costs a factor two. Iterating at half arguments costs another two since $2^j\log M(u/2^j)\to u\mathbb E K$.

## Limits

This bounds spread about the entropy. The entropy itself can be large. The gap is input. Unbounded support dimensions and infinitely many cut interactions may exhaust the bound. No area-law proof is certified here.

## Tried on

- Yang–Mills (2026-12-22) — **ARGUED, failed as a gap seed.** It assumes the desired global gap. The quadratic conjugation estimate before the gap step could test energy costs in a truncated model. Reject it if the sum of cut log dimensions diverges in physical units.
- Entanglement bounds for long-range interactions (2026-12-22) — **ARGUED, untested.** Sum the per-term costs with actual norms and check the common strip width before using a tail estimate.
