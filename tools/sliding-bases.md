---
name: Sliding bases for random matching paths
does: Replace cyclic coordinate switches by a schedule with a fresh transverse direction while preserving path laws up to relabeling.
use_when: A time-dependent change of basis can be absorbed into the uniform switch law at its active layer.
kind: comparison
field: Probability on finite vector spaces
status: proved
checked: Derived the shear recurrence and the conditional bipartite energy loss (Codex, by hand)
source: OpenAI 238 [§§3–4, fixed-schedule identity and online averaging](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Random-coordinate-frames-and-partial-permutation-laws-September-26-2026/main.pdf)
found: 2026-12-22
---

## Statement

PROVED. Let $V=\mathbb F_2^d$, $d\ge1$, $T\ge d$. A layer along $v\ne0$ independently exchanges the two points of each pair $x,x+v$ with probability $1/2$. Start from the identity and use independent layers. Let $X_t$ cycle through directions $e_{i(t)}$ with $i(t)=1+((t-1)\bmod d)$. For a fixed list $v_1,\ldots,v_T$ with every consecutive $d$ a basis, the corresponding process has joint law $(L_tX_tL_0^{-1})_{0\le t\le T}$ for deterministic invertible $L_t$, with $L_0e_j=v_j$.

Consequently fix the first basis to the coordinates, then independently of the coins choose each new direction uniformly outside the span $J$ of its $d-1$ predecessors, conditional on that past. The terminal TV distance of any fixed tuple from uniform injections given the schedule stays the same. For the one-step estimate take a time strictly after the first basis. In the chronological process, reveal earlier labels' paths and directions to date. Let $D$ be the free sites and $\Delta$ the squared counting distance of a hidden label's conditional distribution there from uniform. Expected one-step loss conditional on that past is at least
$\min(|D\cap J|,|D\setminus J|)\Delta/2^d$.

## Why it works

CHECKED. Write $v_{s+d}=v_s+\sum_{s<t<s+d}a_{s,t}v_t$ whenever $s+d\le T$. At step $t$, add $a_{s,t}$ times the current active column to column $i(s)$ for each such $s$. Target columns are distinct and inactive. By induction the selected column is $v_t$, and $L_tL_{t-1}^{-1}$ fixes or exchanges points within its pairs. It therefore preserves the conjugated uniform layer under multiplication. Telescope.

In the separate online sampling, the direction reveals nothing about the present hidden position. A free pair loses half its squared mass difference. Each cross pair is sampled with probability $2/2^d$. For centered entries on the two sides of sizes $u,w$, summing squared differences gives $w\sum_0 z^2+u\sum_1 z^2+2(\sum_0 z)^2$.

## Limits

ARGUED. Frame maps can use future directions. Revealing them online could invalidate conditional independence. Balance is needed for any strict rate. Biased switches generally lose the absorption symmetry. I did not check the later constants for full-permutation mixing.

## Tried on

- Yang–Mills (2026-12-22). ARGUED, no direct use. A Wilson gauge change can remove tree links. The decisive test is whether an independent transverse shear also preserves every plaquette trace around a cycle. Changing only one edge of a flat plaquette already fails this test.
