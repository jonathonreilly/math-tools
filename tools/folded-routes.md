---
name: Folded random routes through dependent obstacles
does: Connect distant sites with a uniform exponential moment for encounters of two routes in the same sparse environment.
use_when: A second moment pays for mutual contacts and even long detours around rare clusters must be affordable.
kind: construction
field: Probability on lattices
status: proved
checked: Codex checked the fresh-block density, folded endpoints, animal series and pair count. The exterior-boundary theorem and full rejection estimates not rederived.
source: OpenAI math, [§8, dyadic paths](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-density-uniform-condensate-bound-for-dilute-Bose-gases-September-27-2026/build/sections/geometry.tex#L9-L208), [§7, good detours and moments](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Ground-state-condensation-in-the-dilute-hard-sphere-gas-September-24-2026/build/sections/lattice.tex), [§8, self-contained construction](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Bose-Einstein-condensation-at-positive-temperature-in-the-dilute-hard-sphere-gas-October-5-2026/build/sections/lattice.tex)
found: 2026-12-22
---

## Statement

**PROVED.** On $(\mathbb Z/K\mathbb Z)^3$ use periodic sup distance. A random datum determines a bad set $\mathcal B$ satisfying $P(A\subseteq\mathcal B)\le p^{|A|}$ for every specified set $A$. Fix integer $R\ge1$. For sufficiently small $p$ and large $K$, depending only on $R$, take endpoints with lifted displacement $(n,d_2,d_3)$, $K/10\le n\le K/8,\ |d_i|\le n$. On a datum-measurable event $E$ of probability at least $1/2$ there is a random simple nearest-neighbor path between the endpoints using only good vertices. For two draws independent given the **same** datum,
$$
 E_{\rm data}[\mathbf1_E E_{\rm paths}\exp(\kappa J_R)]\le C,\qquad
 J_R=\sum_{x\in\pi,y\in\pi'}\mathbf1_{\{d_\infty(x,y)\le R\}},
$$
where $C,\kappa>0$ depend only on $R$. At least $K^6/2000$ ordered pairs qualify for large $K$.

## Why it works

**CHECKED.** Make independent transverse displacements $Z_t=\sum_{i=1}^t v_i$ with
$$
 v_i=\tfrac12(1-2^{-1/4})\sum_{l\ge0}2^{-l/4}U_{l,\lfloor(i-1)/2^l\rfloor}
$$
and fresh independent uniforms on $[-1,1]$ per block. Add $Z_{\min(t,n-t)}$ to each corresponding linear interpolation before flooring. Refine in coordinate order. The same displacement read backward pins the end. Any forward interval of $k$ steps contains an aligned fresh block of length at least $k/4$, giving a two-coordinate conditional density $O(k^{-3/2})$. Against the other fixed path bounded speed reduces encounters to same-time boxes. Sum over ordered hitting times using $\sum k^{-3/2}<\infty$. This gives exponential moments for fixed-radius hits and for the soft distance sum $\sum_x e^{-d(x,\pi')/B}$ on nominal paths at fixed $B>0$.

**PROVED.** Reject wrapping or endpoint-trapping bad components, lift, bypass each first-to-last visit along the outer shell, project and erase loops. Shell connectivity is **CITED** from Timár. Added contacts cost $O_R(|F|)$ per enlarged-range component $F$ near both nominal paths. **CHECKED.** Expand first over disjoint components, apply the joint bad-set bound, then drop disjointness. A rooted size $m$ animal costs at most $q^m$, $q=A_R p e^{\kappa C_R}$, and spans at most $a(m+1)$ between paths for fixed range $a$. For $q\le e^{-2}$, summing gives at most $e\sqrt q\,e^{-d/a}/(1-\sqrt q)$ per nominal root at opposing distance $d$. Choose $\kappa$ first and $p$ second.

## Limits

**CHECKED.** The bound is averaged with the acceptance indicator. It gives neither worst-environment control nor small probability of contact at common endpoints. The two transverse coordinates are essential for this summability argument. See [unequal endpoints](silent-end.md) when contact probability itself must vanish.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open as geometry.** Test random connectors in a three-dimensional spatial slab, with bad cells determined before route sampling. First verify joint sparsity and that the likelihood cost per near meeting fits below $\kappa$ at fixed physical resolution. Routing alone is identical for U(1).
- **ARGUED · Bose condensation at critical scaling (2026-12-22), untested.** Check the joint defect exponent, since marginal sparsity does not control detours.
