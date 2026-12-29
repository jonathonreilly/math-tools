---
name: Scheduling vector corrections by a Riccati barrier
does: Permutes unit vectors so each impulse can be corrected by small later coefficients at bounded path cost.
use_when: You can choose the order but each correction must be strictly causal.
kind: construction
field: Discrepancy theory
status: proved
checked: CHECKED by Codex — verified descent, continuation, the energy step and the halving budget assuming the cited selector.
source: https://hexagonmath.org/2612.09639v1 §2, feedback lemma and continuous schedule
found: 2026-12-28
---

## Statement

PROVED. Given finitely many Euclidean unit vectors $a_i\in\mathbb R^d$, there is an order, indexed anew, and a strictly lower triangular $N$ such that for each $i$, $c=(I+N)e_i$ satisfies
$$\|Ne_i\|_2^2<10^{-6},\qquad \sum_j H_j^T M_j H_j<2\cdot10^{13},$$
where $H_j=\sum_{k\le j}c_k a_k$, $C_i=a_i a_i^T$ and $M_i=C_i+\operatorname{diag}(a_{ri}^2)_r$.

## Why it works

Allocate one unit of time per vector fractionally in reverse. Put $\kappa=10^{-9},\alpha=\kappa^2/9,E_i=\alpha M_i,P(0)=\sqrt\alpha I$. On unexhausted indices use $\ell_i=\operatorname{tr}(PC_i+P^{-1}E_i)$, gaps $g_i=2\kappa-\ell_i$, rates $p_i=g_i^{-2}/Z$ normalized to sum to one. Evolve $P'=\sum p_i(E_i-PC_iP)$. CHECKED. For $\Phi=\sum 1/g_i$, this is $-P\nabla\Phi P/Z$, so $\Phi$ decreases, even at deletions, and gaps stay at least $\kappa/n$. Bounds $P'\preceq2\alpha I,(P^{-1})'\preceq I$ prevent finite-time escape.

**From time to a bounded operator.** Reverse the interval $[0,n]$, writing $Q(t)=P(n-t)$, $\rho_i(t)=p_i(n-t)$, $\mu(i,dt)=\rho_i(t)dt$, $C=\sum\rho_i C_i$. Let $U$ propagate $\dot x=-CQx$. The observation at mark $(j,t)$ is $D_{jt}x=(a_j^TQ(t)x,E_j^{1/2}x)$. Let $Z_s$ send an input state at $s$ to all later observations in $L^2(\mu)$ and the final state multiplied by $Q(n)^{1/2}$. CHECKED. The derivative of $x^TQx$ on an unforced path is $-\sum\rho_j|D_{jt}x|^2$. Thus $Z_s^*Z_s=Q(s)$ and $Z_t^*Z_s=Q(t)U(t,s)$ for $s<t$. Define
$$v_{is}=Z_s a_i,\quad W_{is}=Z_s Q(s)^{-1}E_i^{1/2}.$$
Their combined squared Hilbert–Schmidt size is $\ell_i(Q(s))<2\kappa$ at active marks. Synthesis $(g,h)\mapsto\int (vg+Wh)d\mu$ has norm at most 2. Indeed the synthesized observations and terminal state are those for zero initial state with forcing $\sum_i\rho_i(a_i g_i+Q^{-1}E_i^{1/2}h_i)$. Integrated energy equals twice the pairing of observations with $(g,h)$. Consequently the covariance $\int(vv^*+WW^*)d\mu$ has norm at most 4.

**Discrete choice.** Use the causal kernel $G(q,p)=1_{s<t}(v_q^*v_p,W_q^*v_p)$ for $p=(i,s)$ and $q=(j,t)$, with scalar part $K$. This is synthesis with $h=0$ and terminal coordinate removed, of norm at most 2. Add a second copy with $m$ equal-mass quantile samples per column, $m$ a large power of two. Choose distinct active times. Put $J=-I$ on the continuous copy and $+I$ on the sampled copy. In the limit of two continuous copies $G$ duplicates outputs and adds inputs, so $GJK=0=(JK)^2$. Thus $T=G(I+JK)^{-1}$ starts with norm at most $4.01$ and total covariance norm at most $8.01$ for sufficiently fine sampling. The approximation uses bounded continuous features and the null set of time ties, giving convergence in Hilbert–Schmidt norm for the kernels.

Apply [feedback thinning](feedback-thinning.md) within columns with extra block $(vv^*+WW^*)/m$. If the total covariance norm is at most 9, the squared column norm and squared row Hilbert–Schmidt norm of $G$ at each atom are at most $9(2\kappa)/m$ by the feature factorization. Because $T=G-TJK=G(I-J\pi_X T)$, with $\pi_X$ projecting to the scalar output, the response costs at most $(1+\|T\|)^2$ times this for each. This gives the trace cap $883(2\kappa)/m$ for $\|T\|\le6$. The linked iteration keeps both bounds until one time per column survives.

**Readout.** Inject $w=e_i$ on the atoms and write $(y,z)=Tw$. In $G(w-Jy)$ the continuous forcing cancels $-CQx$. At the selected times in increasing order the state jumps by $c_j a_j$ with $c_j=w_j-a_j^TQ(t_j)H_{j-1}$. Hence strict causality. The final squared column bound is $49\cdot9\cdot2\kappa<10^{-6}$, controlling both $\|Ne_i\|^2$ and $\alpha\sum_j H_{j-1}^T M_j H_{j-1}$. Passing to $H_j$ costs at most twice the pre-step energy plus $4\|c\|^2$ since $M_j\preceq2I$.

## Limits

Descent alone only constructs a fractional schedule. I used the cited paired selector without proving it. The quantile approximation supplies no efficient bound on the starting sample size. No prescribed-order guarantee.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. Scale order is generally fixed in renormalization. Discard this route if interchanging even two corrections changes the identity used to cancel bulk terms. No application identified.
- Beck–Fiala conjecture (2026-12-28) — ARGUED. For incidence columns of degree at most $t$, divide by $\sqrt t$ and lift to unit length. Combine with the path law and triangular rounding of the same paper. Its claimed endpoint would give order $\sqrt t$. I have not certified the overall proof.
