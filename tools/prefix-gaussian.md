---
name: A global Gaussian law from short exchangeable prefixes
does: Recover a central limit theorem from joint weak limits on a small fraction of blocks without moment transfer.
use_when: A sequential construction approximates any short prefix but degenerates at the end.
kind: local-to-global
field: Random combinatorial structures
status: proved
checked: CHECKED by Codex by a characteristic function remainder argument and both variance sums.
source: https://doi.org/10.5281/zenodo.25650733 §§7–8, pp. 15–17 · https://doi.org/10.5281/zenodo.25650598 §8, pp. 14–15
found: 2026-12-26
---

## Statement

**PROVED** in two instances, with the following **CHECKED** formulation. For each sufficiently large fixed $K$ suppose
$$
T_n=e_{K,n}+\sum_{1\le a\le b\le K}Y_{ab}^{K,n},\qquad
\limsup_n |e_{K,n}|\le C/K
$$
with deterministic errors. For each set of at most $\eta K$ block indices, $\eta>0$ fixed, suppose all entries on those indices converge jointly in law to the corresponding entries of an independent centered Gaussian array $Z^K$. Assume $\sum_{a\le b}\mathrm{Var}(Z^K_{ab})\to V<\infty$. Then $T_n\Rightarrow N(0,V)$.

## Why it works

**PROVED.** In the applications any small group of blocks moves to the front by exchangeability. Total variation comparison and a prefix martingale central limit theorem then give the joint weak limits. Two center choices giving the same limit must differ by a vanishing normalized translation.

**CHECKED.** Clip each variable to $[-L,L]$. For even $k\le\eta K/2$, every monomial through degree $k$ uses at most $2k$ indices. Thus all clipped sum moments through $k$ converge. Taylor expansion of $e^{iu x}$ to degree $k-1$ costs at most
$$
2(|u|^2 V_K/2)^{k/2}/(k/2)!,\qquad V_K=\sum\mathrm{Var}(Z^K_{ab}),
$$
in the limiting comparison. Odd powers of each independent symmetric clipped Gaussian vanish, and even moments decrease. For fixed $K$ the probability of any clip has limsup bounded by the sum of Gaussian tails. Let $n$, then $L$, then $K$ and $k$ grow. For four-cycles the off-diagonal and diagonal variances are $1/(4K^2),1/(8K^2)$, summing to $1/8$. Intercalates double both.

## Limits

No convergence of raw moments follows. The joint Gaussian input must hold on growing numbers of blocks as $K$ increases. I did not check the full switching estimates or either prefix martingale theorem.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, failed for the pressure as stated. A probability $e^{-n}$ spike of size $2n$ is invisible in weak limits but dominates an exponential moment. Also translation symmetry does not permute arbitrary slabs.
