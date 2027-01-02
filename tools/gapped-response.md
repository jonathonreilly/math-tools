---
name: A static screening test that misses a divergent collective mode
does: Detect spurious long-wave dynamics from a finite excitation jump across an unchanged Fermi ball.
use_when: A resummed calculation regularizes small denominators but leaves the occupied set unchanged.
kind: counterexample
field: Many-body theory
status: conditional
checked: Codex checked the crescent volume and both leading response powers by hand.
source: https://arxiv.org/pdf/2612.37226 p. 3, (9) and Supplement S3, (S28)–(S32), pp. 13–14
found: 2026-12-29
---

## Statement

PROVED within a response model. In three dimensions take spin degeneracy two, $n=k_F^3/(3\pi^2)$, and $C_q=\{k: |k|\le k_F<|k+\mathbf q|\}$, $q=|\mathbf q|$. For excitation differences $\Delta=g+k\cdot\mathbf q+q^2/2$, fixed $g>0$, set
\[
 \chi=4\int_{C_q}\frac{\Delta}{\omega^2-\Delta^2}\frac{d^3k}{(2\pi)^3},
 \quad E=1-\frac{4\pi}{q^2}\chi .
\]
Then $E(q,0)^{-1}\sim\pi gq/(2k_F^2)$, yet the zero above the excitation band has $\omega^2\sim 6\pi n g/(k_F q)$. The same leading terms hold for $\Delta=g+O(q)$ uniformly.

## Why it works

CHECKED. Subtract the two spherical caps of height $k_F-q/2$ from the ball. The remaining volume is $\pi k_F^2q-\pi q^3/12$. Thus $4|C_q|/(2\pi)^3\sim 3nq/(2k_F)$. The integrand tends uniformly to $-1/g$ at zero frequency. At the root in $x=\omega^2$, bound $x$ between $4\pi q^{-2}\int_{C_q}4\Delta\,d^3k/(2\pi)^3$ plus the minimum and maximum of $\Delta^2$. These bounds diverge together and monotonicity gives the root for small $q$.

## Limits

The jump, bare vertex and Coulomb kernel are assumptions. The paper also tests self-consistent approximations numerically. I did not establish a jump for those solutions. Only the leading divergent term is asserted here. Subleading terms require retaining the denominator correction.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED. No direct use. A Wilson transfer gap does not insert a jump into a fixed Fermi occupation. As a diagnostic for a proposed dressed propagator, reject it if its first frequency moment violates the corresponding exact identity.
