---
name: Matching boundary jets by an odd determinant map
does: Finds a partial reflection that hides prescribed finite derivative data while retaining a uniformly detectable cross term.
use_when: There is a common two-component prefix, a symmetry of a suffix and more adjustable directions than matching constraints.
kind: construction
field: Characteristic evolution and topology
status: conditional
checked: CHECKED by Codex by hand for the odd map, jet count and quantitative direction separation. Uniform PDE dependence is an assumption.
source: https://doi.org/10.5281/zenodo.25644056 §§2–5 pp. 2–5, Lemma 1 and Theorem 1
found: 2026-12-28
---

## Statement

**PROVED** in the following abstract form of the paper's construction. Fix $J\ge0$, $0<\rho<\pi/4$, $\theta_1=0$, $(\theta_2,\dots,\theta_{J+2})\in S^J_\rho$, $c_i=(\cos\theta_i,\sin\theta_i)$. Suppose $Y_1,\dots,Y_{J+1}$ are continuous planar vectors on this sphere transforming under $\theta\mapsto-\theta$ by reflection across the first axis, with $Y_1=-\sum b_i c_i$, $b_i>0$. There is a parameter and a line reflection $O=I-2nn^T$ fixing every $Y_k$ and satisfying
$$\max_i |n\cdot c_i|\ge\sin(\rho/(2\sqrt{J+1})).$$

## Why it works

**CHECKED.** The $J$ determinants $\det(Y_1,Y_k)$ for $k=2,\ldots,J+1$ are odd. Borsuk–Ulam gives a common zero, vacuous for $J=0$. The first vector cannot vanish. Its line lies in the angle interval of the $c_i$. Some angle has absolute value at least $\rho/\sqrt{J+1}$ and one is zero. The line is far enough from one of those two.

**PROVED conditionally.** For spherical Einstein evolution with two free massless real scalars at small amplitude, use $F=r\phi$ on the initial cone $u=0,r=v$. Separate smooth prefix bumps of heights $\epsilon d_i>0$ in directions $c_i$. At a gap $v_0$ take $Y_k=\partial_u^k F(0,v_0)$. The equation $F_{uv}=2\kappa r_u m F/r^3$ with $\kappa=r_v/(1-2m/r)>0$, $r_u<0$ and positive accumulated Hawking mass on part of each bump gives the required first vector. Append the same bump of height $\epsilon d$ in directions $\pm n$. Differentiating the radial transport for $r\phi_u$ through order $J$ needs corner derivatives of $F$ through $J+1$. Orthogonal pairings then match stress through $J$ and metric through $J+1$. At prefix and suffix peak labels $(u_i,v_*)$ the leading Ricci difference is $-32\pi\epsilon^2 d d_i(n\cdot c_i)/(v_*-u_i)^4$.

## Limits

**ARGUED.** The last separation uses regular characteristic evolution with a regular center and a uniform first variation around flat space on the fixed compact region. The parameter may change with amplitude and $J$. There is no all-orders conclusion from these zeros.

## Tried on

- Yang–Mills (2026-12-28). **ARGUED, untested.** Try to falsify a finite family of gauge invariant probe tests by matching them across a cut. First check that the reflection preserves the constraints and leaves a gauge invariant cross term. If every change is gauge equivalent, the construction fails.
