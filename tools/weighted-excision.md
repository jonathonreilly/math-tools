---
name: Removing a singular correspondence by overweighting its image
does: Obtain small operator norm for an exceptional part even when its pushforward density diverges.
use_when: A singular marginal has an explicit power-log bound and the other projection has spare negative moments.
kind: bound
field: Operator theory
status: proved
checked: CHECKED here, both exponents and the operator norm inequality
source: https://arxiv.org/pdf/2612.36478 §5, Lemmas 5.1, 5.11–5.12 and Prop 5.13, pp. 24 and 35–37
found: 2026-12-27
---

## Statement

PROVED. Let $p:Z\to X$, $q:Z\to Y$ between measure spaces, with positive measure $\nu$ on $Z$, $q_*\nu=r\mu_Y$. For $|a|\le1$ supported in $q^{-1}U$ consider the pairing $\int_Z a(f\circ q)\overline{g\circ p}\,d\nu$. If $0<W<\infty$ a.e. and $p_*((W\circ q)\nu)\le C\mu_X$, its $L^2$ operator norm is at most
$$\sqrt{C\,\operatorname*{ess\,sup}_{U}(r/W)}.$$
In particular take $0<\rho\le1$, finitely many $0\le\zeta_j\le1$, $R_j>0$, and assume $r\lesssim(1+\sum\zeta_jR_j^{-1/2})(1+\log(1/\rho))$. Require uniformly bounded $p$-pushforward densities for the weights $\rho^{-\eta_0}$ and $\zeta_j R_j^{-9/10}$ pulled back by $q$, for some $\eta_0>0$. The part $\rho\le\epsilon$ then costs $O((\epsilon^\theta(1+\log(1/\epsilon)))^{1/2})$ as $\epsilon\downarrow0$ for $0<\theta<\eta_0/6$.

## Why it works

CHECKED. Insert $W^{1/2}$ next to $g$ and $W^{-1/2}$ next to $f$ before Cauchy–Schwarz. Choose $W=\rho^{-\theta}(1+\sum\zeta_j R_j^{-3/4})$. On each $p$-fiber use Hölder with $6/5,6$, giving $(3/4)(6/5)=9/10$ and $6\theta<\eta_0$. Equivalently apply this bound on the inverse image of any finite-measure test set. The ratio $r/W$ gains $\rho^\theta$ because $R_j\ge1$ costs at most one and smaller $R_j$ are absorbed. The power times the logarithm is increasing for small enough $\rho$.

## Limits

If the singular marginal has a component off the reference measure or the opposing fibers lie in the exceptional set, the premise can fail. I checked the norm argument, not the stated moduli-space estimates. Norm-small errors can still have large trace.

## Tried on

- Yang–Mills (2026-12-27) — ARGUED, untested. Try a negative moment of the common-axis defect for an exceptional boundary slice. Check the law after conditioning on the opposite slice and the rank of discarded modes. A small exceptional probability under the unconditioned law is insufficient.
