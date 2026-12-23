---
name: Covering residue classes by random unit multiples
does: Bounds the mean coverage of a modular sumset by conditional atom sizes at individual prime powers.
use_when: A summand has dependent Chinese remainder coordinates but fresh coefficients can spread each projection.
kind: counting
field: Additive number theory
status: proved
checked: CHECKED the primitive-character partition and conditioning order by hand.
source: https://hexagonmath.org/2612.05754v1 §3, averaging lemma and §4, weight allocation
found: 2026-12-22
---

## Statement

PROVED. Let $M>1$ and order its distinct prime-power factors. Take $s\ge1$ nonempty sets $E_i\subseteq\mathbb Z/M$, independent uniform $X_i\in E_i$ and independent random units $C_i$ also independent of all $X_i$. For $D=p^j\mid M$, $j\ge1$, let $\alpha_i(D)$ bound the largest atom of $X_i\bmod D$ conditional on any possible earlier full coordinates of $X_i$, and $\rho_i(D)$ bound the largest unconditional atom of $C_i\bmod D$. Set
$$H_D=D\alpha_1(D)\prod_{i=2}^s\min(1,D\alpha_i(D)\rho_i(D)).$$
Then
$$M^{-1}\mathbb E_C|\textstyle\sum_i C_i E_i|\ge1-\tfrac12\sum_{p^k\parallel M}\left(\sum_{j=1}^k H_{p^j}\right)^{1/2}.$$

## Why it works

CHECKED. Condition on preceding coordinates of every summand. For the conditional characteristic function $\phi_i$ modulo $D$, orthogonality gives $\sum_a|\phi_i(a)|^2\le D\alpha_i(D)$. At primitive $a$, multiplication by $a$ permutes residues, giving $\mathbb E|\phi_i(aC_i)|^2\le\min(1,D\alpha_i\rho_i)$. Save one factor to sum over $a$ using that $C_1$ is a unit. Independence gives the displayed product. Primitive characters for $p,p^2,\ldots,p^k$ partition the nonconstant characters modulo $p^k$. Parseval and Cauchy give the stated total variation cost.

Replace coordinates of $\sum C_i X_i$ by independent uniforms **last to first**, testing membership in $\sum C_i E_i$. Earlier coordinates are determined under the conditioning, later ones have been replaced and the coefficient law is unchanged before averaging. The event goes from certain to the mean coverage fraction.

## Limits

ARGUED. An unconditional atom bound for $X_i$ does not suffice. The estimate can be vacuous. I did not check the full mixed-radix and last-prime-power arguments.

## Tried on

- Yang–Mills (2026-12-22). CHECKED an [exact sum of conditional affinity losses](../work/2026-12-22/b05/trace-test.md) on loop prefixes. ARGUED, open. Try a conditional Peter–Weyl bound on each remaining cut. Reject if the sum of errors grows with the number of boundary links or if averaging uses independent coefficients absent under the Wilson measure.
- Short divisor sums (2026-12-22). PROVED use in §§2–5. Two disjoint families covering more than half each give all residues by addition.
