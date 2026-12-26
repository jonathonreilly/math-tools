---
name: One-pass resampling in a closure fibre
does: Spreads row weights over their down-set with decreasing density relative to a product law.
use_when: An edge-boundary bound is available for down-sets but the original support has holes.
kind: comparison
field: Extremal set theory
status: proved
checked: CHECKED by Codex by reversing the scan and testing order dependence.
source: https://hexagonmath.org/2612.08211v1, §4, Resampling within a section
found: 2026-12-26
---

## Statement

PROVED. On an ordered finite set let $E$ be a nonempty family closed under pairwise intersection, $K$ its down-set, $c(y)$ the least member containing $y\in K$. Give each $x\in E$ mass $\pi(x)W(x)$, with $\pi$ independent bits $0<p_i\le1/2$ and $W>0$ nonincreasing. Write $y+i=y\cup\{i\}$ and $y-i=y\setminus\{i\}$. Visit every bit once. Redraw it independently with parameter $p_i$ if it belongs to the closure of the current set minus that bit. Otherwise keep it.

The output has mass $\pi(y)v(y)$ where $v=0$ outside $K$ and
\[
G(y)=\{i:i\in c(y_{<i}\cup c(y)_{>i})\},\qquad v(y)=W(c(y))\prod_{i\in G(y)}p_i.
\]
The density $v$ decreases under inclusion. For fair bits the original signed mass in direction $i$ is
\[
\sum_{x\in E}\pi(x)W(x)(2x_i-1)
=E_\pi[v\,1_{\{i\in G\}}]-\tfrac12 E_{\pi_{-i}}[v(y-i)-v(y+i)].
\]

## Why it works

CHECKED. A redraw can only delete a redundant one, so the final closure specifies the starting row. The prefix already drawn and untouched suffix determine each test. Whenever a one must disappear, the test set contains the desired output, so that redraw is permitted. Cancel untouched factors against $\pi(y)$ to get the formula. Larger outputs can only add tests that succeed. The original sign of a resampled bit was positive, and its new mean sign is zero for fair coins.

## Limits

Order matters. For $E=\{\varnothing,\{1,2\}\}$ scanning bit 1 first, the full row ends at $\{2\}$ with probability $1/2$ and at $\{1\}$ with probability $1/4$ for fair bits. This law differs from conditioning the product law on the fibre. CHECKED 2,160 output laws by direct transitions on the 90 three-bit intersection families containing the empty row, six orders and four parameter and weight choices. All densities matched and were decreasing. No claim here about optimal scan order or the final density constant.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED no use established. Closure of supports and monotone weights would both need justification before a scan of gauge defects.
- Frankl’s conjecture (2026-12-26) — ARGUED optimize the order in the sections with large shadows. Test whether the redraw term defeats the boundary cost for every order. Open.
