---
name: Covariance trace obstruction on a minimal face
does: Prove a separable lower bound on maximum entropy using a dimension estimate on every face.
use_when: An exponential family has complicated dependencies but known coordinate variances.
kind: bound
field: Convex geometry and combinatorics
status: proved
checked: CHECKED by Codex by contracting the Hessian on the tangent space and checking the cut count
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Entropy-and-Face-Dimension-of-the-Perfect-Matching-Polytope-September-23-2026/main.pdf §§2–3, positive-coordinate codimension and second variation, §6 for weights
found: 2026-12-22
---

## Statement

PROVED · For a finite loopless multigraph with $2m\ge2$ vertices and a perfect matching, let $x$ be any realizable vector of edge inclusion probabilities. Parallel edges are distinct. Write $H(x)$ for the greatest Shannon entropy in nats of a matching with this mean, $F=-\sum x_i\log x_i,\ B=-\sum(1-x_i)\log(1-x_i)$, taking $0\log0=0$. Then
$$
 F-(2-2/m)B\le H\le F .
$$
After removing zeros and forced edges with their endpoints one may use the coefficient separately on each remaining component.

CHECKED · Reusable test for a finite set of distinct vectors. On the minimal face of dimension $d$ of their convex hull, let $K$ be covariance under the maximum entropy law of mean $x$. If $J$ is twice differentiable along this face and $J-H$ has a local maximum at $x$, then $d+\operatorname{tr}(K\nabla^2 J)\le0$, taking the Hessian on the tangent space.

## Why it works

CHECKED · In the relative interior, the entropy optimizer is positive on all face atoms and proportional to $\exp(\theta\cdot a)$. Differentiating in the tilt gives covariance as the derivative of the mean. It is invertible on the tangent space because the atoms affinely span the face. Entropy has gradient $-\theta$ there so Hessian $-K^{-1}$. Test negative semidefiniteness against $K$ by congruence. For $J=F-cB$, Boolean variances give $0\ge d-s+(1+c)m$ on $s$ remaining fractional coordinates.

PROVED · For positive matching means $s-d\le3m-2$. Without a tight nontrivial odd cut only the degree equations bind (two vertices give a simplex). Across a tight cut $C$ contract each side separately. Match the crossing edge in both laws conditional on its label. Compatible tangent directions glue, and agreement costs at most $|C|-1$ constraints since both restrictions sum to zero. The child vertex counts sum to $2m+2$ and edge counts to $s+|C|$, closing induction. At a putative positive global maximum delete fixed coordinates. With original size $2M$, use $c=2-2/M+\epsilon$ to get $0\ge2-2m/M+\epsilon m>0$. Take $\epsilon\downarrow0$. Vertex-star entropy subadditivity with each coordinate covered twice gives the upper bound.

## Limits

CHECKED · The strict perturbation is necessary for this contradiction argument. Controlling only the ambient dimension misses tight faces. In a log partition function the resulting worst-case additive loss is $2m-2$ nats by $B\le m$. I did not check the rational optimization routine.

## Tried on

- Yang–Mills (2026-12-22), ARGUED · Open only as a search test for a **relative** entropy inequality on seam variables. Eliminate common bulk variables first. Kill the approach if the surviving trace defect grows with the number of boundary cells. Independent application of the displayed bound to the two volumes fails.
- Best universal matching entropy coefficient, ARGUED · Try an anisotropic positive test matrix in place of the full covariance on low-dimensional faces.
