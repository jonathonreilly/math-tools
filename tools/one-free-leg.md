---
name: Simultaneous zero contractions with one exceptional tensor leg
does: Determines exactly when every complex tensor admits product rows annihilating all but one partial contraction.
use_when: Unused measurement tests must vanish together, including first-order variations at many sites.
kind: algebraic
field: Multilinear algebra and quantum nonlocality
status: proved
checked: CHECKED by Codex by verifying the Jacobian blocks, projective projection and convolution obstruction.
source: https://doi.org/10.5281/zenodo.25652736 §6 pp. 9–10 Lemmas 6–7
found: 2026-12-26
---

## Statement

PROVED. Let \(V_i=\mathbb C^{d_i}\), \(N\ge3,\ d_i\ge2\). Mark a site \(B\), put \(n_i=d_i-1\), \(b=n_B\), \(m=\sum_{i\ne B}n_i\), \(k=\max_{i\ne B} n_i\). Every tensor in \(\bigotimes_i V_i\) admits nonzero rows \(x_i\in V_i^*\) for which contraction against all rows except \(i\) is the zero vector for every \(i\ne B\) iff \(2k<m+b\). In particular one can leave a largest site exceptional.

## Why it works

CHECKED. Parametrize rows by \((1,y_i)\) near a reference point. For the multilinear evaluation \(f\), the equations become \(f=0,\ \partial_{i,a} f=0\) for \(i\ne B\). Make one tensor with a full-rank Jacobian at zero. Begin with \(y_{B,1}\). Add cross-site quadratic products pairing nonexceptional variables. If \(2k\le m\) and \(m\) is even, list by site and pair opposite halves. For odd \(m\), take one variable from each of the three largest groups, add all three products among them and pair the rest. The triangle Hessian has determinant 2. The reduced largest group has size at most \((m-3)/2\). If \(2k>m\), pair all other nonexceptional variables into the largest group and pair its remaining \(2k-m\) coordinates to distinct unused \(B\) variables.

The implicit function theorem gives an ordinary open set of tensors admitting solutions. The incidence equations on projective row spaces are closed and the projection is proper, hence its image is Zariski closed. It must be all tensor space. Conversely if \(2k\ge m+b\), make the contraction at a largest nonexceptional site the padded coefficient vector of the product of polynomials represented by all other rows. Its degree is at most \(m+b-k\le k\) and it never vanishes for nonzero rows.

## Limits

Complex projective parameters are essential to the argument. Rows need not be positive, related by symmetry, or common across several tensors. In the Bell application disjoint input labels allow separate choices for unused tests.

## Tried on

- Yang–Mills (2026-12-26), ARGUED, no present use. Nulling a boundary tensor by arbitrary complex rows gives no estimate for a positive trace over all states. Imposing invariant rows immediately changes the dimension test.
