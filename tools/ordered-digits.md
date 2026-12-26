---
name: Ordered digits with crossings after endpoint conditioning
does: Force many chances to cross thresholds while keeping all fixed hybrid endpoint laws square integrable.
use_when: A measurable identity holds for finite changes of digits, and equal marginals would make any ordered coupling trivial.
kind: construction
field: Ergodic theory and probability
status: proved
checked: Codex checked the density budget, posterior bin calculation, tag probability and weak-limit step by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Invariant-projection-counterexamples-for-every-irrational-rotation-September-27-2026/paper.pdf §3 compact-set transfer lemma, §4 digit couplings and conditional labels, Appendix A product version
found: 2026-12-22
---

## Statement

PROVED. Divide positive digit positions into successive finite blocks $J_s$ of sizes $m_s\ge200$. Use two labeled widths $a_s,b_s\in[1/m_s,1/4]$, $0<\kappa_s\le1/100$, $\sum_s\kappa_s^2<\infty$. In mixed radix let $q_1\ge1$ be integral and $q_{i+1}=r_i q_i$ with integer $r_i$ satisfying $1/r_i<\min(a_s,b_s)/2$ for $i\in J_s$. Write $u_i(x)=\{q_i x\}$ for the corresponding tail on the circle. For any one distinguished block $j$ there are endpoints $x,y$ with ordered digits, hence $u_i(x)\le u_i(y)$ for all $i$. Every deterministic hybrid of their digits has a density of $L^2$ norm at most
\[
 \exp\left(25\left(1+\sum_s\kappa_s^2\right)\right)
\]
relative to uniform measure. In $J_s$ fix $w=a_s$ or $b_s$ and thresholds $c_i\in[w,1-w]$. Given the **whole** $x$, independent labels force $u_i(x)<c_i\le u_i(y)$ with probability at least $\rho_s(w)/10$ per eligible index $u_i(x)<c_i$, where $\rho_s(w)=\kappa_s\sqrt{w/m_s}$. The reverse statement holds given $y$ at indices with $u_i(y)\ge c_i$. These are lower bounds on independent sufficient events. The crossings themselves need not be independent.

## Why it works

Use one common independent uniform digit modulo $q_1$, then independent pairs of raw uniforms with the following mixture at each position. For each width use two components of mass $\rho_s(w)$ each. They split $[0,1)$ at $1-w/2$ and $w/2$ respectively. In either component draw independently uniform below the split for $X_i$ and above it for $Y_i$. In the distinguished block also give mass $1/m_j$ to independent draws in the first and last intervals of length $1/(2m_j)$. Fill the remaining mass by one common uniform. Take the integer parts of $r_i X_i,r_iY_i$ as digits. CHECKED. With digits $A_i$ the point is $A_0/q_1+\sum_i A_i/q_{i+1}$. Its $i$th tail differs from $X_i$ by at most $1/r_i$. The distinguished block sees a tag with probability $1-(1-1/m_j)^{m_j}\ge1-e^{-1}$.

Each marginal density is below 10 since $\rho_s(w)/w\le\kappa_s$. Its squared $L^2$ distance from one is at most $40\kappa_s^2/m_s+10\,1_{s=j}/m_s$ by Cauchy–Schwarz on at most five perturbations. Binning decreases that distance. Multiply one plus these costs and use the bounded $L^2$ density martingale. CHECKED. For an eligible lower digit the entire bin lies below the top split. That component has density at least one there and forces the opposite tail across the threshold despite the rounding. Bayes gives the bound. The full digit sequence determines the endpoint and conversely almost surely. The posteriors therefore factor. Reverse the endpoints for the bottom split.

PROVED transfer. Changing only the first $D$ digits to those of $y$ gives $y_D$ with $y_D-x$ a multiple of $1/q_{D+1}$. Suppose for each such shift almost everywhere in $x$,
\[
 (1-p(y_D))\operatorname{diag}_k(F_k(y_D)/F_k(x))p(x)=0
\]
for a Borel orthogonal projection field on $\ell^2(\mathbb Z)$ and positive finite Borel $F_k$. If the ratios have a common finite upper bound almost surely on the sampled pairs for all $D$ and at the limit, the identity passes to $(x,y)$. Intersect the countably many full sets. Cap the ratios, then make all $F_k$ and projection columns continuous on a common compact set by Lusin with summable errors. The zero set there is closed by strong continuity. The hybrid density bound controls the discarded pairs uniformly. Apply the closed-set inequality for weak convergence and remove the cap.

## Limits

With identical uniform marginals the order would force equality in every coordinate. Selecting a hybrid adaptively can break the density bound. This lemma does not construct the rational-shift identities for an irrational rotation. The paper does that separately by sampling orbit powers. The appendix uses independent angle coordinates and a different tag width.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no direct ordered transport of two identical Wilson marginals. A possible use is to bias independent conditional link coordinates and then transfer an exact identity by uniform absolute continuity. Check first that ordering the coordinates forces the desired sign of the ratio for **every** representation label. Even one character changing monotonicity defeats the naive choice of angle.
