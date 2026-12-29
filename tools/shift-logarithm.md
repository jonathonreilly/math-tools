---
name: Removing a parameter derivative with a block logarithm
does: A shift commuting with a grading gives parameter-linear modes whose equations travel between spectral branches.
use_when: A grading differentiates a coupling but a compatible finite shift has separated leading eigenvalues.
kind: algebraic
field: Gromov–Witten theory
status: proved
checked: CHECKED by Codex by the inverse commutator, support calculation and branch-change sign
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Virasoro-Constraints-under-Projectivization-October-5-2026/build/sections/06-spectral.tex#L13-L333 (§6, resolvent calculus and block modes) | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Virasoro-Constraints-under-Projectivization-October-5-2026/build/sections/08-continuation.tex#L84-L257 (§8, continuation of tests)
found: 2026-12-26
---

## Statement

**PROVED.** Work in matrices on a finite dimensional complex space with holomorphic parameters $(y,\lambda)$, formal $z$ and optionally nonnegative additive degrees with positive integer filtration and finite decompositions. Complete in joint degree and $z$. Coefficients may be finite-order $\lambda$-differential operators. Let $T$ have order-zero constant reduction, $[T,\lambda]=zT$, and let $G=z\partial_z+\lambda\partial_\lambda+A$ commute with $T$, where $A$ is a matrix series starting at $z^{-1}$. Use a fixed local contour around one separated nonzero eigenvalue of the reduction, allowing Jordan blocks. Define $P,L$ by integrating $(\xi-T)^{-1}d\xi/(2\pi i)$ against $1,\log\xi$ there with one local logarithm.

Then $P$ and $L-zP\partial_\lambda$ are matrices without derivatives. $D=PG-(\lambda/z)L=PDP$ differentiates only $z$. The modes $U_0=z^{-1}P$, $U_j=z^{-1}(zD)^j$ for $j\ge1$ start no lower than $z^{-1}$ and add across disjoint blocks. Changing the logarithm by $2\pi i n$ sends $U_j$ to $\sum_{a=0}^j\binom ja(-2\pi i n\lambda)^{j-a}U_a$.

## Why it works

**CHECKED.** Expand around the reduced resolvent. At fixed filtration degree only finitely many corrections occur. For $R=(\xi-T)^{-1}$, $[R,\lambda]=zRTR=-z\partial_\xi(\xi R)$. Integrating gives $[L,\lambda]=zP$, $[P,\lambda]=0$. Commuting with $\lambda$ kills the leading derivative successively. Commutation with $G$ and $PL=LP=L$ give two-sided support, so $zD_iP_i zP_jD_j=0$ for $i\ne j$. The sign comes from subtracting the logarithm.

**PROVED.** Continue each finite linear test of the modes with single-valued analytic test data. If all modes pass on one sheet of a transitive cover, continuation gives the identities on every sheet, independently of logarithm by triangularity. In the paper $y=h^r(h+\lambda)$ gives a connected punctured cover. Ancestor degree bounds make each test finite. Sum the returning cluster before specializing.

## Limits

No norm control near a collision or a zero. Neither convergence of a full potential nor a way to manufacture the commuting shift follows. The localization and quantization comparisons were not checked here.

## Tried on

- **Yang–Mills (2026-12-26), ARGUED, untested.** A coupling shift would need an intertwiner for the full transfer family. Already compare the first two independent trace relations after the shift. Failure of the common grading identity kills this use. No such intertwiner found.
- **General Virasoro conjecture (2026-12-26), ARGUED, open here.** Seek master spaces with two fixed theories and transitive reduced shift spectrum. Distinct monodromy orbits block this transport.
