---
name: Matching peripheral characters and separating reduced paths
does: Glue faithful vertex representations without dimension growth by balancing edge characters and adding one rank-one shear.
use_when: Edge restrictions can be made isomorphic and all reduced turns admit a nonzero matrix coefficient between fixed flags.
kind: construction
field: Linear representations of graphs of groups
status: proved
checked: Codex checked the regular tensor calculation, opposite orientations, loop ends and leading coefficient.
source: [Uniform linearity of graph manifold groups](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.37/uniform-linearity.pdf) · §2 Proposition 2.1 pp. 3–4, §4 Proposition 4.3 and §5.1 pp. 9–10
found: 2026-12-29
---

## Statement

PROVED mechanism in the following sufficient form. In a finite connected graph of countable groups let vertex groups have faithful real representations $\rho_v$ of the same finite dimension. At each edge end $i$ let $P_i$ be the peripheral subgroup, $x_i,\phi_i$ a nonzero column and row fixed by it, $\phi_i x_i=0$. For opposite ends $i,j$ assume a real intertwiner $C_e$ from $j$ to $i$ transports $x_j$ to $x_i$ and $\phi_i C_e=\phi_j$, with $C_{\bar e}=C_e^{-1}$. For all ends $i,j$ at a common vertex assume $\phi_i\rho_v(g)x_j\ne0$ whenever $i\ne j$ or $g\notin P_i$. The fundamental group embeds in the same real general linear group.

## Why it works

CHECKED. Replace $C_e$ by $(I+\epsilon_e s x_i\phi_i)C_e$ with opposite signs on reversed edges. Square-zero gives the inverse rule and peripheral invariance preserves intertwining. In a reduced path of $k>0$ edges the coefficient of $s^k$ is a nonzero outer product times $k-1$ allowed pairings, with invertible end factors. One transcendental $s$ over the countable coefficient field works for every path. Length zero uses vertex faithfulness (CITED normal form).

PROVED way to obtain the hypotheses. On $E=\mathbb Z^2$ suppose every simultaneous generalized character of the initial restriction factors through $E/7E$. Tensor by a module restricting to the regular representation of that quotient. At **each** output character $\theta$ every old unipotent part occurs once, paired with $\theta\chi^{-1}$ for old character $\chi$. This costs a factor 49 and works even if the two fibre directions fail to span modulo seven. Match the full unipotent sums. In the source two length-two chains for each fibre covector exchange roles across a seam. Auxiliary rows and columns give zero pairings. Combine each pair of columns with weights $(1,t)$ and rows with $(1,t^2)$ and sum over the two roles. A nonzero geometric two-by-two pairing matrix gives a nonzero polynomial of degree at most three, so a first transcendental $t$ suffices.

## Limits

A regular edge representation must extend from each vertex. The unipotent sums and flags must match too. I did not verify all such extensions, especially the disk with cone orders divisible by seven.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED, no direct use seen. Tensoring over all edge characters of a continuous gauge group would have unbounded dimension. Algebraic nonvanishing has no uniform lower margin.
