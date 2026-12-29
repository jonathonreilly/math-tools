---
name: "Eight colors for a constant-weight subset path"
does: "Pack consecutive subset changes so each linking relation sees only its intended endpoints."
use_when: "A join of consecutive sets could contain many other active sets and corrupt the relation."
kind: construction
field: "Extremal topology"
status: proved
checked: "CHECKED by Codex. Checked endpoint counts, complement translation and the suffix test. No exhaustive enumeration."
source: "https://hexagonmath.org/2612.07427v3 §3, constant-weight list, edge classification, color theorem and its corollary"
found: 2026-12-28
---

## Statement

**PROVED.** For \(2\le h<s,\ k=s-h\) there are \(N=\binom{s-1}k+\binom{s-2}{k-1}-2\) distinct \(k\)-sets \(S_i\subseteq[s]\) and colors \(c_1,\ldots,c_{N+1}\) from eight symbols. Consecutive colors differ. Each \(S_i\cup S_{i+1}\) has size \(k+1\), and the only \(S_j\) it contains with \(c_{i+1}\in\{c_j,c_{j+1}\}\) are \(S_i,S_{i+1}\).

Build the weight-\(h\) word list of length-\(s\) words by concatenating the zero-prefixed list for \((s-1,h)\) and the one-prefixed reversed list for \((s-1,h-1)\). Use the all-ones singleton at \(s=h\) and only last-bit and first-bit singletons, in that order, at \(h=1<s\). Take zero positions of the interior words. Color each intervening edge, including at the ends, by its type below.

## Why it works

**PROVED.** Junctions have endpoints \(p01\,0^{z-1}1^{t+1},p11\,0^z1^t\), color \((J,t\bmod3,z\bmod2)\) for \(z\ge1\). Short edges have endpoints \(p0^{j-1}1,p10^{j-1}\) with \(p\) ending in 1 and \(j\ge2\), color \((S,j\bmod2)\).

**CHECKED.** Complementing turns containment in the union into adding one bit to the common ones. For a junction, any other addition leaves exactly \(t\) trailing ones. It cannot be the first endpoint because that has one or two extra trailing ones modulo three. To be the second, the preceding zero run must follow 11. The only other insertion achieving that shortens the run by one, changing parity. For a short edge an internal insertion leaves the final zero run after 01, and a prefix insertion leaves length \(j\) instead of \(j-1\) modulo two. The same suffix data identify an edge uniquely from one endpoint and its color. Pascal's identity gives the list size before dropping two endpoints.

## Limits

A full reflected list without the shortened singleton base does not come with this argument. The guarantee is color-specific, not an induced path of all subsets. The paper's further multiple-block packing uses extra intersection conditions.

## Tried on

- **Yang–Mills (2026-12-28)** **ARGUED.** No direct use. Combinatorial isolation is exact here, while unwanted Wilson configurations have nonzero weights.

- **Extreme torsion of simplicial complexes (2026-12-28)** Use the path to transport presentation generators with a fixed auxiliary budget. Improving the leading constant requires cheaper labels or more data per position.
