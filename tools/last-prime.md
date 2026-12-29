---
name: Martingale bounds by the largest prime in a support
does: A centred squarefree expansion with a logarithmic weight gives sub-Gaussian tails despite failure of absolute summability.
use_when: Each component is killed by averaging any one of its independent coordinates and the support cost factors.
kind: concentration
field: Probabilistic number theory
status: proved
checked: CHECKED by Codex including a correction at 3 and 5 and a sharper logarithmic exponent
source: https://doi.org/10.5281/zenodo.25655899 English PDF §§2–4 pp. 2–4, Lemmas 3 and 5 and Theorem 1
found: 2026-12-26
---

## Statement

PROVED method. Let independent coordinates be indexed by odd primes. Let a real L²-convergent series Z=Σ Z_q range over odd squarefree q>1. Each Z_q depends only on the prime divisors of q and has mean zero in each of them with the others fixed. Suppose
\[
 \|Z_q\|_\infty\le C(1+\log q)\prod_{p\mid q}2\alpha(p),\qquad
 \alpha(p)=p/((p-1)(p-2)).
\]
Set D_p=Σ_{P^+(q)=p} Z_q where P⁺ means largest prime. Then σ²=Σ ‖D_p‖_∞² is finite and E exp(λZ)≤exp(λ²σ²/2) for all real λ. The paper gives O((log p)^5/p) for each increment. CHECKED improvement here to O((log p)^3/p).

## Why it works

Conditional expectation after revealing primes through p retains exactly the terms supported there, by coordinate centring and L² continuity. In the source each factor I−P_p removes the conditional unit average, and extending by zero at nonunits preserves centring under either law. The operator norm cost 2 per prime matters.

CHECKED. Writing a_r=2α(r), sum the logarithm additively over subsets to obtain
\[
 \|D_p\|_\infty\le C a_p\prod_{3\le r<p}(1+a_r)
  \left(1+\log p+\sum_{3\le r<p}\frac{a_r\log r}{1+a_r}\right)
\]
with r prime. Indeed each log r occurs exactly on subsets containing r. By the two Mertens prime sums (CITED) the product is O((log p)²) and the bracket O(log p). Conditional Hoeffding followed by Fatou along an almost surely convergent subsequence gives the claim.

## Limits

CHECKED correction. The paper's α(p)≤2/p fails at p=3 and 5, where α equals 3/2 and 5/12. Use α(p)≤(9/2)/p throughout since p²/((p−1)(p−2)) decreases for p≥3. No change in the asymptotic result. The underlying L² wheel expansion is CITED from earlier work. Numerical locations of zeros play no role.

## Tried on

- Yang–Mills (2026-12-26), ARGUED. A last-revealed-coordinate split would require centring in every active link under a product reference measure. Test whether the sum of squared last-link costs for the winding remainder stays bounded as the lattice is refined. The interacting Wilson law does not supply those independent coordinates. No direct route seen.
- Hardy–Littlewood tuple conjecture, ARGUED. Applicable to fluctuations of model singular series if a centred higher-tuple expansion has the stated summability. This supplies no count of prime tuples.
