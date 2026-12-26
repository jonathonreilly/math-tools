---
name: Occupation without an initial moment bound
does: Bound truncated local quadratic activity for a submartingale using only the sum of step variances and squared drifts.
use_when: One must find a deterministic scale on which very few paths remain moderate.
kind: concentration
field: Probability and analytic dynamics
status: proved
checked: Author of this entry checked the overshoot, return event and final stopped-displacement bound by hand.
source: §11 discrete Tanaka estimate https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Rigidity-of-Smooth-Billiards-with-a-Continuous-Caustic-Collar-September-24-2026/build/sections/11-sign-test.tex#L34-L99 | §11 witness cost https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Rigidity-of-Smooth-Billiards-with-a-Continuous-Caustic-Collar-September-24-2026/build/sections/11-sign-test.tex#L470-L617 | §11 history separation https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Rigidity-of-Smooth-Billiards-with-a-Continuous-Caustic-Collar-September-24-2026/build/sections/11-sign-test.tex#L738-L762 | §11 last hit https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Rigidity-of-Smooth-Billiards-with-a-Continuous-Caustic-Collar-September-24-2026/build/sections/11-sign-test.tex#L900-L977
found: 2026-12-22
---

## Statement

**PROVED.** For a real integrable submartingale \(X_0,\ldots,X_M\) with \(V=\sum_{m<M}\mathbb E(\Delta X_m)^2<\infty\) (second moments of increments), \(0<h<R\), an absolute \(C\) gives
\[
 \sum_{m<M}\mathbb E[1_{\{|X_m|\le h\}}\min((\Delta X_m)^2,h^2)]
 \le C h(h+R+\sqrt V)+CMh^2\min(1,V/(R-h)^2).
\]
No bound on \(X_0\) enters. If on each event \(A_m\in\mathcal F_m\) the conditional mean of the indicated cost is at least \(c>0\), some deterministic \(m<M\) has \(\Pr(A_m)\) at most this bound divided by \(cM\) for \(M>0\).

## Why it works

**CHECKED.** For \(\Phi(x)=\sqrt{x^2+h^2}+x\), the slope is nonnegative and \(\Phi''\ge5^{-3/2}/h\) on \([-2h,2h]\). Integrate along the first \(\min(h,|\Delta X|)\) of a step from \([-h,h]\). The convex remainder pays the truncated square divided by \(2\cdot5^{3/2}h\). Stop at the first \(X>R\) capped at \(M\). The tangent term has nonnegative expected contribution before stopping. The positive overshoot is bounded by the maximum absolute increment with expectation at most \(\sqrt V\). Starting above \(R\) incurs zero pre-stop cost. Any subsequent return to the small interval requires a fall by at least \(R-h\) in the martingale of centered increments switched on after stopping. Its terminal second moment is at most \(V\). The maximal inequality and worst possible remaining cost \(Mh^2\) finish the bound.

**PROVED.** The paper uses integrated transition lower bounds between two disks around a witness, then Fubini over enclosing windows, to pay for moderate values of \(\log|f|\). For a fixed number \(N\) of possible last sites it separates histories by averaging over more than \(10N\) disjoint scale intervals. Each path has at most \(N\) terminal history values. Some deterministic interval therefore avoids all of them with probability above \(0.9\).

## Limits

**CHECKED.** A terminal classification is not a stopping time. For each fixed nonempty candidate set \(J\), take the maximum of the stopped first hits, then each possible last site in \(J\). For a continuous martingale starting there, stop again upon exit from a disk of radius \(r\) or total quadratic variation \(2q\). The probability of exit with quadratic variation at most \(q\) is at most \(2q/r^2\) by the stopped second moment. Intersect with the terminal classification afterwards. A union over all candidates costs up to \(N2^{N-1}\). I did not check every analytic input establishing a small clock.

## Tried on

- ARGUED · Yang–Mills (2026-12-22) — Untested. Try the bounded martingale of conditional expectations of a pairing sign as slabs are exposed. Its total expected quadratic variation is at most one. To use occupation, first prove a conditional variance lower bound on the putative bad event. A mode spread thinly over all sites can violate that premise. A final-site union over the entire lattice would also lose uniformity.
