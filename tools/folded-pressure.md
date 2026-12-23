---
name: Transferring reflection positivity by a tilted pressure comparison
does: Transfers a reflection inequality from a convenient geometry to a limiting state without proving equality of states.
use_when: The periodic seam moves the far wall and direct reflection of a torus is impossible.
kind: comparison
field: Gibbs states and lattice gauge theory
status: proved
checked: Codex verified the convex inequalities, translated straddling test and a varying-parameter extension by hand. The HP rigidity theorem and seam estimate were read selectively.
source: https://hexagonmath.org/pdf/2611.00321v2 §§13–14, especially Propositions 14.13, 14.16, 14.22–23 and 14.33, pp. 137–148, 158–159.
found: 2026-12-22
---

## Statement

**PROVED · sufficient hypotheses abstracted from HP.** Let $\omega$ be a translation- and reflection-invariant local weak limit of laws $A_j$. For every bounded continuous real positive-side local $F$, set $O=-(F\circ\theta)F$. Translate $O$ to $O'$ fitting strictly inside one allowed cell. Suppose an array $S_j$ of $n_j\to\infty$ reflected copies satisfies $A_j(S_j)=n_j A_j(O')$. Let $Z^A_j(t),Z^B_j(t)$ denote unnormalized partition functions with tilt $e^{tS_j}$ on two geometries, using the respective arrays. Require for each small fixed $t>0$
\[
 \log Z^A_j(t)\le\log Z^B_j(t)+o(n_j),\quad
 \log Z^B_j(0)-\log Z^A_j(0)=o(n_j),\quad
 \partial_t\log Z^B_j(t)=n_j B_{j,t}(O').
\]
Assume along a sequence $t\downarrow0$ there are successive local limits of $B_{j,t}$, first $j\to\infty$ on subsequences, then $t\downarrow0$, giving a law $\nu$ reflection positive at the original wall and invariant under the translation used for $O$. These data can depend on $F$. Then $\omega$ is reflection positive on bounded continuous local tests.

## Why it works

**PROVED** In HP a folded half-box vector $v$ gives $Z^A(t)=\langle Yv,v\rangle$ with a unitary seam permutation, $Z^B(t)=\|v\|^2$. Jensen on A and convexity on B give
\[
 t n_j A_j(O')\le\log Z^B_j(0)-\log Z^A_j(0)+o(n_j)+t n_j B_{j,t}(O').
\]
Take limits in the prescribed order. Thus $\omega(O)=\omega(O')\le\nu(O')=\nu(O)\le0$. Complex tests follow by reflection invariance. On the dyadic three-tori HP uses $n_j=2L_j^3/h^3$ and a seam of order $L_j^2\log L_j$ at fixed spacing and fixed cell width $h$. The source-free comparison law recovers two-site translations through a Gibbs rigidity theorem. It uses temporal gauge, a layer exchange from transfer-operator norm bounds and injectivity of conditional Gaussian convolution to recover the whole state from two layers.

**CHECKED · extension.** If folding holds at a parameter $d_*$ and A actually uses $d_j\to d_*$, it suffices that $n_j^{-1}\log Z^A_j(t,d)$ and its untilted version are equicontinuous there. Convexity in $d$ and uniform upper and lower bounds on a larger interval suffice by bounding secants. Each comparison then costs $o(n_j)$. No estimate on the change of a local expectation with $d$ is required.

## Limits

**CHECKED** Moving a test wholly into a cell generally destroys its reflected-product form about the original wall. Translation invariance of the final comparison law is essential for moving it back. At fixed volume the seam need not be small in absolute size. No rate uniform in the lattice spacing follows.

## Tried on

- **ARGUED · Four-dimensional Yang–Mills (2026-12-22), open as a state-selection test.** First check if the Wilson limit already has diagonal positivity by LANE o4-two-point.md §5. A surviving seam per site or failure of translation rigidity kills this fallback. No bound of order 0.01 follows.
- **ARGUED · Gapped scalar QED₃ with rotations (2026-12-22), open for formalization.** Apply the varying-parameter version at each fixed cutoff on a dyadic subsequence. See the detailed comparison in assessment.md.
