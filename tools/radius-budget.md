---
name: Summable loss of analytic radius at repeated transitions
does: Control arbitrarily many differentiated transitions by charging analytic radius to incident speeds.
use_when: A perturbation has one derivative per step, small coefficients and sparse exceptional steps.
kind: multiscale
field: General relativity and analytic evolution equations
status: proved
checked: Codex checked the nonnegative Taylor shift, speed telescoping and backward tail estimate. No verification of the full Einstein evolution.
source: https://hexagonmath.org/2612.05769v1 Sections Separating the active terms and An infinite vacuum evolution, subsection Propagation through an arbitrarily long era
found: 2026-12-22
---

## Statement

PROVED in the BKL construction. CHECKED abstract estimate. Let $z(r)=\sum_{k\ge0}z_k r^k$, $z_k\ge0$, measure a difference on analytic discs. For $r\ge0$ and $a,C\ge0$ within convergence,
$$z(r)+Ca z'(r)\le z(r+Ca).$$
Thus a one-step bound $(1+Ca)z(r)+Ca z'(r)$ costs at most $(1+Ca)z(r+Ca)$.

More generally let backward maps $P_i:X_{i+1}\to X_i$ act between complete normed spaces at radii $r_{i+1}=r_i+C_2a_i+4\rho_i^{-3}$ within the available strip. Let $1<\rho_1\le\rho_2\le\dots\to\infty$, $a_i\ge0$ and $\sum_i(a_i+\rho_i^{-3})<\infty$. Assume Lipschitz factors $\le1+C(a_i+\rho_i^{-3})$ except on at most $C(1+\log\rho_k)$ indices through $k$, where they are $\le\rho_i^C$. Allow also a factor $(\rho_{i+1}/\rho_i)^K$ per change of norm with fixed $K\ge0$. For reference states $b_i$ let $e_i=\|P_i b_{i+1}-b_i\|$. For sufficiently large $A$ determined by those bounds, if
$$\sum_k e_k\exp(A(1+\log^2\rho_k))<\infty,$$
backward iterates from $b_{m+1}$ converge at each fixed index $i$, with error relative to $b_i$ at most the tail from $k=i$. Local maps suffice if all intermediate iterates stay in their Lipschitz balls.

## Why it works

Expand the shifted Taylor series, keeping terms of order zero and one in the shift. Compare successive terminal truncations. The $k$th difference costs $e_k$ times the product through $k-1$. Ordinary factors cost at most an exponential of a summable series, changes of norm telescope to $(\rho_k/\rho_i)^K$, exceptional factors cost $\exp(O(1+\log^2\rho_k))$.

In the source, velocity reflections are isometries in the moving components. After adjoining first spatial derivatives, each further derivative comes with incident speed $a$. At the three reflection types the triples of increments of $(q^0,w^0,\sum v_j)$ are $(0,2a,0),(2a,0,0),(0,0,a)$. Their weighted sum with weights $(1/2,1/2,1)$ increases by $a$ and tends to zero. This supplies the finite radius budget.

## Limits

A small scalar coefficient is insufficient if spatial derivatives of that coefficient are large or if the analytic norm is not a nonnegative majorant. The abstract estimate does not construct the moving frame, prove the count of exceptions or establish the source's geometric claims.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, worth testing on differentiation of a blocked Wilson action. Track whether the derivative of a remainder is paid for by a **difference** of consecutive running couplings. On a model trajectory $g_j^2=1/j$, a cost $C g_j^2$ exhausts every fixed radius, while $C|g_{j+1}^2-g_j^2|$ telescopes. Test the actual coefficient after removing the marginal direction, including the norm change. No such cancellation or strong-scale input has been established.
- ARGUED — relevant to generic BKL behavior beyond prescribed analytic histories. The radius assumption is a serious restriction on smooth data.
