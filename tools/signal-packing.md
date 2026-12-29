---
name: From subvolume covariance to exact local orthogonality
does: Makes two local projected signals orthogonal by packing many separated copies and controlling prediction errors.
use_when: Global overlap grows slower than volume but conditional association prevents cancellation from the unobserved complement.
kind: local-to-global
field: Scaling limits of spin systems
status: proved
checked: CHECKED by Codex by hand for the four-projection cancellation, error per copy and order of limits. Source localization inputs not rebuilt.
source: https://doi.org/10.5281/zenodo.25643977 §2.7 Proposition 2.12 pp. 13–14, with Lemma 2.6 and §§3.1–3.2 pp. 15–16
found: 2026-12-28
---

## Statement

**PROVED** in the source model. **CHECKED** abstract sufficient conditions. For side $r$ cubes $Q$ in dimension $d$, let $F_Q,G_Q$ be centered real square-integrable signals with $\langle F_Q,G_Q\rangle=o(r^d)$. For each fixed sufficiently large spacing $\rho$, take $N\ge c(r/\rho)^d$ translates $b_i$ of a fixed bounded region, let $S_i$ be the union through $i$ and write $E_A$ for conditional expectation on $A$. Assume

1. The pairs $(E_{b_i}F_Q,E_{b_i}G_Q)$ have fixed covariance $a\ge0$ independent of $i,\rho,r$, and norms at most $B$.
2. The expected conditional covariance given $S_N$ is nonnegative.
3. For both signals $V$, $\|(E_{S_i}-E_{S_{i-1}})V-E_{b_i}V\|_2\le\eta(\rho)\to0$ uniformly, with $S_0$ empty.

Then $a=0$.

## Why it works

**CHECKED.** Orthogonal martingale increments and condition 2 give
$\langle F_Q,G_Q\rangle\ge N(a-2B\eta-\eta^2)$.
Divide by $N$, first let $r\to\infty$, then $\rho\to\infty$.

**PROVED.** To verify 3 in the paper, write each signal as an integral of localized translates. On each translate truncate all four conditioning sets in $E_{S_i}-E_{S_{i-1}}-E_{b_i}+E_\emptyset$ to a neighborhood of radius $\max(\rho,\mathrm{dist}(x,b_i))/8$. It misses either $b_i$ or all earlier copies, giving exact cancellation. Integrating a stretched exponential truncation error costs only a polynomial in $\rho$ times a stretched exponential, independent of $N$.

**PROVED application, Proposition 3.1.** The contradiction uses a matching lower test. At small scale $s$, suppose the two local signals $u,w$ both pair with one centered field $Y$ by at least $a_0s^d$, $a_0>0$, and $\|Y\|\le C s^d/D_s$ with $D_s>0$. Assume that for $F,G$ in the small region
$$|\langle F,u\rangle\langle G,w\rangle-\langle F,w\rangle\langle G,u\rangle|\le o(1)D_s^2\|F\|\|G\|.$$
If $\langle u,w\rangle=0$, take $F=w,G=Y$. The lower bound $a_0s^d\|w\|^2$ and the determinant bound force $\|w\|=o(D_s)$, contradicting $\|w\|\ge a_0D_s/C$. **CHECKED** this deduction uses no order estimate beyond that used in packing.

**PROVED mechanism in §§3.1–3.2.** For concentric shells with fixed radius ratio $M>1$, the centered conditional expectation maps compose by the Markov property after one lattice step of radius adjustment. Assume their top two singular values have product at most half the square of the respective field normalization ratio. The exterior square of the product then pays $2^{-J}$ over $J$ shells and the squared normalization ratios telescope to $D_s^2$ up to bounded errors. The paper takes the mesh to zero first at fixed $s$, then $J$ grows proportionally to $\log(1/s)$. Its distant approximants to the signals have only polylogarithmic norm cost and errors smaller than every power of $s$, with $D_s$ bounded below by a power. These extra inputs give the displayed determinant bound. This explains the use of the library's existing wedge-transfer idea.

## Limits

**ARGUED.** In the paper the small-region contradiction additionally uses an exterior-square estimate for nested conditional expectations and a common spin signal with nonzero projections. The mass and localization inputs enter before uniqueness. An unconditional covariance sign alone cannot pay for the complement.

## Tried on

- Yang–Mills (2026-12-28). **ARGUED, open as a diagnostic.** For a scalar-to-full-field extension test whether an independent spectator field with zero scalar overlap is excluded. It defeats any proof using only a single local signal. No association or localization of the requisite strength was established.
