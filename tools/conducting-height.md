---
name: An almost straight coordinate from extremal conductivity
does: A deficit in a Laurent coefficient bounds the cost of making a height constant on every omitted component.
use_when: A normalized extremal map can be postcomposed by arbitrary finite-contrast deformations inside its holes.
kind: bound
field: Planar Sobolev theory
status: proved
checked: CHECKED by Codex by solving the transmission problem for one disk and expanding the energy
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Removable-Boundaries-and-Rigidity-of-Circle-Domains-September-23-2026/build/sections/models.tex#L1-L46 (§ on retained scalar tests) | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Removable-Boundaries-and-Rigidity-of-Circle-Domains-September-23-2026/build/sections/conductivity.tex#L1-L170 (§ on almost straight coordinates) | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Removable-Boundaries-and-Rigidity-of-Circle-Domains-September-23-2026/build/sections/conductivity.tex#L171-L277 (§ on null pairs)
found: 2026-12-26
---

## Statement

**PROVED.** Let $B\subset\mathbb C$ be compact and totally disconnected, $G=\widehat{\mathbb C}\setminus B$. Fix finitely many continuous bounded real tests $u_i$ on the sphere in $W^{1,2}(G)$ with $(u_i,u_j)(B)$ of area zero for $i\ne j$. Use the nonempty class of univalent conformal maps $h:G\to\widehat{\mathbb C}$ normalized by $h(z)=z+b(h)/z+O(z^{-2})$ with these properties.

* Nonpoint components of $F=\mathbb C\setminus h(G)$ are closed Jordan disks, only finitely many above each positive diameter.
* Continue $h^{-1}$ by collapsing each component to its corresponding end in $B$. Each $u_i$ after this change is globally $W^{1,2}$ with gradient zero a.e. on $F$.

Write $\beta=\sup\Re b(h)<\infty$. If $\Re b(h)>\beta-d$, $d>0$, there is a continuous $v\in W^{1,2}_{\rm loc}(\mathbb C)$ constant on each component of $F$, $\nabla v=0$ a.e. there, with
$$
 \int_{\mathbb C}|\nabla(v-Y)|^2\le2\pi d,\qquad w=X+iY.
$$
On each compact set $v-Y\to0$ uniformly as $d\downarrow0$ for the constructed choices. For any continuous real $U\in W^{1,2}_{\rm loc}$ flat a.e. on $F$ in the same gradient sense, $(U,v)(F)$ has area zero.

## Why it works

**PROVED.** Put $k=1+(n-1)1_F$, $n\ge2$. Solve $a_X=k v_{n,Y}$, $a_Y=-k v_{n,X}$ for the principal plane homeomorphism $\phi=a+iv_n=w+c/w+O(w^{-2})$. The real-linear Beltrami equation has coefficient $(k-1)/(k+1)<1$ multiplying $\overline{\phi_w}$. The Beurling isometry and quasiconformal factorization are **CITED**. Postcomposition preserves the class, so $\Re c\le d$.

**CHECKED.** On a large disk of radius $L$, $\int k|\nabla v_n|^2$ is image area $\pi L^2+o(1)$, whereas $\int v_{n,Y}$ is the boundary integral against the vertical normal, $\pi L^2-\pi\Re c+o(1)$. Thus
$$
 \int|\nabla(v_n-Y)|^2+(n-1)\int_F|\nabla v_n|^2=2\pi\Re c.
$$
As a separate PDE test take $F=\{|w|\le R\}$. Match $w+c/w$ to $b(nX+iY)$ on the circle. Then $b=2/(n+1)$ and $c=R^2(n-1)/(n+1)$. The interior contribution including the penalty is $\pi R^2(1-2b+nb^2)$, the exterior contributes $\pi c^2/R^2$, giving exactly $2\pi c$.

**PROVED.** Oscillation squared on $B_r$ times $\log(R/r)$ is bounded by $2\pi\int_{B_R}|\nabla v_n|^2$ by boundary extrema and integration over circles. This gives compactness independent of distortion. Let $n\to\infty$ first. A uniform exterior estimate fixes the additive constant as $d\to0$. Through every point of a limit level, a Hausdorff limit of pulled-back horizontal arcs reaches any given surrounding circle. Coarea and smooth approximation on finite-length typical levels then force the null-pair assertion.

## Limits

Jordan disks allow postcomposition. Roundness would be lost. Nonemptiness uses the companion transfer theorem (**CITED**). The disk check concerns the differential equation only. I did not audit the full level-set or end correspondence proofs.

## Tried on

- **Yang–Mills (2026-12-26), ARGUED, no direct use.** An analogue would require a defect already controlling the energy of penalized boundary coordinates uniformly in the penalty. The group-independent square completion supplies no such defect.
- **Conformal removability of random planar sets (2026-12-26), ARGUED, untested.** Look for a stable family of extensions carrying prescribed traces. A necessary first check is that the joint trace of every pair has zero area.
