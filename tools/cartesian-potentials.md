---
name: Potentials on overlapping Cartesian trees
does: Confine a walk missing one type of local progress to boundedly many runs on short cycles.
use_when: Sliding windows remember the locations of all interval maxima but may forget the actual letters.
kind: counting
field: Ordered Ramsey theory
status: proved
checked: Assistant checked the truncated overlap recursion and the positive-cycle exclusion by hand
source: https://arxiv.org/pdf/2612.37026 §§4–5, Thm 4.3, Cor. 4.5, Lemmas 5.2–5.3 pp. 9–18
found: 2026-12-29
---

## Statement

PROVED. Fix integers \(p\ge1,\ R\ge2p\). Vertices are ordered binary trees with \(R\) nodes. An ordered tree on \(R+1\) nodes gives an edge from its length-\(R\) prefix tree to its suffix tree. Use inorder positions starting at zero and realize a tree by numbers with parents larger than children. Restriction means recursively rooting each subinterval at its maximum. For a length-\(m\) tree let \(D_i\) be distance to the next larger value on the right, default \(m-i\). These distances depend only on the tree. For edge \(E\) let \(\chi(E)\) be the first \(j\in[0,p]\) maximizing the lexicographic vector \(D(E|_{[j,j+p]})\). Short means a directed simple cycle of length \(e\le p\), loops included.

There are integer potentials \(v_j\in[0,C_R-1]\), \(0\le j\le p,\ C_R=\binom{2R}R/(R+1)\), on vertices. Off short cycles \(v_j\) increases strictly unless \(j=\chi(E)\). On a short cycle of length \(e\) it is constant if \(j\notin J_e=\{0\le i<e:i+e>R-p\}\), and otherwise nondecreasing except possibly where \(\chi(E)=j\). Distinct short cycles share no vertex. Thus a walk avoiding \(\chi=j\) with each maximal short-cycle run shorter than \(B\ge1\) has at most \(BC_R-1\) edges.

## Why it works

PROVED. On a periodic walk record \(g_i=D(E_i)_0\), replacing \(R+1\) by infinity. CHECKED. Restriction truncates each distance at the new right endpoint. Consequently \(D(E_i)_s=\min(g_{i+s},R+1-s)\), and a finite \(g_i\) forces \(g_{i+s}\le g_i-s\) for \(0<s<g_i\). PROVED (Lemma 4.4). If every gap between lexicographic maxima of the successive length-\(p+1\) vectors is at most \(p\), every gap is the same, the least shift making the maximum's prefix and suffix trees agree. This fixes the period and forces a short cycle.

CHECKED. Here is the critical minimality argument. Let \(M\) be the maximum and \(e\le p\) a gap after an occurrence at \(a\). Every occurrence starts at a maximum of \(g\). This is immediate if \(M_0\le p\). Otherwise a least finite starting value among occurrences would force the next one to be strictly smaller by the recursion, so all are infinite. Thus a finite \(g_{a+j}\) for \(0\le j<e\) is at most \(e-j\), or it would force a smaller value at \(a+e\). This also recovers each entry of that block from \(M\), with a saturated entry meaning infinity.

For a proposed shorter shift \(0<t<e\), put \(u=e-t\). Compare the vector at \(a+t\) to \(M\). Its first difference is a decrease. If before coordinate \(u\), the smaller entry is at most \(u-j\) at that coordinate \(j\). The decrease survives restriction to length \(p+1-t\). Thus the suffix of \(M\)'s tree at shift \(t\) is smaller than the equal-length prefix in distance order. Otherwise deleting the first \(u\) positions preserves the difference and, by the occurrence at \(a+e\), the prefix at shift \(u\) is smaller than the suffix. If shift \(t\) gave equality, only the latter outcome could occur. Repeating with \(u,t\) interchanged contradicts either that strict inequality or equality at \(t\). Thus the least shift fixes every gap and its entire block.

CHECKED. For fixed \(j\) delete edges of color \(j\) except on cycles with \(j\notin J_e\). Charge one off short cycles and zero on them. A positive-cost closed walk would have a maximum gap greater than \(p\). After any gap greater than \(j\), the edge starting \(j\) steps before that maximum has color \(j\). It survived only on a short cycle with \(j<e,\ j+e\le R-p\). The edge itself displays the next maximum exactly \(e\) steps later. Hence all subsequent gaps lie in \((j,p]\), contradicting periodicity. Maximum cost of a walk ending at each vertex now defines \(v_j\), since closed excursions can be erased.

## Limits

ARGUED. Without an independent bound on the short runs even a loop can repeat forever. The paper samples one residue per circuit to recover a shifting monotone tuple for a lower-uniformity coloring. I did not check all exponent refinements.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED, no direct use. The loss from \(C_R\) already grows exponentially if window size follows the cutoff. No bounded alphabet of exact scale comparisons is supplied.
- Ordered hypergraph Ramsey bounds (2026-12-29) — ARGUED, open for other forbidden shift patterns. First check whether distinct short cycles can intersect in the chosen representation.
