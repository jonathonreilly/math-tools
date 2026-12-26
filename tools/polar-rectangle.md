---
name: Polar decomposition of a random commuting square
does: Recover a common abelian group of unitary parts from two operator identities and a conditional product law.
use_when: Two paths through a rectangle agree also after reversing the horizontal arrows, but no lower singular-value bound is available.
kind: rigidity
field: Ergodic theory and operator theory
status: proved
checked: CHECKED by Codex by hand for fixed squares, dense-range cancellation and the support argument.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Rokhlins-multiple-mixing-problem-for-one-transformation-September-23-2026/paper.pdf §4, rectangle identities, fixed squares and normalization
found: 2026-12-22
---

## Statement

**PROVED** on the reduced spaces in §4. Take separable complex Hilbert spaces at the four vertices and measurable contractions $F(x),G(y)$ along the top and bottom from right to left, $K(c),N(d)$ up the left and right. Each family and its adjoints must have ranges spanning the whole destination essentially (no nonzero vector perpendicular to almost every range). Take standard Borel parameters with $(z,x,y)$ and $(z,c,d)$ each pairwise independent and $(x,y)$ independent of $(c,d)$ given $z$. Suppose almost surely
$$ FN=KG,\qquad F^*K=NG^* .$$
Each operator's two positive squares are deterministic and injective. Its polar part is unitary. Under fixed identifications of the four spaces, the four polar parts $a,b,c_0,d_0$ have a common closed abelian group as support in the strong topology, admit simultaneous diagonalization and satisfy $ab^{-1}=c_0d_0^{-1}=h(z)$ almost surely. Thus every diagonal character of the ratio factors along either pair.

## Why it works

**CHECKED.** $KK^*F=FNN^*$ uses just the independent triple $c,x,d$. Replace $c$ by an independent copy with $x,d$ fixed. The difference kills the essential range span of $F$. Adjoint and rotated equations fix the other squares. Their kernels vanish by the adjoint span hypothesis. From $F^*FN=NG^*G$ get $|F|N=N|G|$ by polynomial approximation. Cancel $|G|$ on its dense range, then use uniqueness of polar decomposition to obtain $ad_0=c_0 b$.

At one typical $z$, the identity holds on a product of conditional pair supports by continuity. Choose one pair on each side as reference edges to identify the spaces. Setting either pair to identities forces the other pair diagonal there. The two kinds of marginal supports therefore commute across kinds. For general $z$ the horizontal law $\rho$ is unchanged by $u\rho v^{-1}$ for actual vertical pairs $(u,v)$ by conditional independence. Unconditional vertical independence and continuity extend this to the whole support product. Set $v=1$ and interchange roles to obtain equal supports, translation invariance and inverses. The ratios are conditionally independent and equal, hence functions of $z$. Average conjugates of a positive injective trace-class operator under the invariant probability. Its finite-dimensional positive eigenspaces span and carry commuting unitaries.

## Limits

The spanning condition is essential before cancellation. No stability estimate follows for approximate rectangles with small singular values. The preceding saturated extension and the later measurable block construction were not independently established.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED, untested diagnostic only. Test exact conditional identities on two alternative orders of transporting a noncentral SU(2) mode across a plaquette. If all hypotheses hold, the reduced polar parts must commute in fixed frames. An order-dependent commutator in the normalized support rules out that ansatz. Exact abelianization alone gives no decay rate.
- ARGUED (2026-12-22) · Untested. For joining rigidity of higher-rank actions, look for the second adjoint identity before attempting any diagonalization.
