---
name: One-cut Taylor counts from electric labels
does: Represent Taylor counts by positive spin measurements and compute the exact price of recovering center parity after a positive shift.
use_when: The same Wilson factor can be expanded in powers of the trace or in nonnegative shifted powers.
kind: construction
field: Representation theory and lattice gauge theory
status: proved
checked: Codex checked the SU(2) coefficients, uniqueness and second moments by hand. Earlier SU(3) example retained as cited.
source: https://arxiv.org/pdf/2612.37284 §4.1 pp. 35–36 for the Hahn multiplier only. SU(2) extension derived here. Earlier library entry of 2026-12-19 cites https://hexagonmath.org/pdf/2612.04491v1 §II.C (7)–(8), §III and Theorem 3.
found: 2026-12-29
---

## Statement

CITED · Earlier entry. For a compact group, a central expansion $w=\sum_j w_j\chi_{V_j}$ into characters of finite representations with $w_j\ge0$ and $\sum_jw_j\dim V_j<\infty$ has convolution eigenvalue $b_\lambda=d_\lambda^{-1}\sum_jw_jm_{j,\lambda}$, where $m$ denotes multiplicity and $d$ dimension. At a cut suppose the rest gives nonnegative trace coefficients on the joint spin projections. Draw spins with weights proportional to those coefficients times the product of $b_\lambda$ over the cut. Independently given spins draw each count with law
\[
 p(j\mid\lambda)=w_jm_{j,\lambda}/(d_\lambda b_\lambda)
\]
on labels of positive multiplier. This reproduces the integrated expansion. In a symmetric transfer basis with insertion at the convolution use the corresponding cyclically ordered trace. The earlier six-flavor SU(3) example used even common side $n\ge4$, real fermion parameters, $\beta>0$ and $w_{rs}=e^{-\beta}(\beta/6)^{r+s}/(r!s!)$ for fundamental and conjugate tensor powers, reading charge $r-s\bmod3$. That entry specifies electric probabilities $\operatorname{Tr}(T^n P_{\boldsymbol\lambda})/Z$ in its transfer convention and cites [GL3](https://github.com/ethanwsussman/Yang--Mills-LLM-experiment/blob/31a47c543775/YM4_sketch_500.tex#L2197-L2231) and the [earlier scan](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-19-astra63.md#L190-L208). I did not recheck the fermion hypotheses or those earlier references.

CHECKED extension. For SU(2), $\beta>0$, $x=\operatorname{tr}(g)/2$, $w=e^{\beta(x-1)}$, spin $n/2$:
- In the unshifted expansion $w_j=e^{-\beta}(\beta/2)^j/j!$ times $(\operatorname{tr}g)^j$, every observed $j$ has $(-1)^j=(-1)^n$.
- For $c\ge1$, put $t=(c+x)/(1+c)$ and $\mu=(1+c)\beta$. Expand as $w=\sum_l r_l t^l$ with $r_l=e^{-\mu}\mu^l/l!$. Write $a_{ln}=\int t^l\chi_n\,dg/(n+1)$, $b_n=\sum_l r_l a_{ln}$. The law $p_n(l)=r_l a_{ln}/b_n$ arises from the nonnegative factors $t^l$. The unique deterministic statistic of one count, square integrable under $p_0$ and unbiased for $(-1)^n$ **for every** $n$, is
\[
 H(l)=e^{2c\beta}(-1)^l,\qquad E_n H^2=e^{4c\beta}.
\]
For randomized estimators this is a lower bound on second moment after conditioning on the count.

## Why it works

CHECKED. Schur orthogonality cancels the original multiplier in the conditional law. Tensoring by the fundamental changes $n$ by one in either direction, omitting negative labels, proving the unshifted parity rule. For $c=1$, $a_{ln}/a_{l0}$ equals the squared Jacobi–Hahn multiplier in [the cut calculation](bernstein-seam.md). For $c>1$ expand the shift binomially. All coefficients are nonnegative.

Let $F(t)=\sum_l H(l)r_lt^l$. Since $a_{l0}\ge2^{-l-1}$ by restricting to $x\ge0$, Cauchy–Schwarz against $p_0$ makes this entire. The unbiasedness equations prescribe every character coefficient of $F(t(g))$ to equal that of $w(-g)$ by $\chi_n(-g)=(-1)^n\chi_n(g)$. Completeness for class functions and continuity give equality on an interval. Now $w(-g)=e^{2c\beta}e^{-\mu}e^{-\mu t}$. Coefficient comparison proves uniqueness. Independently, under the physical link law $L|g$ is Poisson of mean $\beta(c+x)$, so the conditional mean of $H$ is $e^{-2\beta x}=w(-g)/w(g)$.

## Limits

The old unshifted coefficients can have signs pointwise before integration. The statistic for the trivial label, $(b_0/e^{-\beta})1_{\{j=0\}}$, has second moment $b_0e^\beta=\int e^{\beta x}\,dg$ at zero, of exponential rate one since every neighborhood of $x=1$ has positive Haar measure. The shifted result concerns a different statistic and all spin labels. A prior restriction, approximation bias, side information or other observables can change the cost. The probabilities do not imply a joint positive expansion on every time layer.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED. Worked locally. Shifting just enough for pointwise positivity already imposes second moment $e^{4\beta}$ for universal one-link parity recovery. A product estimator on $m$ links has second moment $e^{4\beta m}$. See [winding under noisy observations](flux-erasure.md) for bounded binary spins and [the minimax calculation](flux-minimax.md) for how much the Gauss constraints can save on the full space. Dephasing still need not preserve transfer purity.
