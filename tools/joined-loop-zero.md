---
name: A zero from two joined Wilson loops
does: Produces a zero with positive real parts in three gauge-invariant sources by passing to independent Haar paths with a shared side.
use_when: A proposed Lee–Yang region allows separate fields on two loops and their joined boundary.
kind: counterexample
field: Lattice gauge theory and complex analysis
status: claimed
checked: CHECKED by Codex by hand, with finite algebra in work/Joined.lean. Derived here.
source: https://hexagonmath.org/2612.07648v1 §§7–8, pp. 11–14 motivate the cone test. This Wilson obstruction is a separate derivation.
found: 2026-12-28
---

## Statement

**CHECKED by hand, derived here.** Consider periodic four-dimensional SU(2) Wilson measure with Haar probability per positive link and weight \(e^{\beta(x(U_p)-1)}\) per geometric plaquette, \(\beta\ge0,\ x(g)=\operatorname{Re}\operatorname{tr}(g)/2\). Take two adjacent rectangles of width \(m\) and common height \(n\ge1\), with \(2m\) and \(n\) strictly smaller than the corresponding periods. All periods are at least three. Write \(a,b,c\) for the normalized traces of their two boundaries and the outer rectangle respectively.

There are a fixed \(h\) with \(\Re h>0\), a fixed open disk with closure inside the right half-plane, and a finite \(M\) such that whenever \(m/(1+\beta)\ge M\), the function
\[
 z\longmapsto E_\beta\exp(za+hb+hc)
\]
has a zero in that disk. The constants are existential. This applies to simple contractible rectangles, including those with sides proportional to \(D\) if \(D/(1+\beta)\to\infty\). Any finite set of further bounded observables can be given sufficiently small strictly positive real fields on that box without removing all the zeros in the disk.

## Why it works

**CHECKED.** Use three paths from the top of the shared side to its bottom. Let \(L,R\) go around the left and right rectangles and \(M_0\) be the shared side. Then \(A=LM_0^{-1},\ B=M_0R^{-1},\ AB=LR^{-1}\) represent the three loops, since reversing orientation preserves \(x\).

Condition on every link except the \(2m\) horizontal links of the top row in these two paths. No plaquette contains two chosen links. Each remaining variable \(s\) has conditional density proportional to the exponential of a linear form on the unit three-sphere of norm at most \(6\beta\), since each of its six plaquettes contributes a unit linear form times \(\beta\). Hence \(A,B\) are conditionally independent, each a translated product of \(m\) such variables, possibly inverted. By [the directional score estimate](score-mixing.md) with tilt bound \(B_*=1+6\beta,\ r=\lceil B_*\rceil\), each law tends to Haar in total variation uniformly in the exterior as \(m/(1+\beta)\to\infty\). Thus the transform converges locally uniformly in \(z,h\) to that of independent Haar \(A,B\). Indeed the integrand has modulus at most \(e^{|z|+2|h|}\), and product total variation costs at most the sum of the two errors.

For the limit put \(F(z)=\int e^{zx(A)}\,dA\). Conditional on \(A\), the linear forms \(x(B),x(AB)\) have mean zero, second moments \(1/4\) and cross moment \(x(A)/4\). Changing \(B\) to \(-B\) kills all odd orders. Thus the limiting transform is
\[
 F(z)(1+h^2/4)+h^2 F'(z)/4+O(h^4).
\]
It has a simple root at \(h=0,\ z=z_0\) for some purely imaginary \(z_0\). Indeed \(y(s)=F(is)\) satisfies \(y''+3y'/s+y=0\) by taking the Euclidean Laplacian of the radial sphere transform. For \(s\ge2\), \(v=s^{3/2}y\) obeys \(v''=-(1-3/(4s^2))v\). If positive throughout, it must eventually have negative derivative since while nondecreasing its second derivative is bounded above by a negative constant. Concavity then forces a zero. The negative case follows by changing sign. ODE uniqueness and \(y(0)=1\) give simplicity.

The implicit function theorem moves this root to \(z_0-h^2/4+O(h^4)\). Take \(h=(1+2i)t\) with fixed sufficiently small real \(t>0\). Its square has real part \(-3t^2\), putting the root strictly on the right. Take a small disk there whose boundary has strictly positive minimum modulus of the limiting transform. Uniform convergence and Rouché's theorem give the finite-box assertion. The same boundary margin permits the further perturbations.

## Limits

**CHECKED.** Zero-freeness for a restricted choice of loops, all-real fields, bare plaquette couplings, or smoothed observables is untouched. No claim about a zero of the partition function in \(\beta\) follows. [Lean source](../work/Joined.lean) and [log](../work/lean-joined-1.log) check path cancellation, the signed-axis contraction for the second moment and the complex square. The signed axes and sphere have the same second moments. The probability and analytic arguments are by hand.

## Tried on

- **Yang–Mills (2026-12-28), CHECKED failure of a proposed transfer.** [Sparse field detection](sparse-phase-probes.md) needs a holomorphic domain even for overlapping patterns. These three traced loops defeat the full independent right-half-plane assumption, including at weak coupling on large enough boxes. Test any smaller proposed source class for closure under joining paths before using it. A fixed finite family of microscopic shapes may evade the test.
