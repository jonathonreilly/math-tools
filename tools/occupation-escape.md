---
name: Occupation induction for local thermal noise
does: Turn injectivity of imaginary-time escape in selected particle sectors into a no-go theorem for local reversible dissipation.
use_when: Detailed balance preserves the span of jumps while each jump acts in its own small region.
kind: rigidity
field: Open quantum systems
status: proved
checked: CHECKED by Codex (reconstructing the vacuum sum of squares, the spectator argument and the Fourier zero count). No audit of the all-range quantitative estimates.
source: https://hexagonmath.org/2612.07492v1 §§2–3, escape criterion, and Appendix A, occupation induction
found: 2026-12-27
---

## Statement

PROVED. On a periodic spin-$1/2$ chain of $N\ge12R$ sites, $R\ge1$, put $a_x=|0\rangle\langle1|_x$, $n_x=a_x^\dagger a_x$,
$$
H=\mu\sum_x n_x-t\sum_x(a_x^\dagger a_{x+1}+a_{x+1}^\dagger a_x)+D,
$$
with $t>0$, real $\mu$ and a real occupation-diagonal $D$ zero in sectors zero and one. Take $\rho=e^{-\beta H}/\operatorname{Tr}e^{-\beta H}$, $\beta>0$. Consider a finite Lindblad family $J_\alpha$ with each jump supported on one cyclic interval of at most $R$ sites, tensor identity elsewhere. The coherent Hamiltonian is arbitrary. Assume self-adjointness of the full Heisenberg generator for $\operatorname{Tr}(\rho^{1/2}A^\dagger\rho^{1/2}B)$.

In occupation $q$ write $K_q=e^{-\beta H_q/2}$. Let $P_{S,q}$ project onto configurations lying wholly inside the particular interval $S$, and $Q_q$ project off the span of such configurations for **all** intervals of size $R$. Suppose $Q_qK_q$ is injective on every $\operatorname{ran}P_{S,q}$ for $2\le q\le R$. Then all jumps are scalar. The strictly self-adjoint generator vanishes.

## Why it works

PROVED. Project the Choi matrix of the Schrödinger generator off the vectorized identity on both sides. Left- and right-multiplication terms disappear and the surviving positive covariance has range the span of traceless jumps. Thermal adjunction replaces each jump by $KJ_\alpha^\dagger K^{-1}$ with $K=e^{-\beta H/2}$. Thus every reversed jump belongs to the original span plus scalars. Its support may spread.

CHECKED. For vacuum $\Omega$ let $v_{\alpha,\pm}$ be the occupation-$q$ parts of $J_\alpha\Omega,J_\alpha^\dagger\Omega$ respectively. On the $q,q$ block, balance on the vacuum projector gives $\sum v_+v_+^\dagger=K_q(\sum v_-v_-^\dagger)K_q$. Taking the trace against $Q_q$ gives $\sum_\alpha\|Q_qK_qv_{\alpha,-}\|^2=0$. Injectivity on the individual intervals kills every term, then every $v_+$.

The exception $q=1$ has $Q_1=0$. PROVED workaround. Vacuum-to-wave and reverse rates are nonnegative trigonometric polynomials $A,B$ of degree $d\le R-1$. Phases from interval locations cancel in squared moduli. Balance gives $A=e^{c+a\cos k}B$ with $a\ne0$. Unless both vanish there are at most $10d+3$ solutions. Off the zeros, differentiate the logarithmic difference. Its numerator $A'B-AB'+a\sin(k)AB$ has degree at most $2d+1$, and cannot vanish identically since a rational function cannot equal the exponential with an essential singularity in $e^{ik}$. Count $4d+2$ derivative zeros, at most $\max(1,4d)$ arcs and $2d$ common zeros. Even $N-1$ momenta exceed this budget.

CHECKED. Subtract the vacuum eigenvalues, giving $B_\alpha$ killing the vacuum on both sides. Reversal now preserves their span without a scalar. On the $r,1$ block, $r\ge2$, project off all short configurations to obtain $Q_rK_r(B_\alpha^{1r})^\dagger K_1^{-1}=0$ in global occupation blocks. Cancel the right factor and apply escape to each column. Detailed balance of **summed** squared amplitudes kills each reverse transition. In the $1,1$ block repeat the Fourier count with a fixed input wave and variable output. A momentum-diagonal matrix supported on one proper interval is zero by translation invariance.

Induct on $q\ge2$. If lower local occupations are gone, any spectator outside the interval on the global $q$ side forces a zero entry. Hence the opposite side also lies inside, with $q\le r\le R$. Apply $Q_qK_q(B_\alpha^{rq})^\dagger K_r^{-1}=0$ as before, including $r=q$. This exhausts the matrix. Stationarity makes the remaining coherent term commute with $\rho$, hence its derivation is skew-adjoint and must vanish.

## Limits

PROVED conditional mechanism. The difficult input is rectangular injectivity with a larger space projected out than the input. The [moment method](moment-escape.md) handles one such occupation. Exact balance, individual support and the unchanged one-particle band matter. A collective sum of short terms need not be an allowed jump.

## Tried on

- Yang–Mills (2026-12-27). ARGUED, no direct gap inference. Test any proposed exactly local thermal sampler for a preserved occupation grading and the one-particle rate obstruction first. Gauge constraints may destroy the tensor support argument. Even an obstruction to a sampler would not estimate the physical partition functions.
