---
name: Recovering all bounded boundary states from single-root tests
does: An invertible one-root response and a genus filtration produce finitely many tests spanning a disconnected state space.
use_when: Many incoming profiles must be paired exactly but one can only prescribe ordinary sources.
kind: construction
field: Relative Gromov–Witten theory
status: proved
checked: CHECKED by Codex by a finite jet argument and a two-root determinant
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Virasoro-Constraints-for-Projective-Complete-Intersections-September-24-2026/build/sections/caps.tex#L128-L275 (§ on cap tests, linearization and spanning) | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Virasoro-Constraints-for-Projective-Complete-Intersections-September-24-2026/build/sections/caps.tex#L457-L505 (§ on cap tests, gluing identity)
found: 2026-12-26
---

## Statement

**PROVED, algebraic part.** Take finitely many homogeneous root types of positive integer cost and all supercommutative monomials $x^\alpha$ of cost at most $H$, including $1$ and using each odd generator at most once. Write $\ell=|\alpha|$. Suppose a common invertible root-free factor has been divided out of the profile series $Z_\alpha(t,h)$ in formal even and odd sources over $\mathbb C((h))$. Suppose
$$
 h^\ell Z_\alpha=c_\alpha f(t)^\alpha+O(h),\qquad c_\alpha\ne0,
$$
coefficientwise, with the parity-preserving $f$ having surjective linear part at zero. Then a finite selection of source coefficient rows $([t^\nu]Z_\alpha)_\alpha$ spans the full dual over $\mathbb C((h))$. This also holds before division if it is by a unit in the source series ring. With a perfect pairing and both sides spanning, finite joint row combinations reproduce the pairing on the bounded space.

## Why it works

**PROVED.** The lowest genus power occurs precisely for separate connected genus-zero components each carrying one root. The paper gets linear surjectivity from triangularity in contact order and fiber power, with nonzero diagonal relative projective-space invariants (**CITED** from Hu–Li–Ruan). Choose a square invertible source minor. Subtracting $f(0)$ yields formal coordinates. Translation on polynomials is invertible too.

**CHECKED.** A polynomial of ordinary degree $\le H$ that vanishes through jet order $H$ after substitution must vanish, by reversing the formal coordinates through that order and then translating back. Thus the rows through order $H$ already suffice for the leading matrix. For $1,f,f^2$ with $f=a+bt+ct^2+\cdots$, the first three rows have determinant $b^3$, even when $a,c\ne0$. Scale the columns as above and lift the nonsingular minor in $h$. Undoing division uses only lower source coefficients.

## Limits

The inverse can be ill-conditioned. A bounded pairing alone says nothing about leakage to other outgoing profiles. The paper handles that separately by degree truncation and strict contact descent at zero correction degree. I did not verify all virtual geometry.

## Tried on

- **Yang–Mills (2026-12-26), ARGUED, open.** Try producing a finite representation cutoff on a cut torus by ordinary insertions on each side. First compute the smallest singular value and leakage on increasing boundary spaces. A vanishing singular value defeats a uniform unweighted inverse. The rank obstruction in the coverage note already excludes a fixed list of product tests.
- **General Virasoro conjecture (2026-12-26), ARGUED, untested.** Look for a triangular one-contact calculation on new degeneration caps before attempting disconnected gluing.
