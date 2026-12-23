---
name: Chebyshev selection for overlapping coordinate changes
does: Convert bounded interaction degree into a dimension-free fractional certificate for arbitrary simultaneous changes.
use_when: A linear program packs overlapping changes and independent selection would apply conflicting edits at the same coordinate.
kind: bound
field: Analysis of Boolean functions
status: proved
checked: CHECKED by Codex for the dual scaling, nonnegative selection probabilities and degree count. The Markov brothers inequality is cited.
source: [140 · certificate lemma](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000140-aaronson-ambainis-proof/tex/certificates.tex#L5-L34)
found: 2026-12-22
---

## Statement

**PROVED.** On a finite product $\Omega=\prod_i\Omega_i$ let $f:\Omega\to[0,1]$ be a sum of functions each using at most $d$ coordinates. For every $x$ there exist nonnegative weights $W_i(x)$ with
$$
\sum_i W_i(x)\le\pi^2d^2/2,\qquad
|f(z)-f(x)|\le\sum_{i:x_i\ne z_i} W_i(x)\quad(z\in\Omega).
$$
For a bound on the increase alone halve the constant. No probability law on $\Omega$ is required.

## Why it works

**PROVED.** By linear programming duality the minimum one-sided sum equals the maximum total gain from fractional edits $x\to z$, with load at most one per coordinate. A rational optimal vertex gives a list of edits $z^1,\ldots,z^c$ with at most $M$ hits per coordinate. Divide the summed gain by $M$. Repeat the list and scale $M$ together to take $M\to\infty$.

Set $D=\lceil\pi\sqrt M/2\rceil$ and
$$
r(u)=\tfrac12(1-T_D(1-u(1-\cos(\pi/D))))=u\,q(u).
$$
It equals zero at zero, one at one, and lies in $[0,1]$ up to $M$ since $M(1-\cos(\pi/D))\le2$. Activate the edits by bits $y_j$. At coordinate $i$ let $u_i$ count active edits hitting it. Independently choose each possible **alternative** $z_i^j$ with probability $y_j q(u_i)$ among the hitting edits, retaining $x_i$ with probability $1-r(u_i)$. This is one categorical draw per coordinate. Equal values have their probabilities added.

**CHECKED.** Each probability has degree at most $D$. Conditional independence makes the expected value of $f$ a polynomial of degree at most $dD$ on the activation bits. Average them iid Bernoulli($s$), using multilinear reduction first. The derivative at zero is the sum of individual gains since a single activation is exact. **CITED** Markov brothers on $[0,1]\to[0,1]$ bounds the derivative by $(dD)^2$. Divide by $M$ and take the limit. Add the one-sided certificate for $1-f$.

## Limits

The degree counts coordinates in each summand. Nonlinear postprocessing can increase it. The argument gives existence separately for each $x$. It does not supply a cheap algorithm for the dual optimization. The source mentions a better constant on uniform bits.

## Tried on

- **CHECKED by hand · Yang–Mills (2026-12-22), worked for bounded local sums.** The normalized average of plaquette energies $(1-\operatorname{Re}\operatorname{tr} U_p/2)/2$ lies in $[0,1]$ and has interaction degree at most four. On any finite link grid this gives $L\le8\pi^2$. Direct face incidence gives the sharper $L\le4$ for that example. The test is more relevant for bounded signed sums with large cancellation. Applying it directly to an exponential of the entire action fails the bounded-degree test.
- **ARGUED · sensitivity versus degree.** To improve quantitative decision-tree bounds for special Boolean classes, test whether simultaneous changes have additional collision structure permitting a lower-degree selector. The general quadratic estimate alone supplies no improvement.
