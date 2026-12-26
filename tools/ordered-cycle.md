---
name: Ordered product fibers and the cost of a uniform redraw
does: Identify the remaining rotation after fixing four ordered products and bound how much reweighted mass a uniform redraw can retain.
use_when: An abelian cycle argument is being transferred to compact group variables with a concentrated Gibbs weight.
kind: counterexample
field: Compact groups and lattice gauge theory
status: conditional
checked: CHECKED by Codex by hand. Lean checks the square compatibility equivalence and the scalar overlap bound. Haar disintegration and Wilson estimates are not formalized.
source: Tree comparison, abelian cycle only. Ordered extension derived in coverage.md https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/the-additive-indecomposability-of-the-primes-September-24-2026/build/sections/06-tree.tex#L127-L176
found: 2026-12-26
---

## Statement

ARGUED transfer of the cycle idea in [overlap components](overlap-cycle.md). The source proves its finite abelian comparison. The following ordered calculation is separate.

CHECKED. In any group fix the four products \(ab,cd,ac,bd\). Write \(h=bc^{-1}=(bd)(cd)^{-1}\). Every quadruple with those products, once each, is
\[
 (a',b',c',d')=(az,z^{-1}b,z^{-1}c,c^{-1}zc\,d),
 \qquad z\in Z_G(h)=\{z:zh=hz\}.
\]
For \(G=SU(2)\), let the reference law \(\lambda\) be product Haar on these four variables and any independent environment. The proposal \(K\) chooses uniform \(z\) in that centralizer and fixes the environment. For any probability density \(p\) relative to \(\lambda\), put \(P=L a^{\pm1}R\) with \(L,R\in SU(2)\) fixed by the move, \(d(P)=\|P-I\|_{\rm op}\), and \(u(P)=1-\frac12\Re\operatorname{tr}P\). Then the common mass of the two orientations of the reweighted proposal satisfies
\[
 \alpha=\int\lambda(dx)K(x,dy)\min\{p(x),p(y)\}
 \le 2 E_p d(P),\qquad \alpha^2\le 8 E_p u(P).
\]
Equivalently this is an upper bound on the mean acceptance of the usual reversible Metropolis rule for this redraw. It does not bound all couplings of the two marginal laws.

## Why it works

Once \(a'=az\) is chosen, three products force the displayed values. The fourth requires \(z^{-1}hz=h\). In coordinates \((h,a,c,d)\) the reference law is still product Haar. For fixed \(h,z\) the substitution preserves that measure by successive translations, starting with the \(d\) integral. Its inverse uses \(z^{-1}\). Thus the proposal with its reference start is symmetric. On each fiber it is the Haar average of the free transitive centralizer action.

Except on the null event \(h=\pm I\), diagonalizing \(h\) gives a circle. Write \(z\) in this basis with eigenvalues \(e^{\pm it}\) for uniform \(t\). The distance between \(P(x)\) and \(P(y)\) is \(2|\sin(t/2)|\), including the inverse-link case by unitary invariance. When \(d(P(y))\le d(P(x))=r\), this is at most \(2r\). The conditional probability is at most \(2\arcsin(r)/\pi\le r\) for \(r\le1\), and at most \(1\le r\) otherwise. Bound the integrand on this part by \(p(x)\). Reverse the endpoints for the other part. Finally \(d^2=2u\) and Jensen give the square bound.

## Limits

The centralizer is determined by the fixed products. Uniform averaging over the entire group would violate the fourth equation for generic data. The acceptance bound uses a witness changed by one rotation only. It gives no loss for an invariant witness, and does not preclude small rotations or coordinated changes. The same concentration warning applies to circle-valued variables.

## Tried on

- Yang–Mills (2026-12-26, CHECKED by hand, failed for this move). Choose four fixed links with a plaquette meeting only the first. The [ledger calculation](../coverage/openai.md) gives \(\alpha=O(\sqrt{(1+\log(\beta)/D^4)/\beta})\) in the periodic Wilson law. A proposed positive lower bound independent of refinement fails. Test a block move for a single exposed plaquette before invoking any angular contraction.
- Compact-group constrained sampling (2026-12-26, ARGUED, open). Check whether several incidence cycles admit compatible centralizer moves with nonvanishing common mass. The first test is whether their joint stabilizer is finite.
