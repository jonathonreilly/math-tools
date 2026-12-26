---
name: Degree reduction by a filtered cut and join
does: Turn filling estimates in finitely many degrees into one additive bound for all loop homology degrees.
use_when: A product raises degree, a supported cut removes nearly the same filtration cost, and cutting the power retains the absolute unit.
kind: multiscale
field: String topology
status: proved
checked: Codex checked the degree remainder, the absolute-unit argument and all final length allowances.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Infinitely-many-closed-geodesic-images-on-every-Riemannian-sphere-September-24-2026/paper.pdf §5, filtered interchange and absolute unit, §6, uniform ordinary death
found: 2026-12-26
---

## Statement

PROVED. For any smooth metric on $S^n,\ n\ge3$, let $\Lambda=H^1(\mathbb R/\mathbb Z,S^n)$, M the constant loops, $X_a=\{\|\dot\gamma\|_{L^2}<a\}$. Use $\mathbb F_2$ coefficients. There is a metric-dependent D such that for all $a>0$ and $j\ge0$ every class of $H_j(X_a)$ dying in $\Lambda$ dies in $X_{a+D}$. The same holds relative to M. No regular-value or finite-prime hypothesis.

The transferable comparison uses length sublevels $\mathcal A_a$. A normalized p-cocycle T, $p\ge1$, vanishing on $\mathcal A_L,\ L>0$, defines a cut of degree $-q,\ q=n+p-1$. For absolute cycles x,y of degrees **both** $>n+p$, below a,b respectively,
$$
 \mu(D_Tx,y)\simeq \mu(D_Ty,x)\quad\text{below }a+b-L+4.
$$
Here $\simeq$ means homologous, and the join $\mu$ has degree $-n$.

## Why it works

PROVED. Cross x with the cut time interval, cap near equality of the initial and current points by a diagonal Thom cocycle vanishing on the diagonal itself (mod-two Euler class zero). Close the two pieces with short arcs, cap with T on the first, and keep the second. This kills time endpoints, saves L up to 1, and preserves global boundaries. For the join cap on nearby initial points, rotate the first loop to match and concatenate, at length cost ≤ 1 beyond the input sum by choosing the radius after fixing the finite chains. Cut the joined loop instead. In its second half a spare first-factor simplex step beyond the $n+p$ budget forces degeneracy. In the first half move the test back and exchange cap order by a supported cup-one homotopy. Half-period translation of the **whole** joined loop exchanges factors. This retains the length saving throughout.

CITED. Hingston–Rademacher supply powers and resonance constants $\alpha>0,C_H$. Write $d=n-1,\ m=\lfloor(j-2)/(2d)\rfloor,\ q=2md,\ p=q-d$. Take a cycle S representing the m-th loop-product power of $\Theta$ in degree $n+q$, and T representing the m-th relative cohomology power of the degree-d class. Their thresholds are
$$
 l=(n+q+C_H)/\alpha+2,\qquad L=(p-C_H)/\alpha-2.
$$
CHECKED. On the next power z the relative pairing gives $D_Tz=\Theta$ in homology. Interchange with S therefore gives a nonzero join of $D_TS$ with z. Rank one in degree n forces $[D_TS]=[M]$. This recovers a component a purely relative test would miss.

For large j the remainder $r=j-q$ lies in $[2,2n-1]$, so both degree inequalities hold. Fill $D_Tx$ in degree r, and $D_TS-[M]$ in degree n. Join the fillings with S and x respectively. If $D_*$ is the maximum of the finitely many low-degree increments through a threshold covering $p\le n+1$ or $L\le0$ and all remainders, both joined levels are ≤ $a+l-L+D_*+2$. Interchange and the unit finish with $D=l-L+D_*+6$, independent of j. Constant speed returns to $X_a$. The projection $1-i_\#(\mathrm{ev}_0)_\#$ for inclusion i of constants handles relative cycles.

## Limits

I did not rebuild all small-chain support comparisons, the resonance theorem or the analytic reparametrization. An unfiltered product identity gives no length bound. Removing the constant component destroys the unit step.

## Tried on

- ARGUED · Yang–Mills (2026-12-26) · No direct use. Filtration here measures maximal length in the support of a chain. Partition sums count every term. Exponential multiplicity can overwhelm a bounded support cost.
- ARGUED · Infinitely many closed geodesics on complex projective spaces (2026-12-26) · Open transfer. Test first for a coefficient field with vanishing diagonal Euler restriction and a cut power pairing onto the absolute unit. A residual extra component in degree n needs separate control.
