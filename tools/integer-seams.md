---
name: Perimeter control of a tilted integer Gaussian
does: Bound an integer height Laplace transform uniformly for sources charging squares at most linearly.
use_when: A covariance bound loses control of an exponential tilt carried by a long path.
kind: concentration
field: Discrete statistical mechanics
status: proved
checked: Codex checked the source charge and matching argument, taking free-cell convergence as input
source: https://github.com/mengkunli-byte/sine-gordon-mass-gap/blob/069442d801df3d991b617be3f59d8ec550c93dbe/D3.pdf §3, Lemma 6 and Proposition 7, especially pp. 16–18, (3.3)–(3.4)
found: 2026-12-26
---

## Statement

PROVED. On a finite subset of $\mathbb Z^2$ let $L_0$ be the positive unnormalized nearest-neighbour Laplacian with zero exterior. For $\kappa>\pi/2$, $s\ge0$, let $Y$ have law proportional to $e^{-Y^\top AY/2}$ on all integer vectors, with $A\succeq((\kappa L_0)^{-1}+sI)^{-1}$. There exist $b,C>0$ depending only on $\kappa,s$ such that
\[
 \sup_Q\frac{\sum_{i\in Q}|f_i|}{\operatorname{side}(Q)}\le b
 \quad\Longrightarrow\quad \log E e^{f\cdot Y}\le C\sum f_i^2 .
\]
Extend $f$ by zero and count sides of axis-parallel lattice squares in sites.

## Why it works

PROVED. Gaussian duplication modulo twice the lattice permits enlarging the lattice and lowering precision. Minorize the Fourier symbol by a finite-range walk with stiffness strictly between $\pi/2$ and $\kappa$. Lemma 6 supplies free cells whose face means approach their bulk mean and a fixed harmonic of the latter approaches one. Allow common shifts in multiples of $1/l$ for that harmonic. Round the scaled mean to an integer $q$. Retain large fixed seam penalties $B(g+d)^2$ for integer jumps $g$ and residual face differences $d$. Choose cell size after $B$ so $\|\sum_g e^{|g|}|e^{-B(g+d)^2}-1_{g=0}|\|_8$ is small.

CHECKED. Group active edges by shared vertex or unit square. Curl then vanishes separately, with zero exterior fixing each potential. Four matchings and Hölder give an $L^2$ product bound by the product of the $L^8$ costs. Each connected level set of either sign with perimeter $P$ fits in a square of at most $P$ cells per side. For cell side $m$, summing the charges over levels costs at most $(mb/l)\sum |g|$ by discrete coarea. Take $mb/l\le1/4$. Inversion of jumps and residuals cancels the linear source term. Mark one component in the interpolated log partition function. The squared sources on its bounding box are summable because the number of size-$k$ boxes through a site with multiplicity is at most $Ck^2 D^k$, absorbed by the small edge costs.

## Limits

Free-cell locking and the comparison to a finite-range model carry real analytic content and were not independently established here. The result does not cover the equality threshold, arbitrary shifts or a volume-filling constant source at fixed strength.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Untested. For a proposed integer flux description first test separate exactness of each component on the torus. Nonzero winding has no periodic potential, so a proof discarding those components misses the very pressure terms of interest.
