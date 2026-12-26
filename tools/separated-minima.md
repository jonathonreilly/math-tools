---
name: Paying for nested cuts with two separated minima
does: Bound the total cost of alternating left and right cuts of a scale interval without monotonicity of the profile.
use_when: A cheap depth on the untouched side keeps the ordinary minimum unchanged.
kind: multiscale
field: Geometric measure theory
status: proved
checked: Codex checked the counterexample. Lean checked the exchanges with errors, inherited anchor and finite telescoping on integer profiles.
source: [Manuscript](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Falconer-distance-conjecture-in-all-dimensions-September-23-2026/paper.pdf) §§9–10, reductions and payment of costs [TeX lines 1–133](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Falconer-distance-conjecture-in-all-dimensions-September-23-2026/build/sections/09_ledger.tex#L1-L133)
found: 2026-12-22
---

## Statement

PROVED (exchange form). Let $A$ be any real profile on integer depths, $h\ge1$ integral and
$$
 V([a,t])=\min_{a\le i,\ i+h\le j\le t}(A_i+A_j).
$$
Use nested intervals of width at least $h$. In a cut from $J=[a,t]$ to $J'$ one may charge any of the following costs.

- $J'=[a,p]$, $A_j\ge A_p$ for $a+h\le j\le p$. Charge $A_p-\min_{[p,t]} A$.
- $J'=[p,v]$, $v\le t$, $A_i\ge A_p$ for $p\le i\le v-h$. Charge $A_p-\min_{[a,p]} A$.
- Any inclusion, at zero cost.

Each cost is at most $V(J')-V(J)$. Hence a branch costs at most $V(J_{\rm last})-V(J_{\rm first})\le2\,\mathrm{osc}_{J_{\rm first}} A$. A lower bound on the indicated child values by $A_p-\epsilon$ instead adds at most $\epsilon$ per such cut.

## Why it works

CHECKED. For a minimizing child pair replace the later index by a minimizer on the removed right side, or the earlier one by a minimizer on the removed left side. Separation increases and the decrease in sum pays the charge. In the source $h=10q_0$. Even an old anchor $p$ from another interval $[b,u]$ works for a left cut if it minimizes on an inner interval containing $p$ and missing at most $2q_0$ at either end, $b\le p-L,\ p+L\le u,\ v\le a+2L$. A positive charge forces a smaller value at $i_0\in[a,p]$ with $i_0<b+2q_0$. Thus $v<u+2q_0$ and $v-h<u-8q_0$, enough to test the first child index.

PROVED use. For $R=2^N$, excess $A_n=m(n/N)-(d/2)n/N$, the other exponents $-2(A_{a'}-A_a)$ telescope separately. This distinction preserves the gain obtained at entry.

CHECKED by the Lean kernel in [Exchange.lean](../work/openai/b12/Exchange.lean), with axiom report. Integer profiles cover rational ones after clearing a common denominator. The minimum witnesses are inputs. The real case and the source application above are hand arguments.

## Limits

CHECKED. With $A=(0,4,1), h=1, J=[0,2], p=1$, a right cut costs three. The single minimum stays zero, while the pair minimum rises from one to four. The bound covers one branch. Summing over children, controlling approximation losses and closing short intervals are additional tasks. I did not check every oscillatory reduction.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, open. Try enclosing a signed two-boundary return between nested collars and measuring its change in log norm on removing either side. First test whether a fixed common profile pays both cuts on the same coupling and whether its oscillation stays bounded at fixed physical separation. A cost repeated on a flat profile fails immediately. No group-specific gain is supplied.
- Pinned Falconer problem — ARGUED, untested. Test whether the two endpoint profiles can still be reduced to a single one with one endpoint fixed.
