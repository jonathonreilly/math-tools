---
name: One lagged midpoint test per approximation
does: does: Exclude slow spectral mass in a limiting phase from a single averaged conditional variance defect per cutoff.
use_when: use_when: Bounded probes have converging fixed-time moments but the midpoint comparison has a small absolute error.
kind: decay-and-gaps
field: Spectral theory of Markov chains
status: conditional
checked: CHECKED by Codex by prediction, spectral separation and a symmetric two-state chain
source: Original deduction in this batch, inspired by https://arxiv.org/pdf/2612.41357 · Appendix G, pp. 95–98 (separation by high powers), and the existing library entry bridge-variance.md
found: 2026-12-26
---

## Statement

**CHECKED** by hand. This deduction adds a varying lag, averaging and absolute errors to the midpoint comparison. The scattering paper supplies the idea of separating tails. It makes no Markov claim.

Let $0\le K_n\le I$ be reversible Markov operators on standard Borel probability spaces. For a stationary three-step observation $X,Y,Z$ with one transition $K_n$ between consecutive states put
$$A_n(f)=\mathbb E\operatorname{Var}(f(Y)\mid X,Z),\qquad
B_n(f)=\tfrac12\mathbb E|f(X)-f(Z)|^2.$$
Use finite or countable real probes $u_{ni}$ with weights $w_{ni}\ge0$ and uniformly bounded $\sum_i w_{ni}\|u_{ni}\|^2$. Let the weighted spectral measures $\nu_n(S)=\sum_i w_{ni}\langle u_{ni},1_S(K_n)u_{ni}\rangle$ converge weakly to $\nu$ on $[0,1]$. Convergence of every fixed nonnegative integer moment suffices, including order zero.

Fix $1/2<c<1$ and $q=\sqrt{(1-c)/c}$. For one integer $m_n\to\infty$ per approximation, set
$$D_n=\sum_i w_{ni}\big[cB_n(K_n^{m_n}u_{ni})-A_n(K_n^{m_n}u_{ni})\big].$$
If $\limsup_n ((D_n)_+)^{1/(2m_n)}\le d<1$ then $\nu((\max(q,d),1))=0$. If $\nu$ is the sum of the spectral measures of a total family with strictly positive summable weights and finite weighted mass for $K=e^{-\tau H}$, the spectrum of $H\ge0$ off its kernel is bounded below by $-\log(\max(q,d))/\tau$ for $\tau>0$. Totality is only needed off the kernel.

## Why it works

**CHECKED.** Predict $f(Y)$ by $g(X)+g(Z)$. The minimum quadratic loss over $g$ uses $g=(I+K_n^2)^{-1}K_nf$. Expanding the square gives
$$A_n(f)\le\langle f,(I-K_n^2)(I+K_n^2)^{-1}f\rangle,\qquad
B_n(f)=\langle f,(I-K_n^2)f\rangle.$$
Thus $D_n\ge\int x^{2m_n}W(x)\,d\nu_n$ where
$$W(x)=(1-x^2)(c-1/(1+x^2)).$$
Its negative part lives below $q$ and costs at most $C q^{2m_n}$ for $C=\sup_n\nu_n([0,1])$. If an open interval $(a,b)$ with $\max(q,d)<a<b<1$ has positive limiting mass, eventually at least half that mass lies there by weak convergence. The minimum of $W$ on $[a,b]$ is positive. Hence $D_n\ge C' a^{2m_n}-Cq^{2m_n}$ with $C'>0$, a contradiction. Countably many such intervals suffice. A zero weighted measure kills a spectral projection on every positive-weight probe, hence on their closed span.

**CHECKED** use with vanishing errors. If $\sum_i w_{ni}\|u_{ni}\|_\infty^2\le1$ and $cB_n(f)-A_n(f)\le e_n\|f\|_\infty^2$ with $0<e_n\to0$, take $m_n=\max(1,\lfloor\sqrt{\log(1/e_n)}\rfloor)$. Markov contraction gives $D_n\le e_n$ and $d=0$. The comparison only has to hold on the specific propagated probes used. No uniform estimate in lag is needed if this one lag is available.

## Limits

No control of an atom at $1$. A second closed class gives zero defect on its indicator. A prescribed lag with an arbitrary $o(1)$ error is insufficient. On uniform signs with transition $(1+\lambda xy)/2$ and sign probe, $D_n=\lambda^{2m_n}W(\lambda)$ since the conditional predictor is exactly $\lambda(X+Z)/(1+\lambda^2)$. For any $q<\lambda<1$ this tends to zero with root $\lambda$. Testing only a nontotal family misses invisible states. Weak convergence does not require estimates of the long-time correlations in the limit.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26), open.** Use fixed physical time steps and weighted bounded gauge-invariant probes covering one identified phase. Test the bridge swaps from the existing library after smoothing. The transfer test gives the exact deficit needed and a commuting obstruction. A second vacuum or loss of totality breaks the conclusion for the desired phase.
