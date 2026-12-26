---
name: Resolvent of random marks conditioned to hit every cycle
does: Compute both mark marginals and ordered successor probabilities by one damped resolvent.
use_when: A random permutation has the exterior moment property and a small marking probability regularizes its constant mode.
kind: algebraic
field: Random loops and quantum spins
status: proved
checked: CHECKED here by the row expansion, including the factor for two marked endpoints
source: [Family 271, §4, soft-pin identities](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-spherical-magnetization-law-for-the-three-dimensional-quantum-Heisenberg-ferromagnet-October-5-2026/spherical-magnetization.pdf)
found: 2026-12-22
---

## Statement

PROVED. On a finite set let $\Pi_{ij}=\mathbf1_{\pi(i)=j}$ have mean $K$ and all expected minors equal to the corresponding minors of $K$. Use **rows** as starting points. Independently mark each vertex with probability $0<q<1$, set $w=1-q$, $D=I-wK$. Condition the joint experiment on every cycle having a mark. The conditioning probability is $\det D$. In this conditional law,
\[
 \Pr(i\text{ marked})=q(D^{-1})_{ii},\qquad
 \Pr(i,j\text{ marked and }j\text{ next after }i)=
 (q^2/w)(D^{-1})_{ij}\quad(i\ne j).
\]

## Why it works

CHECKED. At fixed unmarked set $Q$, [next-pin](next-pin.md) gives weight $\det(I-K_{QQ})$. Expanding rows of $D=qI+w(I-K)$ sums the choices. Forcing $i$ marked retains its identity row and pays $q$. For two endpoints delete both, leaving $G$. Summing the bordered hitting minors on $G$ gives
$q^2\det D_{GG}(K_{ij}+wK_{iG}D_{GG}^{-1}K_{Gj})$.
The off-diagonal entry of the two-dimensional Schur complement is $-w$ times the parenthesis. Inverting that complement and dividing by $\det D$ proves the formula. On a deterministic two-cycle, this gives $q^2/(1-w^2)$ as conditioning directly does.

## Limits

No diagonal successor formula of this form. A deterministic fixed point is always marked after conditioning. In the paper the trace bound also averages the random remaining set using a separate colouring identity. It does not hold pointwise with the set size as bound. I did not recheck the spatial comparison that follows.

## Tried on

- Yang–Mills mass gap (2026-12-22) — ARGUED, untested. A random reveal on an exchange representation could give a trace without fixing a worst exterior. First test whether the law after exposure actually has the required minors. Also measure the contribution $1/q$ of each closed class before using $q$ tending to zero.
