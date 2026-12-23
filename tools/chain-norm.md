---
name: An analytic norm over all minimizer chains
does: Makes pullback through one constrained nonlinear step contractive with constant one and prices derivatives in each introduced fluctuation.
use_when: Repeated Cauchy losses swamp the scaling of a transported local interaction.
kind: multiscale
field: Constructive renormalization group
status: proved
checked: Codex checked extension of chains, factorials for distinct derivatives and the power count. No independent proof of the nonlinear minimizer estimates.
source: https://github.com/marikgoldstein/qed3-mass-gap/blob/ae798153b56caf21b5efdfac843fa8aeece07744/paper/mass_gap_abelian_higgs_3d.pdf §§6.1–6.4, pp. 18–26, (6.3)–(6.7), Lemma 6.4 and (6.13).
found: 2026-12-22
---

## Statement

**PROVED · norm lemma.** Use finitely many levels with finite coordinates, supports projecting consistently to coarser levels and allowed chains
\[
 y_m\in U_m,\qquad y_i=B_i(y_{i+1})+\delta_i,\quad k\le i<m\le N,
\]
where the $B_i$ are holomorphic on neighborhoods of all permitted inputs, and each allowed innovation ranges independently in a prescribed complex ball. Include the chains of length zero. Use the starting coordinates and each innovation as independent labels $u$ with positive radii $R_u$ set at their own level. For a support $X$ use a cost $L(X;\alpha)$ summed over levels, the minimum network length attaching the labels in the multi-index at that level to the projection of $X$ (wire the support together at zero cost). For $\gamma\ge0$ put
\[
 \|f\|_{k,X}=\sup_{\mathrm{chains}}\sum_\alpha
 \frac{|\partial^\alpha f(y_k)|}{\alpha!}\prod_u R_u^{\alpha_u}e^{\gamma L(X;\alpha)} ,
\]
where derivatives act on the entire composition and functions are holomorphic with finite displayed norms. For fixed allowed $\delta$ the norm at $k+1$ on the projected support of $f(B_k(\cdot)+\delta)$ is at most $\|f\|_{k,X}$. A derivative in distinct new labels $S$ costs at most $(\prod_{u\in S}R_u^{-1})e^{-\gamma L(X;S)}$ times the old norm, with the exponential applied once to the set.

## Why it works

**CHECKED** Extend every shorter chain by this last step. In the longer sum keep only the terms with new multi-index zero, or one on precisely $S$. Other derivatives have the same factorial and projected length. The product rule and subadditivity of network lengths give the algebra bound on the union. This avoids estimating derivatives of the same composition afresh.

**PROVED** The paper exploits exact composition of constrained minima. Store each remainder at its birth scale and apply the composite map once. Extract the scalar quadratic and its first total differences. With $n$ steps, scalar amplitude $O(5^{-n})$, Taylor error $O(5^{-(2+3/4-1/8)n})$, the worst mixed product after counting $5^{3n}$ sites is $O(5^{-5n/8})$. A terminal condition on the relevant coefficient selects the bare counterterm.

## Limits

**CHECKED** Repeated labels introduce factorials. Finite norm, a controlled chain domain and decay of the composed backgrounds are separate inputs. Total differences leave boundary terms near holes. In four dimensions a curvature square of engineering dimension four does not contract under the volume count.

## Tried on

- **ARGUED · Four-dimensional Yang–Mills (2026-12-22), open.** Try on the irrelevant remainder after extracting the running curvature square and vacuum term. First test an exact two-step composition in compatible local gauges, with complex radii uniform through the preceding scales. A shrinking radius per step or an untracked marginal term defeats it.
- **ARGUED · Low-temperature O(N) expansion (2026-12-22), untested.** Check whether the chart at an old hole admits the same chains as the next step.
