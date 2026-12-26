---
name: Observability from a sparse, adaptively chosen net
does: Prove a local inverse inequality almost surely by counting missing-site equations across a thin support annulus.
use_when: A discrete Schrödinger equation has a continuous joint diagonal law and observations can depend on it.
kind: local-to-global
field: Unique continuation for lattice operators
status: proved
checked: Rebuilt the dimension count and the allowed mesh growth (Codex, by hand)
source: OpenAI 261 [§8, generic local observation](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Pure-Point-Spectrum-for-the-Two-Dimensional-Anderson-Model-at-Every-Positive-Disorder-September-23-2026/paper.pdf)
found: 2026-12-22
---

## Statement

PROVED for mesh $O(Q^{1/4})$. CHECKED slightly more general form. Fix real $E$, write $\Lambda_r=[-r,r]^2\cap\mathbb Z^2$, and let $H$ be nearest-neighbor adjacency plus real diagonal $v$ with a joint Lebesgue density on $\Lambda_{3Q}$. For sufficiently large integer $Q$ and integer mesh $\ell\ge1$ with $Q/(\ell^3\log Q)\to\infty$, almost surely a finite $C(v,Q)$ works for all $u$ on $\Lambda_{3Q+1}$ and every subset $O\subset\Lambda_{3Q}$ coming within graph distance $\ell$ of every site in $\Lambda_{2Q}$:

$$
 \|u|_{\Lambda_{\lfloor Q/2\rfloor}}\|_2
 \le C(v,Q)\left(\|(H-E)u|_{\Lambda_{3Q}}\|_2+\|u|_O\|_2\right).
$$

The net can depend on the diagonal. At fixed $Q$ take a quantile of the constant for any desired positive failure probability.

## Why it works

CHECKED. It suffices to exclude a real kernel vector nonzero on the core, then factor restriction through the constraint map and complexify. Fix its putative support. For some $Q\le r\le2Q$ its counts $d,p,m$ in the squares of radii $r-\ell,r,r+1$ obey $m-d\le c d/\ell^2$ for a sufficiently small fixed $c>0$. Otherwise stepping by $\ell+1$ multiplies a nonzero count by at least $\exp(c'Q/\ell^3)$, exceeding available area.

CHECKED. Walk from each of the $d$ deep sites toward a net zero, stopping at the first missing site. A maximal collection of these stopping sites at mutual distance greater than two gives $k\gtrsim d/\ell^2$ disjoint nonzero linear equations on the $m$ amplitudes, since their $(\ell+2)$-balls cover the deep sites. Thus $m-k<p$. At the $p$ nonzero sites the potential is determined by $E-\sum_{y\sim x}u_y/u_x$. On bounded patches away from zero denominators this map from dimension at most $m-k$ to $p$ is Lipschitz, hence has null image. Take the finite union over patterns.

## Limits

ARGUED. Fix energy before drawing the sample. The constant need not be uniform as $Q$ grows. A law on a lower-dimensional constraint set can charge the null image. I did not verify the random geometry producing useful intact nets at later stages.

## Tried on

- Yang–Mills (2026-12-22). ARGUED, diagnostic only. No direct Wilson application. Parametrize one gauge-fixed cell and count free variables in the proposed inverse map. Dependence among plaquettes can already invalidate the dimension comparison.
- Planar Anderson–Bernoulli localization across the bulk (2026-12-22). ARGUED, open here. Replace the null-image argument by a quantitative count of sign patterns satisfying the equations. A fixed repeating potential admitting a mode zero on a net tests the need for a probabilistic estimate. CITED comparison with [spectral-edge localization](https://arxiv.org/abs/2609.30209), which targets a smaller energy range.
