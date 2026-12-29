---
name: Uniform smoothing at rare matching tables
does: Approximate matching averages by one low-degree polynomial in cell counts uniformly in table choice in operator norm.
use_when: Conditional table probabilities can be tiny even though two independent matching samples have few alternating cycles.
kind: comparison
field: Representation theory and combinatorics
status: proved
checked: CHECKED by Codex by recovering the entropy cancellation, the common-cycle moment and the containment count. Branching rule cited.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Exponential-PSD-rank-of-positively-shifted-matching-matrices-October-5-2026/shifted-matching-psd.pdf Appendix A, uniform smoothing theorem and proof.
found: 2026-12-26
---

## Statement

PROVED · Fix number of cells \(\ell\ge1\) and \(K>0\). For sufficiently large even \(N\), take any positive integer sizes \(s_u\) summing to \(N\). Matchings of \([N]\) and ordered partitions \(Z\) of these sizes carry uniform probabilities. For any symmetric nonnegative integer table with
\(2t_{uu}+\sum_{v\ne u}t_{uv}=s_u\),
let \(T_t f(Z)\) average \(f\) over perfect matchings having exactly these internal and intercell edge counts. Let \(\Pi_d\) project onto products of at most \(d\) edge indicators and their linear span, including constants. Put \(a=\ell(\ell+1)+1,\ b=2a+\ell^2\). Any fixed positive integer \(d\) with \(d/2>b+4K\) suffices for
\[
 \|T_t(I-\Pi_d)\|_{2\to2}\le N^{-K}.
\]
For each \(Z,f\), \(T_t\Pi_df(Z)\) is one polynomial of degree at most \(d\) in the intercell counts over all feasible tables.

## Why it works

CHECKED · Write \(h=N/2\). A matching admits \(D=h!2^{\sum_{u<v}t_{uv}}/\prod_{u\le v}t_{uv}!\) such partitions out of \(Z_0=N!/\prod s_u!\). If \(J\) partitions work for both matchings, the density kernel of \(T_t^*T_t\) is \(Z_0J/D^2\). Set \(\pi_u=s_u/N,\ \gamma_{uv}=(1+\mathbf1_{u=v})t_{uv}/N\). Orient each alternating cycle, retaining doubled edges. Each common coloring has the same product of stochastic weights \(W_{uv}=\gamma_{uv}/\pi_u\), equal to \(\exp[-N(H(\gamma)-H(\pi))]\) for natural entropy \(H\). The factorial expansion of \(\log(D^2/Z_0)\) has the opposite leading exponent to this log weight and remainder at least \(-a(1+\log(N+1))\). Summing all colorings costs \(\operatorname{tr}(W^j)\le\ell\) per cycle of length \(j\). For \(c\) cycles, \(\mathbb E\ell^{2c}\le(h+1)^{\ell^2}\) by coloring cycles in \(\ell^2\) colors. A fixed edge multiplicity vector \(j_i\) contributes only \(\prod_i\binom{2j_i}{j_i}/\binom{2h}h\le1\). Hence the fourth trace is at most \(e^{2a}(N+1)^b\).

PROVED · Outside the span, CITED symmetric-group branching excludes first rows and columns of length at least \(N-d\). Fixing \(d\) vertices, orbit indicators depend only on the matching internal to those vertices and are in the span. Sign vectors vanish by transposing a free matched pair. Transpose the diagram if needed, keep the first row of length at least \(\sqrt N\) and \(d\) lower boxes. Filling the first \(d\) positions first gives at least \(N^{d/2}/(2^dd!)\) tableaux for large \(N\). Divide the fourth trace by this minimum multiplicity of the top compressed eigenvalue.

For a specified partial matching with counts \(m_{uv}\) and \(a_u\) endpoints per cell, containment has probability
\(2^{\sum m_{uu}}\prod_{u\le v}(t_{uv})_{m_{uv}}/\prod_u(s_u)_{a_u}\)
by counting injections, with falling factorials. Eliminate the internal counts by the degree equations.

## Limits

The error is in \(L^2\) over partitions for each table. A worst partition, or a table chosen from the partition after sampling, requires more work. The constants depend on fixed \(\ell,K\).

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, untested for a positive pairing expansion. First compute the alternating-cycle factor under the actual paired law. If a positive density of doubled edges is forced, the crude \(\ell^{2c}\) estimate is exponential for \(\ell>1\). No such Wilson expansion is assumed.
