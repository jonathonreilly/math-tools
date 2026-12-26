---
name: Keeping the original scale through cancellation of subsums
does: Turn a bound for near-ties into uniform integrability of a logarithmic cancellation loss.
use_when: Terms may differ exponentially in size and estimates after quotienting use smaller dimensions or heights.
kind: multiscale
field: Arithmetic geometry
status: proved
checked: CHECKED the gap recursion and truncation bound independently. The arithmetic small-value estimates are inputs here.
source: https://hexagonmath.org/2612.07056v2 §6.4 Proposition 6.3 and following integral pp. 24–25, §8.4 on the global use
found: 2026-12-26
---

## Statement

PROVED in the arithmetic setting. CHECKED sufficient abstract version. For a fixed finite family of nonzero complex random terms $f_i$ indexed by a sequence of problems, let $H\ge1$ be the deterministic original scale and $L_J=\log(\max_{i\in J}|f_i|/|\sum_{i\in J}f_i|)$ for each nonempty subfamily. Treat a zero sum as infinite loss. Suppose each subfamily has real scores $w_i$ with $|\log|f_i|-w_i|\le C(1+E)$ for $E\ge0$. For each $J$ choose $0<\omega<1$. Require, for every fixed $B,M>0$ and all sufficiently large indices and $t$ with $H\le t^B$,
$$P(E>t^{\omega/2})+P(L_J>t,\ \max_J w-\min_J w\le t^\omega)\le C_{B,M,J}t^{-M}.$$
Then $P(L_J>t)=O_{B,M,J}(t^{-M})$ in the same regime and, uniformly for large indices and $U$,
$$H^{-1}E_{\rm prob}[(L_J-U)_+]\ll 1/U.$$
The same conclusion holds for nonnegative variables bounded above by a fixed multiple of $1+(L_J)_+$.

## Why it works

CHECKED. If the scores spread by more than $t^\omega$, cut the sorted list at a gap of at least $t^\omega/(|J|-1)$. On the small-error event, all lower terms together have magnitude at most $|J|\exp(2C(1+t^{\omega/2})-t^\omega/(|J|-1))$ times the top maximum. Unless the upper block has loss above $t^{\omega/2}$ this costs at most half its sum. Thus the total loss is at most $t^{\omega/2}+\log 2$. Take a union over possible upper blocks and induct, replacing $B,M$ by $2B/\omega,2M/\omega$. The singleton loss is zero. Integrate the tail first to $\max(U,\sqrt H)$ trivially, then with $B=M=2$. The first piece divided by $H$ is at most $1/(4U)$, by maximizing $(x-U)_+/x^2$.

PROVED application. Small spread passes to a quotient determined by weight differences. At complex places each conditional direction is used separately. At finite places the paper needs a new separation theorem in a fixed local field.

## Limits

CHECKED. Replacing $H$ in the final denominator by a larger auxiliary scale can hide a divergent cost. If terms can vanish, first remove zero terms with a uniform estimate over possible supports. A growing family can destroy both the gap and the union bound. This lemma leaves the near-tie event as an explicit obligation.

## Tried on

- Yang–Mills mass gap (2026-12-26) · ARGUED, open. Try on a fixed collection of signed character contributions after conditioning outside a strip. Check near-tied terms first. Proportional opposite terms foil any tail estimate. The [commutator test](commutator-tail.md) gives a cutoff-uniform logarithmic bound for a particular geometric loss at large enough length. No identity identifies it with the Wilson pressure error.
- Effective integral-point bounds (2026-12-26) · ARGUED. Track the thresholds on the finite recursion of quotients. Ineffective separation at even one leaf blocks an effective result.
