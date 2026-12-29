---
name: Unfolding a first unsolved word through a resonant partner
does: Put a higher free-word error in the span of loop and two-arrow responses without assuming the intermediate resolvent exists at the base.
use_when: Use when all proper substring errors vanish and a common transverse shift moves every target root.
kind: algebraic
field: Free series and perturbation theory
status: proved
checked: Codex checked the kernel count, both couplings, the complement comparison and a failed one-sided variant.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Counterexample-to-Kuroshs-Division-Ring-Problem-September-23-2026/paper.pdf §6, inverse between vanishing couplings and transfer of the leading coefficient
found: 2026-12-28
---

## Statement

**PROVED.** Use \(W,P,\pi_h,D_h\) and the loop and pair formula of [response residue](response-residue.md). Specifically \(W\) is evaluated by substituting input matrices, acting on a separate factor from its coefficients, into a noncommutative polynomial or series. Require the triangular block evaluations below and products to be defined coefficientwise, respecting identities. Take \(R=\operatorname{diag}(P,C)\), with \(C\) optional, \(W(P)\) split semisimple and target labels \(h\) absent from \(W(C)\). Suppose loop compressions are scalar, with \(D_h(v)\ne0\) for all targets. Assume the loop vectors and the two-arrow Schur responses through the shifted triangular partners below are scalar on each target and lie, after scalar extension, in one fixed vector space \(\mathcal T\) of tuples over the base field.

Let \(Z\) be a tuple of free series with constant \(R\). Write \(M_h=W(Z)-\lambda_h I,\ f_h=I-\pi_h\), extending the projection by zero on \(C\). If all coefficients below degree \(\ell\ge1\) of
\[
 S_h=\pi_h(M_h-M_h f_h(f_h M_h f_h)^{-1} f_h M_h)\pi_h
\]
vanish for all targets, then for each word \(w\) of length \(\ell\), \([w]S_h=c_h\pi_h\) with \((c_h)_h\in\mathcal T\). The inverse is taken on the complementary space. Over an infinite field the conclusion extends to commuting homogeneous coefficients by testing lines.

## Why it works

Degree one is a loop. For greater degree, label a path of \(\ell+1\) vertices by \(w\). Replace each letter by the sum of its path matrix units. The first-to-last entry extracts just \(w\) and all subintervals extract substrings. Retain \(P\) at both endpoints. The internal \(\ell-1\) copies of \(R\) with substring arrows form a single triangular partner \(Q_0\). For the shifted partner replace every internal \(P\) by \(P+\xi v\), keeping the arrows. The endpoint coefficient for the shifted problem is a direct loop plus the two-arrow response through this partner.

**CHECKED.** Fix a target, \(M_0=W(Q_0)-\lambda_h I\), and let \(e\) be the sum of fixed internal target projections. The complement \(f=1-e\) is invertible for compression of \(M_0\) by triangularity. The Schur complement on \(e\) vanishes by proper substrings. Thus the kernel projects bijectively onto \(e\) and has the full algebraic multiplicity. Write \(\Pi\) for its spectral projection. Repeating the kernel count after adjoining just the left or just the right endpoint gives \(L(0)\Pi=\Pi B(0)=0\) for the two output couplings compressed at the endpoints. A nonzero coupling would lower nullity.

The derivative of \(M(\xi)\) compressed on that kernel is triangular with diagonal \(D_h(v)I\). Relative to kernel and image, only the kernel block of the inverse can have a pole, of order one. Both couplings there are \(O(\xi)\). Hence the limit of \(L M^{-1}B\) is \(L(0)JB(0)\) for \(J\) the inverse on the image, zero on the kernel. One may also solve \(M_0 x=B(0)u\) with \(ex=0\), since changing the solution by a kernel vector leaves \(L(0)x\) fixed. This gives the original fixed-complement elimination and exactly the requested word. Fixed linear identities survive the limit.

## Limits

With \(M(\xi)=\xi,L(\xi)=\xi,B=1\) the limit is 1 while \(J=0\). Killing only one side fails. Even both sides can fail at a double pole. I checked the finite-dimensional transfer, assuming the paper's coefficientwise convergence and specialization rules for the series.

## Tried on

- **Yang–Mills (2026-12-28), failed as a bound on a near-resonance.** Orthogonality can remove the vacuum pole, yet the reduced inverse can still be as large as the reciprocal unknown gap. Test \(M=\operatorname{diag}(\xi,\epsilon)\) with both couplings supported on the second coordinate. The surviving value \(1/\epsilon\) is unbounded.
