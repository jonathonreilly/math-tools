---
name: Harmonic interaction under finite translations
does: Split off a compact jump, translate it at fixed self-energy and vary its traces to exclude a separated crack.
use_when: A whole-space quadratic minimization permits rigid translations of a defect and independent amplitude variations on a patch.
kind: rigidity
field: Free discontinuity problems
status: proved
checked: CHECKED by Codex by localizing the distributional Laplacian, estimating the outer annulus and testing the dimensional restriction.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Interior-regularity-of-planar-Mumford-Shah-minimizers-September-24-2026/Interior-regularity-of-planar-Mumford-Shah-minimizers-September-24-2026.pdf §4, isolation, and §5, translated interaction and jump variations (geometry.tex and interaction.tex)
found: 2026-12-22
---

## Statement

PROVED. Let $H\subset\mathbb R^2$ be closed, rectifiable and locally of finite length, with connected complement. Suppose $v\in W^{1,2}(B_R\setminus H)$ for every $R>0$, $\int_{B_R\setminus H}|\nabla v|^2\le C(1+R)$ for $R\ge1$, and $(v,H)$ minimizes Dirichlet energy plus crack length against every compactly supported change of both objects (compare on a disk containing the change). There is no compact $A\subset H$ of positive length at positive distance from the closed remainder $B=H\setminus A$, containing a neighborhood in $H$ consisting of one embedded $C^1$ arc. Allow empty $B$.

If $H$ is the support of its length measure and almost every point has such an arc neighborhood, this excludes **every** bounded component. In a closed ball containing that component in its interior take the clopen class of a point under chains of step $<1/n$. The nested intersection is its component by compactness and positive distance between separated compact pieces. For large $n$ the class misses the boundary sphere. It is a compact, relatively open set of positive length separated from the remainder.

## Why it works

Take $h=\chi v$ with smooth compact cutoff equal to one near $A$ and supported off $B$. Project its ordinary off-crack gradient $e$ onto the $L^2$ closure of smooth compactly supported gradients, writing the projection as $\nabla\phi$. Normalize $\phi$ at infinity. Exterior finite energy leaves only decaying harmonic modes, so $\phi=O(r^{-1})$, $\nabla\phi=O(r^{-2})$. Put $F=h-\phi$, $p=e-\nabla\phi$, $f=v-F$, $G=\nabla f$. Value variations give $\operatorname{div}\nabla v=0$ for the gradient density on the whole plane. Thus $p,G$ are divergence free, $f$ is harmonic across $A$ off $B$, and $\operatorname{curl}p$ is supported on $A$.

Repeat with any compactly supported $h'\in W^{1,2}(\mathbb R^2\setminus A)$ to get $P,q$. Translate $A,F,P$ by $t$ and compare to $f+F_t+\sigma P_t$ for small $t$ and all real $\sigma$. With $I_p(t)=\int G\cdot p_t$ and similarly for $q$,
$$
 0\le2[I_p(t)-I_p(0)]+2\sigma[I_q(t)+\langle p,q\rangle]+\sigma^2\|q\|_2^2.
$$
CHECKED. The annulus cutoff adds gradient of norm $O_\sigma(R^{-1})$ against $O(R^{1/2})$, also giving a summable dyadic cross term. Near all translates, test $\Delta_t p_t=\nabla^\perp\operatorname{curl}p_t$ against a cutoff of $G$. Its curl vanishes near the translated support. Far away $p_t$ is harmonic with integrable differentiated pairings. Thus $I_p$ is harmonic with an interior minimum, hence constant. Both signs of $\sigma$ now force $I_q$ constant for every test.

The projected gradient in $q$ pairs to zero by divergence and the same outer cutoff. Give $h'$ an arbitrary smooth jump on one side of the arc by extending the trace vertically with a cutoff. Integration by parts identifies $I_q(t)$ with that trace integrated against the normal derivative of $f$ on the translated arc, up to sign. Fixing one arc point gives a single constant directional derivative throughout a disk. In two dimensions harmonicity makes $f$ affine there and hence on the connected complement of $B$. Energy growth kills its slope. Taking $q=p$ kills $p$. The constant $v$ then permits deleting $A$.

## Limits

In dimension three $f(x)=x_2^2-x_3^2$ defeats the local affine inference from $\partial_1 f=0$. More independent normals would be needed. Minimality must allow changes of the jump traces, and the background need not have globally finite energy. CITED by the paper are compactness, regular arcs almost everywhere and model classification from planar theory. I did not recheck those theorems.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no direct use. Discrete sheet motion gives no open translation disk. Even in a continuum model test for a nonzero commutator in the translated field equation before invoking harmonicity.
- Higher-dimensional Mumford–Shah regularity (2026-12-22) — ARGUED, open. For a separated smooth patch try spanning at least $d-1$ independent normals. A flat patch in dimension three already fails that test.
