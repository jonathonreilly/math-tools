---
name: Perron averaging for reciprocal feedback
does: Bounds a nonlinear Jacobian by the spectral radius of the unscaled weights and excludes alternating orbits.
use_when: An order-reversing recursion has positive denominators and large unequal row sums.
kind: decay-and-gaps
field: Nonlinear dynamics
status: proved
checked: CHECKED by Codex for the Perron estimate, its equality case and the doubled-system continuation. No formal replay.
source: https://doi.org/10.5281/zenodo.25653293 pp. 2–6, Theorems 1–2, Lemmas 3–5 and 7
found: 2026-12-26
---

## Statement

PROVED. For a finite nonnegative matrix \(W\) and \(p>0\), let \(f_i(y)=(1+\sum_j W_{ij} y_j^p)^{-1}\) on the nonnegative orthant. There is one fixed point and every orbit converges to it if
\[
\rho(W)\le K_p,\qquad K_p=\begin{cases}\infty&p\le1,\\ p^p/(p-1)^{p+1}&p>1.\end{cases}
\]
For constant row sum the condition is necessary. No irreducibility is needed. At any fixed point \(z\), set \(D=\mathrm{diag}(z)\), \(A=DWD^p\), \(r=\rho(A)\). Then \(r<1\), \(Df(z)=-pDAD^{-1}\) (here \(Df\) denotes the derivative) and
\(\rho(W)\ge r/(1-r)^{p+1}\).

## Why it works

CHECKED. The row sums of \(A\) are \(q_i=1-z_i\). On an irreducible diagonal block \(B\) attaining \(r>0\), normalize left and right Perron vectors by \(\sum u_iv_i=1\). With \(\pi_i=u_iv_i\), Jensen applied to the Markov matrix \(B_{ij}v_j/(rv_i)\) gives
\(\sum\pi_i\log((Bx)_i/x_i)\ge\log r\) for every \(x>0\), by stationarity. Use the Perron vector of \(D_B^{-p-1}B\), similar to the corresponding block of \(W\), then use \(x=1\). Thus
\[
\log\rho(W)\ge\log r+(p+1)\sum\pi_i[-\log(1-q_i)]
\ge\log r-(p+1)\log(1-r).
\]
The last Jensen step uses strict convexity of \(-\log(1-e^s)\). Equality forces \(q_i=r\) and no leakage out of that block.

PROVED. Apply this to the doubled matrix with off-diagonal blocks \(sW\) and zero diagonal, \(0\le s\le1\). Its fixed points are pairs alternating under the scaled map. Below threshold \(pr<1\), hence all zeros of identity minus map are regular. They stay in the compact box between \((1+\max_i\sum_jW_{ij})^{-1}\) and 1, so their count stays one from \(s=0\). Swapping the halves forces equality. Even and odd iterates from the all-ones vector trap all orbits after one step.

At criticality any loss of regularity yields a closed constant-row-sum block on projection. There iteration from ones is scalar. A nontrivial scalar cycle of ratio \(R>1\) requires
\((R-1)(R^p-1)^p/[(R^p-R)(R^{p-1}-1)^p]>K_p\)
by Lemma 4 (differentiate with \(R=e^{2w}\) and use convexity of \(w\coth w\)). Freeze this block at its limit. Absorb its constant contributions \(m_i\) into the remaining weights \(W_{ij}/[(1+m_i)(1+m_j)^p]\) and induct.

## Limits

The threshold gives no uniform geometric rate at equality. Linear stability of one undoubled fixed point alone misses cycles. The argument uses both positivity and the precise reciprocal row identity. I did not verify the paper's separate dynamical examples.

## Tried on

- Yang–Mills (2026-12-26), ARGUED, untested. A candidate for a blocked recurrence on **positive bounds** for boundary responses only if one can derive the reciprocal closure. First test one blocking step for sign-changing recoupling terms and a cutoff-uniform margin below \(K_p\). A generic positive transfer matrix does not supply the required row identity or distinguish U(1).
