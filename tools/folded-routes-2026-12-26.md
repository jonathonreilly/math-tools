---
name: Folded routes and unit winding through dependent obstacles
does: Connect distant sites with bounded exponential contact cost or route a unit winding with excess cost of order inverse side.
use_when: A second moment pays for mutual contacts and even long detours around rare clusters must be affordable.
kind: construction
field: Probability on lattices
status: proved
checked: Codex checked the fresh-block, folded endpoint, animal and pair estimates in the earlier entry and the translation, winding extraction and excess estimates here. Shell connectivity and the many-body hypotheses are imported.
source: https://doi.org/10.5281/zenodo.25643796 §3, Proposition 3.1, pp. 7–11. Earlier open paths in OpenAI math, [§8, dyadic paths](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-density-uniform-condensate-bound-for-dilute-Bose-gases-September-27-2026/build/sections/geometry.tex#L9-L208), [§7, good detours and moments](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Ground-state-condensation-in-the-dilute-hard-sphere-gas-September-24-2026/build/sections/lattice.tex), [§8, self-contained construction](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Bose-Einstein-condensation-at-positive-temperature-in-the-dilute-hard-sphere-gas-October-5-2026/build/sections/lattice.tex)
found: 2026-12-28
---

## Statement

**PROVED.** On $(\mathbb Z/K\mathbb Z)^3$ use periodic sup distance. A random datum determines a bad set $\mathcal B$ satisfying $P(A\subseteq\mathcal B)\le p^{|A|}$ for every specified set $A$. Fix integer $R\ge1$. For sufficiently small $p$ and large $K$, depending only on $R$, take endpoints with lifted displacement $(n,d_2,d_3)$, $K/10\le n\le K/8,\ |d_i|\le n$. On a datum-measurable event $E$ of probability at least $1/2$ there is a random simple nearest-neighbor path between the endpoints using only good vertices. For two draws independent given the **same** datum,
$$
 E_{\rm data}[\mathbf1_E E_{\rm paths}\exp(\kappa J_R)]\le C,\qquad
 J_R=\sum_{x\in\pi,y\in\pi'}\mathbf1_{\{d_\infty(x,y)\le R\}},
$$
where $C,\kappa>0$ depend only on $R$. At least $K^6/2000$ ordered pairs qualify for large $K$.

**PROVED · Closed version (Goel).** Keep the same torus, joint bad-set bound and $J_R$. For each integer $R\ge1$ and tolerance $\delta\in(0,1)$, there are $p_0,\kappa>0,C<\infty,K_0$ depending only on $R,\delta$. For $p\le p_0,K\ge K_0$, a randomized rule rejects with probability at most $\delta$ or returns a simple good nearest-neighbor cycle oriented with winding exactly $(1,0,0)$. For two draws independent conditional on the same bad set, with $A$ double acceptance,
$$
\mathbb E[\mathbf1_A(\exp(\kappa J_R)-1)]\le C/K .
$$
The subtraction inside the indicator matters. It implies $\Pr(A,J_R>0)\le C/[K(e^\kappa-1)]$.

## Why it works

**CHECKED.** Make independent transverse displacements $Z_t=\sum_{i=1}^t v_i$ with
$$
 v_i=\tfrac12(1-2^{-1/4})\sum_{l\ge0}2^{-l/4}U_{l,\lfloor(i-1)/2^l\rfloor}
$$
and fresh independent uniforms on $[-1,1]$ per block. Add $Z_{\min(t,n-t)}$ to each corresponding linear interpolation before flooring. Refine in coordinate order. The same displacement read backward pins the end. Any forward interval of $k$ steps contains an aligned fresh block of length at least $k/4$, giving a two-coordinate conditional density $O(k^{-3/2})$. Against the other fixed path bounded speed reduces encounters to same-time boxes. Sum over ordered hitting times using $\sum k^{-3/2}<\infty$. This gives exponential moments for fixed-radius hits and for the soft distance sum $\sum_x e^{-d(x,\pi')/B}$ on nominal paths at fixed $B>0$.

**PROVED.** Reject wrapping or endpoint-trapping bad components, lift, bypass each first-to-last visit along the outer shell, project and erase loops. Shell connectivity is **CITED** from Timár. Added contacts cost $O_R(|F|)$ per enlarged-range component $F$ near both nominal paths. **CHECKED.** Expand first over disjoint components, apply the joint bad-set bound, then drop disjointness. A rooted size $m$ animal costs at most $q^m$, $q=A_R p e^{\kappa C_R}$, and spans at most $a(m+1)$ between paths for fixed range $a$. For $q\le e^{-2}$, summing gives at most $e\sqrt q\,e^{-d/a}/(1-\sqrt q)$ per nominal root at opposing distance $d$. Choose $\kappa$ first and $p$ second.

**CHECKED · Closed version.** Use longitudinal levels $0,\dots,K$ and zero transverse drift, translating the folded transverse process by an independent uniform offset per draw. On the first half let $X_t=\exp(-D_t/[3(R+2)])$ for simultaneous transverse separation $D_t$. Translation gives $\mathbb E\sum X_t\le C/K$ by summing an exponential on the two-dimensional torus. After revealing both offsets, the second route and blocks touching the first route's past, the fresh-block estimate gives a conditional future sum at most $B$ by summing $O((k^{-3/4}+K^{-1})^2)$. Ordered products of length $m$ thus cost $(C/K)B^{m-1}$. Expand the exponential using $e^{\theta x}-1\le(e^\theta-1)x$ on $[0,1]$, taking $(e^\theta-1)B<1$. Folding and bounded speed control nominal contacts and the soft distance sum by $C_R\sum X_t$. The disjoint animal expansion above adds a coefficient tending to zero with $p$ in this exponent. Keep the empty term subtracted throughout.

**PROVED / CHECKED.** With $a=R+2$ reject components of range $a$ and size at least $s=\lfloor K/(20a)\rfloor$, or a starting lift trapped in a filled bad component. The union bound costs $K^3(A_a p)^s+C\sum_{m\ge1}m^3(A_1p)^m$ for rooted animal constants $A_j$. Assign shell detours the index of the first deleted visit. Indices stay ordered, longitudinal deviations are below $K/10$ and transverse spans below $K$. Every forward subloop therefore winds either zero or once in the desired direction. Erase only zero-winding loops, stopping at the first simple unit loop. Ordinary loop erasure of the entire closed walk would lose the signal.

## Limits

**CHECKED.** The bound is averaged with the acceptance indicator. It gives neither worst-environment control nor small probability of contact at common endpoints. The two transverse coordinates are essential for this summability argument. See the library's silent-end entry on unequal endpoints when contact probability itself must vanish.

**CHECKED.** The closed result needs a free transverse translation. Fixing a common base point forces $J_R\ge1$ on acceptance. It does not bound the second moment for changes whose likelihood already grows with a single route's length.

## Tried on

- **ARGUED · Yang–Mills (2026-12-28), open as a comparison test.** For a spatial winding insertion at fixed physical blocking, test whether two disjoint tubes have normalized likelihood product of mean one and near encounters cost at most $e^{\kappa J_R}$. A seam common to all draws, a required two-dimensional sheet, or a cost per unit length kills this geometry. A cheap shift of a flux can signal fluctuations instead of a gap. See [cyclic reassignment](cyclic-reassignment.md) and the [overlap obstruction](route-load.md).

- **ARGUED · Yang–Mills (2026-12-22), open as geometry.** Test random connectors in a three-dimensional spatial slab, with bad cells determined before route sampling. First verify joint sparsity and that the likelihood cost per near meeting fits below $\kappa$ at fixed physical resolution. Routing alone is identical for U(1).
- **ARGUED · Bose condensation at critical scaling (2026-12-22), untested.** Check the joint defect exponent, since marginal sparsity does not control detours.
