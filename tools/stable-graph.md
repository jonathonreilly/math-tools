---
name: Stable graph with one large coupling and a neutral mode
does: Obtain decaying orbits and an open family of data from one-sided contraction, a small coordinate defect and continuous tuning parameters.
use_when: Spaces change with scale, the neutral coordinate cannot be inverted by growth, and the evolution is only strongly continuous.
kind: construction
field: Nonlinear dispersive dynamics
status: proved
checked: CHECKED by Codex for the sequence constants, neutral sum and boundary degree criterion. Analytic estimates of the actual step maps not reproduced.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Stable-Self-Similar-Blowup-for-a-Supercritical-Defocusing-Schrodinger-Equation-on-the-Torus-September-24-2026/paper.pdf §§6.1–6.3, nonlinear step, stable graph and physical parameter argument
found: 2026-12-22
---

## Statement

**PROVED** The paper combines a forward and backward graph with a degree argument for continuous data. **CHECKED** A sufficient quantitative form is as follows. For Banach spaces $W_n$, $w_n\in W_n$, $u_n\in\mathbb R^d$, take
$$
 w_{n+1}=A_n w_n+B_nu_n+f_n(w_n,u_n),\qquad
 u_{n+1}=Du_n+g_n(w_n,u_n).
$$
Assume $\|A_n\|\le1/8$, $\|B_n\|\le B$, $D$ invertible with $\|D^{-1}\|\le1$. Each of $f_n,g_n$ has Lipschitz constant at most $\delta$ on $\|w\|+|u|\le r$, and norm at zero at most $H2^{-n}$. Choose $K\ge1$ so that
$$
 q=2(1/8+B/K+\delta)+2K\delta<1,\qquad
 \|w_0\|+2(1+K)H\le(1-q)r .
$$
There is exactly one solution in the closed ball $\sup_n 2^n(\|w_n\|+K|u_n|)\le r$ with this $w_0$. Its $u_0=G(w_0)$ is Lipschitz with constant at most $1/[K(1-q)]$.

For families with these common bounds and continuous maps on convergent inputs after identifying the spaces, $G$ depends continuously on the data and parameters. Suppose continuous initial coordinates depending on a parameter $|\theta|\le\rho$ and data $z$ give a mismatch $\Phi_z(\theta)=u_0-G(w_0)$ everywhere defined on this ball. If for some $z_*$ and invertible real $d\times d$ matrix $C$,
$\sup_{|\theta|=\rho}|\Phi_{z_*}(\theta)-C\theta|<\rho/\|C^{-1}\|$, every sufficiently close $z$ admits a tuning to the graph.

## Why it works

**CHECKED** Reset $w_0$ and use the first recursion forward. Set
$u_n=-\sum_{j\ge n}D^{n-j-1}g_j(w_j,u_j)$.
In the weighted norm the forward map costs $2(1/8+B/K+\delta)$ and the series costs at most $2K\delta$. Its factor two survives even for $D=I$ because it comes from the imposed decay. The forcing and reset cost at most $\|w_0\|+2(1+K)H$. Backward iteration of any decaying solution gives this same sum. Compare fixed points to obtain the Lipschitz constant.

At each **fixed** iterate and sequence index the backward tails are uniformly summable, hence the iterate is continuous. Uniform geometric convergence gives continuity of the zeroth output. The boundary inequality persists nearby by compactness and makes the straight homotopy to $C\theta$ avoid zero there. **CITED** Brouwer degree gives a zero inside.

## Limits

**PROVED** In the application $B$ can depend badly on the chosen time slab. Choose the slab first, then $K$, then the data radius and initial scale to make $\delta$ small. The parameters are phase, center and time. A freely adjustable neutral phase matters. An uncontrolled reverse coupling destroys this argument.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), untested.** For a renormalization map one would need enough physical parameters to hit the graph. Count independent growing and neutral coordinates after quotienting gauge directions. A rank deficit in the derivative of the proposed parameter map kills this degree criterion. No such verified splitting is available here.
