---
name: Two separated quantiles against stationary normalization
does: Rule out positive mean log normalization using a two-particle order estimate and finite entropy in each fixed window.
use_when: A stationary profile can drift by translations and its distant tails see almost unbiased fresh disorder.
kind: rigidity
field: Random walks in random environments
status: proved
checked: CHECKED by Codex for the quantile split, truncation, and order of limits. Construction of the stationary law and its entropy bounds not certified.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Directional-transience-implies-ballisticity-September-23-2026/paper.pdf §8 final proposition, equations (43), (45)–(48), using (33) in §6
found: 2026-12-22
---

## Statement

PROVED (isolated criterion). Let full-support subprobabilities $w_i$ on $\mathbb Z^q$, $q\ge1$, be stationary up to translations, jointly with stationary marks $c_i\ge0$, $h_i$ positive integers, $E[c_0+\log(1+h_0)]<\infty$. Let $C_m,H_m$ sum the respective marks for $0\le i<m$. For each $m$, suppose in a common frame
$$ w_m\ge e^{C_m}w_0 K^{\Omega_m}_{H_m} $$
coordinatewise for substochastic kernels. Current data $D$ determine $w_0$, and the joint law of $(D,\Omega_m)$ has finite relative entropy against its own $D$ marginal times an iid field $P$ over the upper half-space. For a fixed coordinate $z$ and $P$-almost every field, for all sites $x,y$ and positive integer heights $H$ assume
$$ (K_H(x)\otimes K_H(y))\{z(v)-z(u)\ge z(y)-z(x)\}\ge(1+H)^{-A}e^{-Z(x,y)}.$$
Here $A<\infty$ is nonnegative, $Z\ge0$ has a uniform exponential moment under $P$, and each cap is approximable in probability uniformly in $x,y$ by bounded functions of fixed-radius field neighborhoods of the starts. Then $Ec_0=0$.

## Why it works

Set $T_R(w)=\max_j\min\{w(z\le j),w(z\ge j+R)\}$ with integer cuts. For fixed $w$, both maximizing ends escape in opposite directions by strict positivity on every level. Normalize the two restricted initial tails and push each through the kernel. If their product gives gap at least $R$ mass $Q$, choose the first cut with left output mass at least $Q/2$. Right output beyond that cut plus $R$ must have at least $Q/2$, since pairs below the cut on the left contribute strictly less than $Q/2$. Jensen therefore gives
$$\log T_R(w_m)-\log T_R(w_0)\ge C_m-A\log(1+H_m)-\overline Z_R-\log2,$$
where the bar averages over the normalized input tails.

CHECKED. Fix $m$ first. Under the product reference, truncate the density $f$ using $\lambda fZ\le f\log f+e^{\lambda Z}$ on $f>B$ with $2\lambda$ inside the moment bound. The second term there costs $O(B^{-1/2})$. Cap $Z$ and approximate the bounded density by conditioning on $D$ and a fixed field box. Tail neighborhoods escape that box, so independence gives $\limsup_R E\overline Z_R\le\sup_{x,y}E_P Z(x,y)$. No uniformity in $m$ is required. The log difference has integrable negative part. Clip both logs below, then use monotone convergence of each part and stationarity to get mean zero. Finally $E\log(1+H_m)=o(m)$ by bounding by $\log m+\max_{i<m}\log(1+h_i)$ and truncating the individual marks.

## Limits

Escaping support, finite entropy against a product, and uniform localization of capped errors are essential here. Weighting a persistent class by its changing mass may break stationarity. The paper marks one of finitely many persistent classes uniformly.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · Open only as a falsifier. Test a proposed positive representation of a normalized transfer kernel for an unbounded ordered flux coordinate. Exponential loss of the outward-pair probability or a signed recoupling coefficient kills this argument. Compact holonomy alone has no escaping tails. Zero normalization rate does not imply a mass gap.
