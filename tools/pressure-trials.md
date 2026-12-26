---
name: Finite hierarchical upper certificates for the soft 3-SAT pressure
does: Turn one-bit and three-message trials into a countable complete set of upper bounds for a limiting pressure.
use_when: A strict pressure sign can certify one side of a transition but no convergence modulus is available.
kind: computation-to-proof
field: Random constraint satisfaction
status: proved
checked: CHECKED by Codex on the add-one sign, reservoir rates, tail bound and order of limits. Completeness relies on long structural and cited representation arguments, not independently certified.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Computing-the-Random-3-SAT-Threshold-September-27-2026/article.pdf §§2, 4.4–4.5, 5.1–5.4, 6–9, especially §8.4 rational completeness
found: 2026-12-22
---

## Statement

PROVED. On $n\ge1$ Boolean variables take Poisson$(an)$ independent OR clauses of length three with iid uniform names (replacements allowed) and iid fair signs. For $a,\beta>0$ finite, let $H$ count violated clauses, $L_n=E\log\sum_\sigma e^{-\beta H(\sigma)}$, $w=1-e^{-\beta}$. Then
$$L_n/n\le G(Q)\ \text{for every trial},\qquad P=\lim_n L_n/n=\inf_Q G(Q).$$
Here is the entire trial class.

* Choose $d\ge1$, rationals $0<t_1<\dots<t_d<1$, and a rational-valued pair $f^\pm\in[0,1]^2$ constant on cells of a finite rational rectangular grid in $[0,1]^{d+2}$. No sum constraint. Draw one common uniform $z_0$. For **each occurrence** use fresh independent uniforms $u_0,\ldots,u_d$ and take the component of $f(z_0,u_0,\ldots,u_d)$ selected by its independent fair sign.
* In experiment A take $D_A\sim\mathrm{Pois}(3a)$, two such occurrences per clause and a fresh fair sign on one common bit $b$. Write $I_h(b)$ for failure of the signed bit in clause $h$. In experiment B take $D_B\sim\mathrm{Pois}(2a)$ and three fresh occurrences per clause. Counts and signs are independent of the uniforms and each other. Form
$$X_A=\log\sum_{b=0,1}\prod_{h=1}^{D_A}(1-wI_h(b)f_{h1}f_{h2}),\qquad
X_B=\sum_{h=1}^{D_B}\log(1-w f_{h1} f_{h2} f_{h3}).$$
* Starting at $j=d$ down to 1 replace the current value $Y$ by $t_j^{-1}\log E_{u_j}\exp(t_j Y)$ integrating all occurrences' level-$j$ variables. Call this operation over all levels $\mathcal T$. Set $G=E\mathcal T X_A-E\mathcal T X_B$ averaging remaining root data including $u_0$.

## Why it works

PROVED upper direction. Change Poisson intensities between real triples plus B terms and the one-real-bit A terms. Express nested averages using Ruelle cascade weights. In the log series the replicated literal failure average $x$ and replicated message average $y$ are nonnegative. The sign follows at each order from $x^3+2y^3-3xy^2=(x-y)^2(x+2y)$. Site independence after fixing root coordinates factors an arbitrary packet count.

PROVED converse, outline. For $k$ packets apply each transform to the sum, calling the difference $G_k$. First allow extra global randomness at inner levels. An old reservoir of $M$ bits with mean $aM^3/(M+k)^2$ old clauses supplies one shared Gibbs assignment. Replacing mixed-clause rates by $3ak$, old correction by $2ak$, and omitting clauses touching at least two new positions costs at most $12a\beta k^2/M$ against $L_{M+k}-L_M$. For fixed $k$ some arbitrarily large $M$ have increment per bit at most $P+\epsilon$ by telescoping.

Reduce these trials by [compensated probes](compensated-probes.md), CITED Panchenko ultrametricity and hierarchical representation results, and cuts retaining the [site laws](site-kernels.md). Fix **output** packet count before sending the input count to infinity, then repeat for each output count. Each transition finishes or reduces the first unprocessed exponent by a factor $\le1-\eta$. Choose a clause cutoff, then tolerances $\eta,m_0$, then $J$ with $(1-\eta)^J<m_0$, then site-test accuracies. Depth is at most $2J+1$. Use [depth-independent sensitivity](nested-tilts.md) to flatten narrow bands, replace sites at fixed recorded accuracy, and absorb a residual exponent below $m_0$ into the root up to a small error. Approximate by strict rational exponents and step functions.

## Limits

CHECKED. For counts exceeding $M$ the error in either term is bounded by $2^{-M}e^\lambda(\log2+2\beta\lambda)$ via the Poisson generating function at 2, with $\lambda=3a$ or $2a$. Thus strict negativity at rational $a$, integer $\beta$ has finite witnesses. PROVED in combination with [free deletion](free-deletion.md), every rational density above the threshold has one, none below does. Lower certificates are $EF_0/n-2^{67}n^{-1/6}$ in that entry's notation. Search both sides fairly. This gives computability without a feasible time bound or a computed threshold value. Using shared inner randomness directly in the final trials would remove the factorization supporting soundness.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · No direct use seen. Volume-normalized pressure erases the required order-one subtraction. A trial must couple both periods before taking the limit, cancel bulk terms exactly and give a signed interpolation remainder. Failure of any one of these tests stops that route. ARGUED · A more natural target is computing thresholds for random coloring or other sparse constraint models with an appropriate signed interpolation.
