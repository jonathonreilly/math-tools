---
name: Upper experiments with exact rounding at a fixed-point gap
does: Certify absence of a nontrivial limiting posterior by driving a finite more informative experiment below a local threshold once.
use_when: An analytic argument excludes small nonzero fixed points while the full posterior recursion is continuous or has unbounded offspring.
kind: computation-to-proof
field: Broadcasting on trees
status: proved
checked: CHECKED by Codex for the reverse kernel, both rounding cases and the normalization of relative orientations. Local sign and finite iteration programs not rerun.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-exact-reconstruction-threshold-for-the-three-state-symmetric-channel-September-25-2026/paper.pdf §4 local gap, §6.1–6.4 refinement, integer product tables and parameter bins
found: 2026-12-22
---

## Statement

PROVED use of a CITED finite survey method of Bhatnagar and Maneva. For a uniform input in $\{0,1,2\}$ let a symmetric experiment report the full labeled posterior $p$. Let $\mu=E|\sum_{j=0}^2 p_j e^{2\pi\mathrm{i}j/3}|^2$. For the channel $\Pr(j\mid i)=-a\,1_{i=j}+(1+a)/3$, $0<a\le1/2$, independent branches on a regular tree or a Poisson tree of mean offspring $d=a^{-2}$ observed without survival conditioning, §4 proves that a permutation-invariant nonuniform fixed point has $\mu>1/20$. Hence one finite depth with a dominating experiment of $\mu\le1/20$ suffices. Domination means an input-independent random transformation recovers the original conditional observation law.

For grid denominator $H\ge1$ integer, take $n_i=\lfloor Hp_i\rfloor$, $f_i=Hp_i-n_i$, $k=\sum_i f_i$. Use posterior $n/H$ for $k=0$. For $k=1$ use $(n+e_i)/H$ with weights $f_i$, and for $k=2$ use $(n+\mathbf1-e_i)/H$ with weights $1-f_i$. Round the mass of each entire permutation orbit down to a multiple of $1/N$ for integer $N\ge1$ and add the total deficit to the uniform orbit of pure states. This dominates the original.

## Why it works

CHECKED. In the last case $\sum_{i\ne j}(1-f_i)=f_j$, so all three spreads $\alpha_y$ have barycenter $p(y)$. For old marginal $\rho$, return $y$ from $z$ with law $\rho(dy)\alpha_y(z)/\int\rho(dy')\alpha_{y'}(z)$ on positive masses. Tilting by $3z_i$ recovers $3p_i(y)\rho(dy)$. Orbit rounding is equivalent to revealing the input on the removed portion, which is balanced by symmetry.

To combine, apply each required edge map then average over six relative orientations. For posterior vectors $p,q$ and permutation $\pi$ take $r_i=p_iq_{\pi(i)}$, $T=\sum r_i$. The orientation carries mass $3T/6$, with posterior $r/T$ if $T>0$. Thus the spreading denominator cancels. Reapply rounding after each join. Independent count tails may be covered by pure observations. Garblings compose conditionally on the common input. The source uses $H=72,N=10^{12}$ and upper parameter corners that dominate a whole interval by thinning and channel degradation.

## Limits

Do not discard label orientation, round coordinates to nearest grid point, or normalize after dropping tails. The grid need never converge. The local gap, obtained from joint inequalities for $|\zeta|^2,\Re\zeta^3,|\zeta|^4$ with $\zeta$ the complex posterior mean, is a separate computer-assisted input. 

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · Open for certified coarse information bounds on a finite tree model of three boundary matchings. Check whether a single coarse experiment garbles to the full conditional laws, including correlations within each patch. Ordinary measurement gives the reverse order and cannot prove small information. No Wilson fixed-point exclusion is known here.
