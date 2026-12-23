---
name: Removing auxiliary forces at a projected fixed point
does: Solve an augmented family on a weakly compact ball and certify that its auxiliary multipliers vanish at a genuine solution.
use_when: The linearization has a kernel and only a few residual coordinates are tightly estimated.
kind: computation-to-proof
field: Nonlinear partial differential equations
status: proved
checked: Codex checked the fixed-point implication and found a scalar obstruction if the final inclusion is omitted. No profile certificate verified.
source: https://github.com/tristanbuckmaster/navier-stokes/blob/main/paper/finite-time-blow-up-navier-stokes.pdf §§7.3 and 7.8–7.9, (7.30)–(7.37), Proposition 7.10 pp. 42–44
found: 2026-12-22
---

## Statement

**PROVED** (abstract form of the parameter step). Let $K\subset\mathbb R^n$ be nonempty compact convex and $Z$ a nonempty closed ball of a Hilbert space with its weak topology. Given $(a,g)\in K\times Z$, suppose an augmented solve produces $v$ and $\beta\in\mathbb R^n$ with $N(v)\in Z$. Assume $(a,g)\mapsto (N(v),b(a)+\beta)$ continuous for the weak topology on the ball and ordinary topology on vectors. Let $D$ be invertible diagonal and $V$ invertible. Suppose **only for self-consistent solves** $g=N(v)$ one has
$$a'=a-D^{-1}V(b(a)+\beta)\in K.$$
Then some solve satisfies $g=N(v)$ and $b(a)+\beta=0$. For a box $|a_j|\le r_j$ it suffices to bound $|(V(b+\beta))_j-D_{jj}a_j|\le |D_{jj}|r_j$ at self-consistency.

## Why it works

**CHECKED** Project $a'$ to the nearest point of $K$. The resulting update together with $N(v)$ is a continuous self-map of a compact convex set, so has a fixed point by Schauder–Tychonoff. Its second component licenses the inclusion, hence the projection is now inactive. Invertibility kills the force.

**PROVED** In the paper $g$ stands for the quadratic advection, with constraints added to match the auxiliary forces. Weak convergence of gradients and strong local convergence of velocities identify the product against compact tests. Only now can the equation itself be paired with approximate adjoints. Bound sensitive coordinates separately, and the rest together in a weighted Euclidean ball. No continuity of the adjoint witnesses is required.

## Limits

With K = [0,1], D = V = 1, constant force 1 and a singleton ball, zero is a projected fixed point with force still 1. Weak continuity of a quadratic map also requires proof. This lemma supplies no small residual or inverse estimate.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, untested. For an exact blocking equation use the projection to enforce normalization and a finite number of counterterm conditions on both tori. Try varying only parameters legitimately free in one common construction. A nonzero outward residual on the self-consistent boundary or a required independent retuning of the two couplings kills this design.
- Three-dimensional Euler singularity formation (2026-12-22) — ARGUED. Modulation constraints could isolate a candidate profile if the transport part supplies the local compactness used above.
