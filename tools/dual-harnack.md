---
name: Two-sided Harnack contraction for a nonlinear semigroup
does: Use a common Harnack constant for the upper flow and its reflected lower flow to contract oscillation without a common transition density.
use_when: A positive flow preserves constants but need not commute with negation.
kind: decay-and-gaps
field: Nonlinear diffusion
status: proved
checked: CHECKED here, joint use of both bounds gives a stronger factor than Lemma 5.4
source: https://arxiv.org/pdf/2612.36416 §§2.3, 5, Lemmas 5.1 and 5.4, Thm 5.5, pp. 6, 23–27
found: 2026-12-27
---

## Statement

PROVED setting. On a smooth connected compact boundaryless Riemannian manifold let $\Sigma$ be a nonempty compact convex orthogonally invariant set of symmetric $d\times d$ matrices with $0<\lambda I\le Q\le\Lambda I$. The intrinsic upper diffusion on bounded Borel functions solves $u_t=G(\nabla^2u)$ at positive times, $G(A)=\frac12\sup_{Q\in\Sigma}\operatorname{tr}(QA)$ in orthonormal frames. Both $G$ and $G_*(A)=-G(-A)$ have the same admissible Harnack constant $C\ge1$ from time $\tau$ to $2\tau$, $\tau>0$. Local Harnack theory is CITED. The paper proves contraction with $1-1/(2C)$.

CHECKED stronger version. For any order-preserving constant-preserving semigroup on bounded functions, assume for every datum $f$ that $v=T_t f-\inf f$ and $w=\sup f-T_t f$ each satisfy $\sup z(\tau)\le C\inf z(2\tau)$. Then for integers $n\ge1$,
$$\operatorname{osc}(T_{2n\tau}f)\le\left(\frac{C-1}{C+1}\right)^n\operatorname{osc}(f).$$

## Why it works

CHECKED. Write $R_t=\sup T_t f-\inf T_t f$. Adding gives $R_0+R_\tau\le C(R_0-R_{2\tau})$. Since $R_\tau\ge R_{2\tau}$ the result follows, including $C=1$. Restart with the current datum. The extremal intervals nest and converge to a point. For a sublinear Markov flow this gives the unique invariant sublinear expectation since any such expectation is trapped between the evolving extrema.

## Limits

The dual equation is essential for this proof. Constants can depend on geometry, dimension and time. The positive-time regularization and global Harnack chain are paper inputs which I did not reprove.

## Tried on

- Yang–Mills (2026-12-27) — ARGUED, untested on Wilson. Normalize a positive transfer operator by its ground state. Test two-time comparison on gauge-invariant functions at physical time. Kill a proposed proof if its constant grows without bound as links proliferate. Even a good oscillation rate need not bound a trace with multiplicity. See the product test in coverage.
