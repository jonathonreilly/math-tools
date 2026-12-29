---
name: Positive coefficients on exact sumsets
does: Converts strict positivity on nonnegative toric points into eventual coefficient positivity for a prescribed higher-degree multiplier.
use_when: Support has holes, exponents collide under multiplication or a degree-one multiplier is unavailable.
kind: algebraic
field: Toric real algebraic geometry
status: proved
checked: CHECKED by the reader, the lift at zero coordinates, a two-power criterion and a nonuniform family.
source: https://arxiv.org/pdf/2612.40499 pp. 5–6, 11–15, Prop. 2.1, Lemma 4.1, Thm. 1.4 and Remark 4.3
found: 2026-12-26
---

## Statement

**PROVED** Fix a finite nonempty \(A\subset\mathbb Z^n\). Let \(kA\) consist of sums of exactly \(k\) elements with repetitions, \(0A=\{0\}\). Let real Laurent polynomials \(p,r\) have support contained in \(dA,eA\), respectively, for \(d\ge0,\ e\ge1\) integers. Require every coefficient of \(r\) on \(eA\) strictly positive. Test all \(y_a\ge0,\ \sum_{a\in A}y_a=1\) satisfying
\[
 \prod_{i=1}^k y_{a_i}=\prod_{i=1}^k y_{b_i}
 \quad\text{whenever}\quad \sum_i a_i=\sum_i b_i
\]
for words of the same length \(k\). Evaluate each \(t^b\) in \(p\) as \(\prod_{i=1}^d y_{a_i}\) for any word summing to \(b\), counting its coefficient just once. If the result is strictly positive at every test point, then for all sufficiently large \(m\), every coefficient of \(r^mp\) on \((me+d)A\) is strictly positive. No divisibility of \(d\) by \(e\) is required.

## Why it works

**PROVED** Grade with a new variable \(u\), using the monomials \(u^kt^b,\ b\in kA\). Positive coefficients everywhere are the interior of the coefficient cone. Products preserve it because exact sumsets add. Apply [shifted-order-unit](shifted-order-unit.md). A normalized character on the degrees divisible by \(e\) assigns a nonnegative scalar \(c_a\) to \((ut^a)^e\), after removing its degree marker. Set \(y_a=c_a^{1/e}\). Taking the \(e\)-th power of a word shows that its assigned scalar in any allowed degree is exactly the product of the \(y_a\)'s. The same argument proves all equal-word relations in the other degrees. This gives the required extension.

**CHECKED** Roots are unique even on zero coordinates. Normalization at \(r\) excludes the all-zero vector, so rescaling to sum one preserves the sign. Conversely, a strictly positive coefficient list evaluates positively since at least one repeated-letter word survives.

**CHECKED** Two consequences follow. For fixed \(A,d,e\) a compact family of admissible pairs \((p,r)\) has a common exponent. Each successful exponent gives an open coefficient test, success persists under further multiplication, and a finite subcover suffices. For a possibly signed \(r\) the universal conclusion for all admissible \(d,p\) holds exactly when **two consecutive powers** \(r^L,r^{L+1}\), \(L\ge1\), have full strict positivity on their respective sumsets. Necessity uses \(p=1\). For sufficiency apply the theorem to \(r^L\), then multiply by \((r^{L+1})^j,\ 0\le j<L\), to cover every residue class of large exponents.

## Limits

**CHECKED** For \(A\) the two coordinate vectors, \(r=x+y,\ p_\epsilon=(x-y)^2+\epsilon(x+y)^2,\ \epsilon>0\), the middle coefficient of \(r^{N-2}p_\epsilon\) for even \(N\ge2\), divided by \(\binom N{N/2}\), is \(\epsilon-1/(N-1)\) by writing \((x-y)^2=(x+y)^2-4xy\). Thus positivity at every cutoff does not imply a common exponent. Checking only positive coordinates misses boundary zeros, for example \(p=x\).

## Tried on

- **ARGUED** Yang–Mills (2026-12-26) — Try a finite block comparison on a fixed set of invariant monomials. Include all boundary points and check for an equal-weight pair of sectors. At equal weights the purity is \(1/2\), so an unrestricted two-sector purity test for a threshold near one already fails. The constrained version is open. The compact-family conclusion needs control of the cutoff limit. See also the [explicit bound](multiplier-transfer.md).
- **ARGUED** General toric denominator problem (2026-12-26) — Remark 4.3 asks for an explicit characterization. The two-power test above gives finite witnesses when successful. Without a bound on \(L\) or a test on the original coefficients it leaves the explicit problem open.
