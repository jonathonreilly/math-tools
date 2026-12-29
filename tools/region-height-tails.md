---
name: Two-endpoint domination of region colour sums
does: Reduce a growing graph colouring sum to fixed offsets and two summable endpoint series.
use_when: Neighbouring integer colours differ by one and inverse quantum dimensions concentrate the sum near both walls.
kind: bound
field: Asymptotics of quantum invariants
status: proved
checked: CHECKED by Codex for the positive sine model with bounded extra weights, including the uniform majorant. Region integral identification is CITED.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/asymptotic-expansion-conjecture.html §4, AW 3.3 and AW 3.5–7
found: 2026-12-28
---

## Statement

**PROVED** AW 3.7 reduces product-manifold traces to region sums given the region integral identities. **CHECKED** separate version for their magnitude weights. Let a fixed finite nonempty connected graph have integer vertex exponents \(n_v\) summing to \(-p\), \(p>1\). For \(1\le j<r\) put
\(d_r(j)=\sin(\pi j/r)/\sin(\pi/r)\).
Sum over \(f:V\to\{1,\ldots,r-1\}\) with \(|f(u)-f(v)|=1\) at every edge. Suppose \(|B_r(f)|\le M\) and for each fixed positive integer colouring \(f\) with the same edge rule,
\(B_r(f)\to B_-(f)\) and \(B_r(r-f)\to B_+(f)\). Then
\[
\lim_{r\to\infty}\sum_f B_r(f)\prod_v d_r(f(v))^{n_v}
=\sum_{f:V\to\mathbb N_{>0}\ \mathrm{admissible}}
 (B_-(f)+B_+(f))\prod_v f(v)^{n_v}.
\]
Dividing by \(\sum_{j=1}^{r-1}d_r(j)^{-p}\) divides the limit by \(2\zeta(p)\).

## Why it works

**CHECKED**. Choose a root. Reflect colours about \(r/2\) when its colour exceeds \(r/2\), assigning ties once. For root height \(m\le r/2\) there are at most \(2^{|V|-1}\) offsets by a spanning tree. If \(R\) is the graph diameter, the distance \(h\) of each colour to the nearer wall lies between \(m/(R+1)\) and \((R+1)m\) by the unit-step rule and \(h\ge1\). Sine bounds give \(2h/\pi\le d_r\le\pi h/2\). Thus the absolute contribution at height \(m\) is bounded by
\[
2^{|V|} M\,(\pi(R+1)/2)^{\sum_v|n_v|}m^{-p}.
\]
At fixed \(m\) only finitely many offsets occur, and each endpoint converges. Dominated convergence finishes, including the one-vertex denominator case.

## Limits

For \(p=1\) even the one-vertex positive sum diverges logarithmically. Connectedness matters, and the constant is expensive on growing graphs. The paper's exponent total is \(2-2g\) for regions cut along circles. Complex phase limits, parity conventions and the Liouville measure formula are separate inputs. This calculation does not adjudicate the paper's reported counterexamples to more general expansions.

## Tried on

- **ARGUED · Yang–Mills (2026-12-28).** Test the width of representation jumps in a candidate SU(2) spin sum. Tensoring by arbitrary Wilson plaquette representations allows unbounded steps. The fixed-offset argument fails without a new uniform tail estimate.
- **ARGUED · WRT asymptotic expansion problem.** On sums admitting a connected height description, inspect the first endpoint with effective exponent one before postulating pure powers. This tests particular expansions only.
