---
name: Detecting essential variables by gated squared differences
does: Use a finite spectrum of conditional means to detect membership in a minimal sufficient set.
use_when: Signed averages of contributions can cancel across different restrictions of a Boolean function.
kind: algebraic
field: Boolean analysis
status: proved
checked: CHECKED by Codex by counting exceptional completions and a four-function witness
source: https://arxiv.org/pdf/2612.40833 Theorems 16–17, eq. (3), App. A.10–A.11
found: 2026-12-26
---

## Statement

PROVED. Fix $g:\{\pm1\}^n\to\{\pm1\}$ and $x$. A sufficient set fixes coordinates to $x$ and forces output $g(x)$ for every completion. Let $\nu(S)$ be the uniform mean over such completions (without requiring sufficiency). Equivalently it is $\sum_{U\subseteq S}\widehat g(U)\prod_{j\in U}x_j$ with normalized Walsh coefficients. For $m\ge0$ set
$$P_m(t)=\prod_{r=1}^{2^m}\left(1-\frac{2^{m-1}(1-t)}r\right).$$
Feature $i$ belongs to some inclusion-minimal sufficient set iff
$$\sum_{S\ni i}P_{n-|S|}(g(x)\nu(S))(\nu(S)-\nu(S\setminus\{i\}))^2>0.$$

## Why it works

CHECKED. With $r$ bad completions the argument is $1-2r/2^m$. The gate is exactly the indicator of sufficiency. A positive summand means deletion destroys sufficiency, so any minimal sufficient subset inside $S$ still uses $i$. The converse takes that minimal set.

CHECKED obstruction. At $x=(+,+)$ give the negative sets of three functions as $\varnothing,\{(+,-)\},\{(+,-),(-,-)\}$. Feature one is irrelevant for each. First minus second plus third is negative only at $(-,-)$, making feature one relevant. The same linear score vanishing on all three cannot detect this.

## Limits

ARGUED. Exponential degree and exact arithmetic matter. A sample with no witness does not certify absence. General probability weights change the root grid. I did not check the complexity reduction.

## Tried on

- Yang–Mills (2026-12-26) ARGUED · No direct use. A continuous gauge measure lacks the discrete completion grid.
