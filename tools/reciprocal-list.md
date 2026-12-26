---
name: Sparse decoding after approximate pole cancellation
does: Counts coprime polynomial factors from a list of approximate analytic multipliers and a truncated energy budget.
use_when: The poles vary but a short list keeps a weighted coefficient norm small.
kind: counting
field: Random integer polynomials
status: proved
checked: Codex checked reciprocal injectivity, spacing and exponent with the degree cap explicit
source: https://hexagonmath.org/2612.08096v1 §3, integral series lemma, and §6, choice of products
found: 2026-12-26
---

## Statement

**PROVED** in the paper's parameter range. **CHECKED** explicit form. Fix $d\ge1$, $0<r\le1$, $R>0$ and a power series $B$ with $m=r^d|B(0)|>0$. Count monic $A\in\mathbb Z[z]$ of degree $d$ with $A(0)\ne0$, coprime to $A^*=z^d A(1/z)$, for which
$$
\sum_{j=0}^d r^{2j}\left|\operatorname{coeff}_{z^j}\!\left(B A/A^*\right)\right|^2\le R^2 .
$$
There are at most $\sum_{h=0}^{\min(d+1,\lfloor4R^2/m^2\rfloor)}\binom{d+1}{h}(1+2R/m)^h$. Sum over the available multipliers.

## Why it works

**CHECKED.** The coefficients of $A/A^*$ are integers since $A^*(0)=1$. Equal prefixes through $d$ make $A_1A_2^*-A_2A_1^*$ vanish through the middle. Anti-reciprocity kills the rest, and reduced fractions identify the monic numerator. After a prefix is known, varying the next integer spaces weighted outputs by at least $m$. Only positions with magnitude at least $m/2$ need recording. For $d\le n$, $r=n^{-1/(16n)}$, $R=2n^{1/16}$, $|B(0)|\ge(2Cn^{1/4})^{-1}$, there are $O_C(n^{3/4})$ recorded positions, hence log count $O_C(n^{3/4}\log n)$.

## Limits

**ARGUED.** Without reciprocal coprimality a whole self-reciprocal factor can disappear. The exponent uses $d\le n$. Constructing the multiplier list from the exposed coefficients and controlling shallow poles are separate, unchecked inputs.

## Tried on

- **Yang–Mills (2026-12-26), no use seen.** Wilson expansion coefficients have no fixed lattice spacing after integration and normalization. Taking $m$ exponentially small destroys the bound.
- **Littlewood polynomial irreducibility (2026-12-26), open as a route to sharper errors.** First compare the log size of the pole list with the entropy of the unexposed coefficients.
