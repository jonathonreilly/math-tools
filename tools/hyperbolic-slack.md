---
name: Removing additive slack by orthogonal hyperbolic lifts
does: Replace a finite chain with additive distance error by an exactly Lipschitz chain at bounded displacement.
use_when: The same additive error controls every pair and the target is a hyperbolic plane of positive forms.
kind: comparison
field: Hyperbolic geometry and quasiconformal maps
status: proved
checked: Codex checked the Lorentz sign, off-diagonal distance and the zero-speed radius.
source: [Extremal dilatation and nonattainment on surfaces of infinite type](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.40/extremal-dilatation.pdf) · §2.2 Lemma 2.2 pp. 5–6 and §2.3 equation (2.1)
found: 2026-12-29
---

## Statement

PROVED. In curvature $-1$ hyperbolic two-space suppose $d(x_i,x_j)\le a|i-j|+c$ for $0\le i,j\le N$ with $a,c\ge0$. There exist $y_i$ with $d(y_i,y_j)\le a|i-j|$ and $d(x_i,y_i)\le\operatorname{arcosh}(e^{c/2})$. For $a=0$ the better common radius is $\operatorname{arsinh}(2\sinh(c/2)/\sqrt3)$. This applies to symmetric positive real two-by-two matrices of determinant one with distance $\operatorname{arcosh}(\mathrm{tr}(P^{-1}Q)/2)$.

## Why it works

CHECKED. In a larger hyperboloid choose a unit-speed line $g$, mutually orthonormal spacelike normals $e_i$ to its plane and $\cosh R=e^{c/2}$. Set $p_i=\cosh R\,g(ia)+\sinh R\,e_i$. Its axial displacement is $R$. For distinct indices the negative Lorentz product is $e^c\cosh(a|i-j|)\ge\cosh(a|i-j|+c)$. Thus $p_i\mapsto x_i$ is nonexpanding. Extend it one axial point at a time and use the images.

PROVED extension step. To add $q$ minimize $\max_i\cosh d(y,x_i)/\cosh d(q,p_i)$. The active gradient condition makes a positive combination of active $x_i$ parallel to $y$. Its negative Lorentz square is bounded by that of the same combination of $p_i$, itself at most the squared time component relative to $q$. Substituting the active ratio bounds it by one. For $a=0$ two of at most three supporting directions of the smallest disk subtend at least $120^\circ$, giving the stated radius by the cosine rule.

## Limits

An error only for adjacent pairs may accumulate linearly. The source dimension grows with the list. I did not audit the integration of measurable structures or the sharpness constructions.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED, no direct use seen. A two-dimensional positive form for a chosen channel does not bound the full transfer trace, and a per-step error is insufficient.
