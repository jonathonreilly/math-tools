---
name: Delayed phase prediction with a saturated register
does: Produce a continuously differentiable self-map with zero entropy and a homological eigenvalue two.
use_when: A forcing term must predict a fast angular iterate after an unbounded waiting time.
kind: counterexample
field: Smooth dynamics
status: proved
checked: Author of this entry checked the derivative series, single-hit timing and register bound by hand.
source: §2 clock and register https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-C1-Counterexample-to-the-Entropy-Conjecture-September-25-2026/build/source/construction.tex#L20-L185 | §3 phase and escape https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-C1-Counterexample-to-the-Entropy-Conjecture-September-25-2026/build/source/orbits.tex#L90-L301 | §4 entropy https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-C1-Counterexample-to-the-Entropy-Conjecture-September-25-2026/build/source/entropy.tex#L189-L221 | §5 homology https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-C1-Counterexample-to-the-Entropy-Conjecture-September-25-2026/build/source/homology.tex#L7-L54
found: 2026-12-22
---

## Statement

**PROVED.** For some finite \(q\ge1\) there is a noninvertible \(C^1\) map of \((\mathbb R/100\mathbb Z)\times(\mathbb C\cup\{\infty\})^{q+1}\) with \(h_{\rm top}=0\) and eigenvalue \(2\) on real \(H_2\). The following choices give the map. Take smooth cutoffs in \([0,1]\). Use period 100 in clock \(t\) unless specified. Set \(h=b+(1-b)e(z)\), where \(b=1\) outside \((48,52)\), zero only at 50, \(t+b(t)\le50\) on \([0,50]\) (blend \((t-50)^2/4\) near 50 with one outside distance one, completing the blend by distance two). Take \(e=0\) on \(|z|\le1/2\), one on \(|z|\ge3/4\). Let \(T_m\) be the lifted clock after \(m\) iterates of \(G(t,z)=(t+h,z^2)\). Choose \(L>\max(2,\sup\|DG\|)\) in a periodic product metric.

Take \(\alpha\) supported in \((8,12)\), one on \([9,11]\), and \(\chi(z)\) supported away from the poles, one for \(1/2\le|z|\le1\). Use finitely many **nonperiodic** bumps \(\beta_l\) on intervals shorter than one in \((74,80)\), with unit plateaus covering \([76,77]\). Let \(\bar\beta_l\) be their periodizations. On a single period form and then periodize
\[
 U_l=\tfrac{\alpha(t)\chi(z)}{10}\sum_{m\ge1}L^{1-m}\beta_l(T_m)(z/|z|)^{2^{m+1}},
\]
zero at the poles. Use smooth radial \(S(v)\) preserving angle when nonzero, identity on the unit disk, magnitude at most three, nondecreasing in radius through \(3L\), zero near infinity. With \(0\le a(t)\le L\) smooth, zero on \([2,5]\), equal to \(L\) on \([7,90]\), update simultaneously
\[
 t'=t+h,\quad z'=z^2+20\sum_l\bar\beta_l(t)S(v_l),\quad v'_l=a(t)S(v_l)+U_l.
\]
Infinity stays at infinity in the main sphere.

## Why it works

**CHECKED.** Product differentiation costs \(O(L^{1-m}(1+\|DG\|_\infty^m+2^{m+1}))\), summable. On a full passage the two clocks coincide up to readouts and then both have speed one there. Each register is read at most once. At a hit \(j\), an injection at \(i\) has \(j-i-1\) gains. Before the hit its prospective sum at \(u\le j\) is bounded by \(5L^{u-j}/10\), using reset and at most five preparations. Induction therefore validates the linear formula without assuming aligned phases. The powers align with \(z_j^2\) by chronological induction. The two plateaus add at least two to the radius if all preparation radii are at most one. A value at most \(1/2\) would trap the clock.

**PROVED.** A bounded lift tends to the stopped clock with \(z=0\). Otherwise the radius escapes and the registers reset. The limiting sets have order-preserving radial dynamics with fixed angles or periodic motion. Compactness turns pointwise attraction into uniformly sparse bad blocks, giving zero entropy. Fading the bounded forcing to zero gives the degree-two homological quotient via projection.

## Limits

**ARGUED.** Reset destroys injectivity, so the diffeomorphism version of Shub's entropy question remains outside the argument. No fixed truncation handles all delays. Higher derivatives require new bounds.

## Tried on

- ARGUED · Yang–Mills (2026-12-22) — No direct use seen. A dissipative reset cannot be inserted in the Wilson transfer operator while retaining its spectrum.
- ARGUED · Shub’s entropy question for diffeomorphisms — the immediate test for a reversible extension is whether recording discarded registers already produces positive entropy. Untested.
