---
name: Equalizing the leverage of smoothed edge differences
does: Choose a single invariant walk that controls every smoothed edge gradient by one Dirichlet form.
use_when: A graph is vertex-transitive but edge orbits behave differently.
kind: bound
field: Spectral graph theory
status: proved
checked: Codex checked the trace reserve and the simultaneous choice by averaging
source: https://hexagonmath.org/2612.05935v1 §10, Lemma 10.1, pp. 21–22
found: 2026-12-22
---

## Statement

PROVED. For a finite connected simple vertex-transitive $d$-regular graph, $d\ge1$, let $R$ be simple random walk and $\mathcal E_W(f)=\sum_{\{v,w\}\in E}W_{vw}(f_v-f_w)^2$ for symmetric edge-supported stochastic $W$. There is such an $\Omega$, invariant under every graph automorphism, so for every $0<\mu<1/2$, $P=(1-\mu)R+\mu\Omega$, all real $f$ and every edge $vw$,
$$
 ((Rf)_v-(Rf)_w)^2\le\frac{54}{\mu d}\mathcal E_P(f).
$$

## Why it works

For $B=\mathcal E_R(f)+\mathcal E_\Omega(Rf)$ let $c_e$ be the best ratio of the smoothed squared difference to $B$, ignoring constants. In a sum of squares the ratios for its summands sum to the rank by orthogonal projection. CHECKED. The unsmoothed term at $xy$, tested on $1_x-1_y$, has ratio at least $2dR_{xy}/(d+3)$ since the denominator is at most $2+6/d$. Thus $\sum\Omega_e c_e\le3|V|/(d+3)$.

Choose weights proportional to accumulated positive deficits $s_e$, starting with $R$. Invariance makes their vertex sums identical. Update $s_e\gets(s_e+c_e-6/(d+3))_+$. The average bound makes the cross term nonpositive. Bounded ratios on the fixed graph give $\|s\|_2=O_G(\sqrt m)$ after m rounds. The averaged walk has every ratio at most $6/d$ for large m by convexity of the reciprocal of the denominator. Finally $\mathcal E_\Omega(Rf)\le2\mathcal E_\Omega(f)+8\mathcal E_R(f)$ by Jensen, so $\mu B\le9\mathcal E_P(f)$.

## Limits

The estimate controls the gradient after averaging. It gives no spectral gap on a long cycle. The convergence time of this existence argument is graph dependent. I did not check the subsequent random partition sampling.

## Tried on

- Yang–Mills mass gap (2026-12-22) · ARGUED. Failed as a stand-alone mechanism. On a periodic lattice a lowest nonconstant Fourier mode remains almost unchanged by the neighbor average. A use on a graph of gauge-invariant labels needs additional nonabelian control.
