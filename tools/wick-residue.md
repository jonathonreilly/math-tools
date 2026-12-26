---
name: Wick recursion by isolating the logarithmic residue
does: Identify all harmonic correlation limits from a two-point kernel and a weak averaged collision estimate.
use_when: Point fields diverge but a surrounding circuit screens a close pair from distant averages.
kind: rigidity
field: Planar random surfaces
status: proved
checked: Codex checked the limit order and extraction of the averaged singular coefficient
source: https://hexagonmath.org/2612.08035v1 §5.2 All correlations, with §3.4 Blocking and §4 Harmonicity
found: 2026-12-26
---

## Statement

**PROVED** (identification step). Let \(D\) be a bounded regular planar domain with zero-boundary Green function \(G\) of \(-\Delta\), log coefficient \(1/(2\pi)\). Let symmetric continuous off-diagonal correlations \(F_k\) have \(F_0=1,\ F_{\rm odd}=0,\ F_2=vG,\ v>0\). For even \(k\ge4\) assume separate harmonicity off collisions, zero boundary limits and at worst logarithmic singularities in the first variable, locally uniformly in distinct remaining points. Average variables \(3,\ldots,k\) over arbitrary sufficiently small disjoint squares away from \(x_2\), denoting averages by bars. For \(\rho=|x_1-x_2|,\ L=\log(1/\rho)\), suppose for all \(0<\theta<1/4\) and sufficiently small \(\rho\) depending on \(\theta\),
\[
 |\bar F_k-vG(x_1,x_2)\bar F_{k-2}|\le C_{\rm squares}(1+\theta L)
\]
with constant independent of \(\theta\). Then \(F_k\) is the sum over pairings of products of \(vG\).

## Why it works

**CHECKED** Subtract the Wick sum using induction. The difference in \(x_1\) is a sum of Green functions at the other points. Subtract their logarithmic residues and apply removability and boundary uniqueness. Each residue is continuous by extracting it with flux on a fixed small circle and using interior harmonic estimates. Nonmatching Wick pairings stay bounded. Divide the averaged difference by \(L\), first take \(\rho\to0\), then \(\theta\to0\), and only then shrink the averaging squares. Every residue vanishes.

**PROVED** In square ice the outermost constant-height circuit around the pair at radius at least \(\rho^\theta\) resets the interior up to a common height. The outside height squared and the change of the interior covariance each cost \(O(1+\theta L)\). A failed coupling costs a positive power of \(\rho^\theta\) times polylogarithms.

## Limits

**CITED** Circuit estimates, plane independence and harmonicity inputs depend on preprints. I did not recheck them or the stiffness value. The lattice spacing must go to zero before taking the collision limit.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26). Exact harmonicity and Wick closure would suppress interacting connected correlations. No use seen for the gap.
- **ARGUED** Gaussian limits for other rough planar height models. Test separate harmonicity off the diagonal before estimating higher cumulants.
