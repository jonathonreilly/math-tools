---
name: One-sided spectral phase in a finite trace
does: Turns a unitary factorization into a subadditive cost that detects identity and evaluates exactly on weighted cycles.
use_when: An atom at the phase cut must contribute zero while a small negative twist must cost almost one.
kind: bound
field: Operator algebras and group theory
status: proved
checked: Codex checked cyclic differentiation, the side of the cut and the cycle identity including atoms.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Nonsingular-systems-of-equations-over-arbitrary-groups-October-5-2026/nonsingular-systems-over-arbitrary-groups.pdf §3.1–3.3, subadditivity and cycle formula and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Kervaire-Theorem-for-Groups-September-24-2026/The-Kervaire-Theorem-for-Groups-September-24-2026.pdf §2 and §4.3, phase and cycle computation
found: 2026-12-28
---

## Statement

**PROVED** for matrices over the group von Neumann algebra of any discrete group. **CHECKED** the same proof uses only a von Neumann algebra with faithful normal tracial state $\tau$. Use the unnormalized matrix trace $\tau_d=\operatorname{Tr}\otimes\tau$. Set $h(e^{2\pi it})=\{t\}$ in $[0,1)$ and $\ell(U)=\tau_d(h(U))$ by Borel functional calculus. For unitaries of equal size,
\[
 0\le\ell(UV)\le\ell(U)+\ell(V),\quad
 \ell(U)=0\iff U=I,\quad
 \ell(U)+\ell(U^{-1})=d-\tau_d(1_{\{1\}}(U)).
\]
If $T$ advances through $a$ slots cyclically, applying algebra unitaries $Q_i$ on the left after slot $i$, then
\[
 \ell(T)=(a-1)/2+\tau(h(Q_a\cdots Q_1)).
\]

## Why it works

**CHECKED.** Put $D=h(V)$ and $W_u=U\exp(2\pi iuD)$. For a smooth circle function $f$, differentiation with respect to the normalized angle gives
$\partial_u\tau_d(f(W_u))=\tau_d(f'(W_u)D)$ by cyclicity on integer powers and absolutely summable differentiated Fourier series. If $f'\le1$ this is at most $\tau_d(D)$ by sandwiching $I-f'(W_u)$ by $D^{1/2}$. Smooth $h$ by averaging forward shifts of size in $(0,\varepsilon)$. Every positive difference quotient is at most one, and at the cut the averages tend to zero. Integrate then use bounded convergence. Faithfulness detects identity.

Conjugating the shift by diagonal successive $a$th roots of unity rotates its spectrum by $1/a$ turn. Sum the $a$ phases at these rotations. The fractional parts are a permutation of $(j+\{at\})/a$ for $0\le j<a$. The $a$th power has conjugate diagonal entries, giving the formula including when $at$ is integral.

## Limits

It is a directed discontinuous cost. Symmetric smoothing would assign half to an identity eigenvalue. Unnormalized matrix trace matters. The proof uses finite trace, and no passage to a semifinite setting with infinite identity trace was checked.

## Tried on

- **CHECKED · Yang–Mills (2026-12-28), failed as a size of curvature.** For a nonidentity fundamental SU(2) matrix the eigenangles are opposite, hence $\ell=1$ even arbitrarily close to identity (ordinary matrix trace). Scalar twists recover angle thresholds, but the untwisted cost is insensitive to the Wilson energy. No cutoff estimate follows.
- **PROVED · Equations over arbitrary groups (2026-12-28), worked.** In the left regular representation the identity atom has trace one for the identity word. Twist the other cycles from below and reserve the compensating positive twist for one unknown boundary.
