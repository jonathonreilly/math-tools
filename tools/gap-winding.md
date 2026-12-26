---
name: Trading gap constraints for a Lipschitz circle path
does: Turn narrow spacing of a stationary point set into slow phase variation and recover point sets by drift.
use_when: An independence range must be optimized while allowed spacings collapse toward a single period.
kind: construction
field: Point processes
status: proved
checked: CHECKED by Codex on the slope bounds, range costs and limiting rotation argument.
source: https://hexagonmath.org/pdf/2612.08166v1 pp. 17–19, §§6.2–6.4 and §7.1, (19)–(23)
found: 2026-12-26
---

## Statement

PROVED. Let \(0<a<b\), \(\delta=1/a-1/b,\ \omega=(1/a+1/b)/2\). Let \(R_*(a,b)\) be the infimum dependence range of stationary simple point sets on the line, unbounded both ways, whose consecutive gaps lie in \((a,b)\) almost surely. Range \(R\) means independence of restrictions to any two Borel sets at distance greater than \(R\). Let \(H_*\) be the analogous infimum for stationary unit-circle processes invariant under all common rotations, almost surely \(\pi\)-Lipschitz in shorter-arc radians. Then
\[
 \delta R_*(a,b)\le H_*,\qquad
 \lim_{b/a\to1}\delta R_*(a,b)=H_* .
\]
The same holds requiring reflection symmetry for points and conjugate time reversal for paths. Also for a point law of range \(R\) and intensity \(\lambda\),
\[
 \min(\lambda-1/b,1/a-\lambda)(R+2b)\ge 1/2 .
\]

## Why it works

For an admissible path \(Z\) of range \(H\) and \(0<\eta<1\), take the times when \(e^{2\pi i\omega t}Z((1-\eta)\delta t)=1\). In turns every secant slope of the lift lies between \(\omega\pm(1-\eta)\delta/2\), strictly inside \((1/b,1/a)\). Thus successive crossings have the required gaps. Rotation absorbs shifts and a window of crossings uses only the rescaled window of path values, so the range is at most \(H/((1-\eta)\delta)\).

Conversely run \(U\) once around the circle at constant speed on each gap. Stationarity makes its marginals uniform by averaging over full gaps with at most two gaps of boundary error. Its mean lift speed is \(\lambda\) since counts and increments differ by at most one. Both \(e^{-2\pi it/b}U(t)\) and \(e^{2\pi it/a}\overline{U(t)}\) have nondecreasing lifts. Beyond \(R+2b\) their endpoint phases are independent uniforms, so each expected increment is at least the mean forward difference modulo one, \(1/2\). This proves the intensity bound.

CHECKED. Rescale \(Z(s)=e^{-2\pi i\omega s/\delta}U(s/\delta)\). Its angular speed is at most \(\pi\), range at most \(\delta(R+2b)\). A shift by \(h\) has the law of a common rotation through \(-2\pi\omega h/\delta\). Near the narrow-gap limit every fixed rotation is realized by shifts tending to zero. Compactness on bounded intervals therefore gives common rotation invariance of any subsequential limit, then stationarity by taking convergent subsequences of the rotations for fixed shifts. Independence passes on separated finite sets and hence to evaluation fields. Use near minimizers and \(b\delta\to0\) for the reverse limit.

## Limits

Uniform marginals alone do not justify the forward stationary construction. A single global random phase can destroy finite dependence. The finite-\(\delta\) reverse construction has only the joint shift and rotation law. This check does not determine the extremal constant or audit the later intensity optimization.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No direct use. The slow phase already occurs for a circle group. There is no analogue here of the needed nonabelian suppression.
- Optimal dependence of one-dimensional nets (2026-12-26). PROVED reduction in the paper. A candidate path near the best range must first pass the independent-endpoint forward-increment bound in both directions.
