---
name: Tail order for nonlinear Gaussian recursions
does: Integrated upper tails of covariance paths compare hierarchical Gaussian rewards without concavity of the terminal function.
use_when: A variational contact gives only increasing directions, or terminal data are only measurable.
kind: comparison
field: Perceptron variational formulas
status: proved
checked: CHECKED by Codex — recomputed neighboring variance derivatives, the direction of order and depth-independent terminal approximation. No verification of the contact-point construction.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-free-energy-of-the-Ising-random-perceptron-September-24-2026/build/sections/model.tex#L17-L64 §2, recursion | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-free-energy-of-the-Ising-random-perceptron-September-24-2026/build/sections/variational.tex#L62-L191 §3, variations and tail order | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-free-energy-of-the-Ising-random-perceptron-September-24-2026/build/sections/extensions.tex#L14-L65 §8, Borel extension | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-free-energy-of-the-spherical-random-perceptron-September-24-2026/build/paper.tex#L554-L639 §3, spherical analogue
found: 2026-12-22
---

## Statement

**PROVED.** For a nondecreasing step path \(q:(0,1)\to[0,1]\) with values \(q_i\) on \((\zeta_i,\zeta_{i+1})\), \(0=\zeta_0<\cdots<\zeta_k=1\), set \(q_{-1}=0,\ q_k=1,\ U_k=f\). For \(i=k,\ldots,0\),
\[
 U_{i-1}(x)=\zeta_i^{-1}\log E\exp\{\zeta_i U_i(x+\sqrt{q_i-q_{i-1}}G)\},
\]
with ordinary expectation of \(U_i\) for \(\zeta_i=0\) and \(G\) standard normal. Set \(V_f(q)=U_{-1}(0)\). For bounded Borel \(f\) this extends continuously in \(L^1\) to all such monotone paths. If \(\int_s^1(p-q)\ge0\) for every \(s\), then \(V_f(p)\le V_f(q)\). For smooth compactly supported \(f\) the Lipschitz constant is at most \(\|f'\|_\infty^2/2\). For \(|f|,|g|\le K\),
\(\sup_q |V_f(q)-V_g(q)|\le e^{2K}E|f(G)-g(G)|\).

## Why it works

**CHECKED.** Start a chain at zero and tilt each Gaussian transition by \(\exp\{\zeta_i(U_i(Z_i)-U_{i-1}(Z_{i-1}))\}\). Differentiating in space shows \(U_i'(Z_i)\) is a martingale. Increasing \(q_i\) lengthens the incoming and shortens the outgoing variance. The second derivatives cancel, leaving
\(-(\zeta_{i+1}-\zeta_i)E[U_i'(Z_i)^2]/2\).
The expectations of the squares increase, so summation by parts against nonnegative tails proves the sign along the segment. Equal levels follow by continuity. For terminal interpolation the log likelihood telescopes to the terminal value minus a convex average of the earlier values. It is bounded by \(2K\) independently of depth. Smooth approximation in Gaussian \(L^1\) thus transfers order and continuity. Interval averaging preserves the tail inequalities at partition endpoints and hence throughout for the approximants.

## Limits

**CHECKED.** Order does not imply unrestricted concavity. The \(e^{2K}\) estimate deteriorates in a hard-constraint or low-temperature limit. In the papers a separate synchronization argument orders spin overlaps and tree labels so that field directions give the required tails.

## Tried on

- **ARGUED · SU(2) (2026-12-22), untested.** Look for an exact conditional Gaussian representation of scale increments whose terminal reward includes all scalar corrections. Reject if noncommuting covariance directions leave an indefinite second-derivative term, or if \(K\) grows with β without a replacement bound. No such representation is established for Wilson weights.
