---
name: Bounding Fisher information by failure above a noise floor
does: Charge the information in a complete quantum measurement record to excess failures of a rank-one check.
use_when: A policy may extract side information but the total pass effect has trace one.
kind: bound
field: Online quantum control
status: proved
checked: CHECKED by Codex by summing the two effect budgets and deriving the cumulative inequality for a differentiable prior.
source: https://arxiv.org/pdf/2612.36079v1 Lemma 1, Lemma 2 and Appendices B–D, pp. 7–8 and 17–21
found: 2026-12-26
---

## Statement

PROVED. Let $d\ge2$, $G$ Hermitian, $\psi_\theta=e^{-i\theta G}\psi_0$ for a unit vector with generator variance $v>0$. Measure $\rho_\theta=r|\psi_\theta\rangle\langle\psi_\theta|+\epsilon I$, $0<r<1$, $\epsilon=(1-r)/d$, by a parameter-independent finite POVM. A subset of outcomes passes, with total effect $S$ of trace one. Write $R=r(1-\langle\psi_\theta,S\psi_\theta\rangle)$ for excess failure over $1-r-\epsilon$. Fisher information of the **whole** outcome obeys
$$I(\theta)\le\kappa R,\qquad \kappa=4rv\left(\frac1{r+\epsilon}+\frac1\epsilon\right).$$
For adaptive fresh rounds let $N_t$ denote cumulative expected excess failures under a smooth compactly supported prior with finite Fisher information $J_0$. Put $b=\|(G-\langle G\rangle)^2\psi_0-v\psi_0\|/v$. For $0<\eta<1$, $F_\eta=v(1-\eta)^2(2+b)^2/\eta^2$,
$$(J_0+F_\eta)N_T+\kappa N_T^2/2\ \ge\ (1-\eta)^2rvT.$$

## Why it works

CHECKED. Normalize the transverse derivative to a unit vector $\psi_\perp$. For each effect let $a,c$ be its weights on $\psi,\psi_\perp$. Positivity gives $(p')^2\le4r^2vac$ and $p\ge(r+\epsilon)a+\epsilon c$. On passing outcomes charge $c/(r+\epsilon)$, on failures $a/\epsilon$. The two numerator sums are at most $R/r$ by the trace budget.

PROVED. For a data-selected $S$, use the derivative of $x=R/r$ as the test against the joint score of prior and past data, of second moment $J$. Integrating by parts and expanding the double commutator give $\sqrt{J\,E x/v}\ge1-2Ex-b\sqrt{Ex}$. CHECKED. Since $0\le x\le1$, either $(2+b)\sqrt{Ex}\ge\eta$ or the right side exceeds $1-\eta$. Hence $ER\ge (1-\eta)^2rv/(J+F_\eta)$. Conditional scores have zero mean so $J\le J_0+\kappa N_{t-1}$. Telescope the displayed quadratic by its lower supporting tangent.

## Limits

ARGUED. A unital average instrument followed by a rank-one test has the trace budget. Cooling or a higher-rank free pass can violate it. The bound becomes singular for pure states. The matching policy and asymptotic constants were not fully audited.

## Tried on

- **Yang–Mills (2026-12-26)** — ARGUED, untested diagnostic. A rank-one vacuum test would charge angular sensitivity to excitations, which gives a lower bound on failure. Test the inequality direction before trying to prove an upper pressure bound. No such reverse bound follows.
