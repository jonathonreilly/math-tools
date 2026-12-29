---
name: Cyclic reassignment at fixed visible data
does: Lower-bound a conditional variance by shifting a hidden label assignment around a winding cycle at small overlap cost.
use_when: A permutation preserves the unordered observed configuration while changing a lifted current.
kind: comparison
field: Probability and quantum statistical mechanics
status: proved
checked: Codex checked the conditional subtraction, likelihood second moment and telescoping shift. The interacting mark density and multiscale portal bounds were not rederived.
source: https://doi.org/10.5281/zenodo.25643796 §4.3, pp. 15–17, Proposition 4.3 and Lemma 4.1
found: 2026-12-28
---

## Statement

**PROVED** in the paper's mark setting. **CHECKED** abstract form. Let $X\in L^2(P)$ and $\mathcal F$ describe the data to keep fixed. Draw a route $r$ using exposed environment $E$ and independent randomness, with independent replica $r'$ given $E$. Two probability changes have conditional likelihoods $R_{i,r}$, $i=0,1$, of mean one given $E,r$ against the reference sample conditional on $E$, equal to one on rejection. Put $L_i=\mathbb E_r[R_{i,r}\mid E,\text{sample}]$. Suppose the changed laws agree on $\mathcal F$, and a coupling gives $X_1-X_0=1$ on acceptance and zero otherwise, with acceptance probability $b>0$. If for both $i$
$$
\mathbb E_{P(\cdot\mid E)}[R_{i,r}R_{i,r'}]\le e^{\kappa J(r,r')}
\quad\text{on double acceptance }A,\qquad
\mathbb E[\mathbf1_A(e^{\kappa J}-1)]\le C/n ,
$$
then $\mathbb E\operatorname{Var}(X\mid\mathcal F)\ge b^2 n/(4C)$. The first inequality may also hold after averaging extra independent label choices conditional on the two routes.

## Why it works

**PROVED.** Pick one eligible label at each site of a simple winding-one cycle without inspecting concealed positions. For each site sample a target supported where both the local and preceding labels are allowed. Keep unselected positions at their exact marginal. Condition the targets jointly on all hard exclusions, symmetric in the target point set. Assign them in order or shifted one place, then use the same random naming of the unordered positions. Thus visible data agree. If anchor-to-target lifts are unambiguous and their differences are the short cycle steps, summing the changes of incoming first-coordinate displacement divided by the period gives one. A common label among two routes costs $G\ge1$ only with probability at most $1/m$ per shared site for independent uniform choices from at least $m$ labels. With at most $J$ shared sites this costs at most $\exp((G-1)J/m)$ in expectation.

**CHECKED.** Expansion with two replicas gives $\|L_i-1\|_2^2\le C/n$ since a rejected replica contributes zero excess. The mean shift is $\mathbb E[(L_1-L_0)(X-\mathbb E[X\mid\mathcal F])]$ by equal visible marginals. Cauchy–Schwarz proves the claim. For $b\ge1/2$ the bound is $n/(16C)$.

## Limits

**CITED / ARGUED.** The source also pays for deleting cross-exclusions in conditional normalizers. Verify this separately, including exclusions against the unselected positions. A free relabeling alone gives no overlap bound. See [unit winding routes](folded-routes.md) for the geometric input.

## Tried on

- **ARGUED · Yang–Mills (2026-12-28), diagnostic only.** A cheap unit shift would force fluctuations. A bounded center charge has bounded variance and cannot support this conclusion at growing $n$. Check first for a genuine additive lift, and never infer a small transfer trace from a variance lower bound.
- **ARGUED · Interacting Bose superfluidity (2026-12-28), used in the source.** For critical scaling test whether the eligible label count still beats the overlap penalty.
