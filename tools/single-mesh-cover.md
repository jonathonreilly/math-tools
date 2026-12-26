---
name: Dense visits charged to a single fine mesh
does: Converts uniform conditional passage and mass tails into matching Hausdorff gauge bounds without convergence of the charging measures.
use_when: Successful disks vary in radius but must all draw on one bounded total mass.
kind: multiscale
field: Schramm–Loewner evolution and geometric measure theory
status: proved
checked: Codex checked the exponents, stopping-time inclusion, single-mesh charge and open-ball limit by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-explicit-exact-Hausdorff-gauge-for-SLE-September-26-2026/An-explicit-exact-Hausdorff-gauge-for-SLE-September-26-2026.pdf §4 integrated mesh tail, §5 retained mass, §6 dense visit, §7 charged cover
found: 2026-12-22
---

## Statement

**PROVED.** For fixed $0<\kappa<8$ let $\gamma$ be ordinary chordal SLE from zero to infinity in the upper half-plane in half-plane capacity $2t$. Put $d=1+\kappa/8$, $p=2-d$ and $h(r)=r^d(\log\log(1/r))^{p/2}$ for sufficiently small $r$, completed continuously and nondecreasingly with $h(0)=0$. Almost surely every segment $\gamma([s,t])$, $0<s<t<\infty$, has finite positive Hausdorff measure with this diameter gauge. The entire trace in each fixed bounded disk has finite expected measure.

**CHECKED** reusable upper-bound criterion. On a compact planar region suppose a random set meets a grid with at most $C r_n^{-2}$ cells of side $r_n=e^{-Tn}$, $T>0$. For each cell consider concentric candidate disks of radii $C_0 r_j$ for $n/3\le j\le2n/3$, $C_0>0$. Assume one random measure $\mu_n$ of uniformly bounded expected total mass on the enlarged region qualifies disks by $\mu_n(D)\ge b r_j^d(\log n)^{p/2}$, fixed $b>0$. Suppose the probability a cell is visited with no qualified disk is at most $C r_n^p e^{-c\sqrt n}$. For measurable sets and tests with measurable Hausdorff measure these assumptions suffice for a finite expected upper bound.

## Why it works

**CHECKED.** Choose disjoint qualifying disks largest first. Their triples cover all cells with a candidate for large $n$. Their gauge cost is at most a constant times the single measure's mass. The expected cost of the remaining cells is $O((\log n)^{p/2}e^{-c\sqrt n})$ since $p+d=2$. Diameters vanish, so take the lower limit and apply Fatou.

**PROVED** inputs. In a disk of scale $r$ the paper guides the trace along a serpentine ribbon. Order $m^2$ steps each contribute on disjoint strips at scale $r/m$, with conditional probability bounded below at every step. This gives normalized sausage area at least $cr^d m^p$ with probability at least $ce^{-Cm^2}$ under the finite Green tilt. Fix $m=\lfloor c_0\sqrt{\log n}\rfloor$ small enough to get chance at least $n^{-1/2}$ per test. A uniform deterministic mesh cutoff lets every test charge the same measure $v^{-p}1_{\{\operatorname{dist}(\cdot,\gamma)<v\}}dA$ at one sufficiently fine $v=v_n$. Terminal failure implies failure of every stopped test. Only the latter event enters the finite change of law. Order $n$ successive tests give the exponential miss factor. Exhaust compact interior sets and use $d>1$ for the real boundary.

For positivity a different measure uses stopped Green weights. At side $2^{-k}$ the entrance probability is $O(2^{-kp})$ and conditional scaled mass has tail $Ce^{-cu^{2/p}}$. Delete cells above $D2^{-kd}(\log k)^{p/2}$. For large fixed $D$, expected losses sum uniformly over finer meshes. First and second moments give positive retained mass with positive probability. Take a weak subsequential limit and test open balls meeting boundedly many cells. Restarts extend positivity to every positive-time interval.

## Limits

The common mesh matters. Selecting a different measure for each disk defeats the disjoint charge. I did not check the complete compactness and slit-support argument that makes passage probabilities uniform in the past. This does not identify the resulting measure with natural parametrization.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22) · no direct use.** A proposed multiscale deletion of bad plaquette blocks would need one positive measure of uniformly bounded total mass on all chosen scales. The raw Wilson action scales with fine volume and fails this test.
- **ARGUED · Exact gauges of scaling limits (2026-12-22) · untested for three-dimensional loop-erased random walk.** Try the single-mesh upper criterion with the ambient cell count changed to dimension three. A uniform passage estimate after a rough stopped history is the first obstacle.
