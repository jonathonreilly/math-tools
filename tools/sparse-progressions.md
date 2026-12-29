---
name: Sparse scales in shifted progression tests
does: Bound the combined mass of individually sparse dyadic tests using later difference sets and earlier separated labels.
use_when: Three or four labels determine annular relations at many scales modulo one common shift lattice.
kind: counting
field: Additive combinatorics
status: proved
checked: CHECKED by Codex, four-edge color count, packing with third-coordinate anchors, powers and multiplicities, without auditing the analytic extraction of the data
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-L3-bound-for-the-trilinear-Hilbert-transform-October-5-2026/paper.pdf §9, finite sparse-count lemma and its proof
found: 2026-12-26
---

## Statement

**PROVED** Use four positions \(0,1,2,3\). Either all or any three are core positions \(J\), each with a set of at most \(M\) distinct real labels. Fix \(M,L,B\ge1,\ d\ge0\) integral for \(d\), \(\zeta\in\mathbb R^d,\ 0<\mu\le1\le\nu,\ R_s=R_0 2^s,\ R_0>0\). At finitely many integer scales take sets \(E_s\) of core tuples. Write \(N_s=|E_s|\). Indices of shifts \(n\) are integral, measured in sup norm. Assume the following.

1. Each pair of labels in different core positions fixes at most one tuple globally, occurring at most \(L\) times. If one position is omitted, each core label occurs at most \(w_s\) times at \(s\), with \(w_s\ge0,\ \sum_s w_s\le M\).
2. Distinct labels in the same position seen at \(s,t\) satisfy \(|a-a'+n\cdot\zeta|>\Sigma\max(R_s,R_t)\) for every \(|n|_\infty\le Q\).
3. For each tuple and every three core positions \(T\), let \(l\) be the fourth position. For some \(|n|_\infty\le B\),
\[
 \mu R_s\le\left|\sum_{i\in T}(i-l)a_i+36n\cdot\zeta\right|\le\nu R_s.
\]
4. At occupied scales no \(|n\cdot\zeta|\) for \(|n|_\infty\le Q\) lies in \([\mu R_s/1000,1000\nu R_s]\). Take \(Q\ge C_0(d+1)^2B,\ \Sigma\ge C_0(d+1)^2\nu\) for a sufficiently large absolute constant.

Then for \(0<\delta\le1\) and \(\ell=1+\log_2(2+(d+1)^2\nu/\mu)\),
\[
 \sum_{N_s\le\delta M^2}N_s\le C\ell L^{29}\delta^{1/2080}M^2
\]
with absolute \(C\).

## Why it works

**PROVED** Restrict to these scales. For small \(\delta\), take \(\alpha=\delta^{1/1040},\ \kappa=\alpha^2\). Greedily block in decreasing \(R\) with cap \(\alpha M^2\). There are \(O(L/\alpha)\) blocks. Approximate on one fine grid, allowing factor-two margins, with divisions by 2 and 3 exact on labels and shifts. For a block of largest scale \(R^+\) use \(U(t)=6n\cdot\zeta+u\) as a set over \(|n|_\infty\le t\lceil32B\rceil,\ |u|\le t\epsilon\) on this grid, with \(\epsilon=16\nu R^+\) rounded up one grid step at most.

**CHECKED** In one block and role, while uncovered mass exceeds \(\kappa M^2\), make the simple graph of pairs with another role, colored properly by a third. Its density is at least \(\eta=\kappa/L\). In a random neighborhood the expected squared size is \(\gtrsim\eta^2 M^2\). The expected count of pairs with codegree below \(c\eta^2M\) is at most \(c\eta^2M^2\). Maximizing squared size minus 100 times this count and pruning vertices with over a quarter bad partners leaves \(\gtrsim\eta M\) vertices joined pairwise by \(\gtrsim\eta^5M^3\) four-edge walks. Given the start, four colors specify the walk. Alternating the four relations cancels the intermediate vertices and determines the endpoint difference modulo \(U(1)\) from those colors. Hence differences separated outside \(U(2)\) consume disjoint strings among \(M^4\) choices. Repeat on the remaining labels. At most \(K=C(L/\kappa)^6\) sets \(B_i\) per role and block suffice, each with \(B_i-B_i\) covered by \(KM\) translates of \(U(2)\).

**PROVED** Discard uncovered mass. Call a label future if covered in a later block. With fewer than three future roles charge a pair of nonfuture roles. Their counts \(m_i,m_j\) each sum over blocks to at most \(M\), taking block sums of \(w_s\) for an omitted role. Sum \(\min(\alpha M^2,Lm_im_j)\) by Cauchy–Schwarz for each of six pairs. Otherwise group by current block, triple and three chosen later sets. For a group of mass \(\rho M^2\) with \(\rho\gg\delta\ell\), cut into quartiles, losing at most three bins. In order obtain \(\gtrsim\rho M/L\) separated anchors per role, \(\gtrsim\rho/(\delta\ell)\) translating triples at scale ratios at least \(C(d+1)^2\nu/\mu\), a buffer of scales, and \(\gtrsim\rho M^2/L\) distinct triples to translate.

**CHECKED** For each later neighborhood choose odd \(H\le100(d+1)^2\) with \(|U(H+2)|\le2|U(H)|\), since \(|U(t)|/|U(1)|\le(2t+1)^{d+1}\). Thicken the earlier anchors by \(U(H)\) to obtain a disjoint union \(Z\) with \(|Z-B_i|\le r|Z|,\ r=CKL/\rho\). Minimize the expansion over nonempty \(X\subset Z\). In any union of translates of \(X\), subtracting \(B_i\) adds at most \(r\) times the new points of each translate by minimality on its overlap. Thus \(|X-mB_i|\le r^m|X|\). A single anchor contains at least \(|X|/M\) points of \(X\) in its thickening. Their disjoint translates bound the packing number of \(mB_i\) outside \(U(2H)\) by \(r^mM\).

Cover the first two coordinates of the translated triples with \(r^2M\) boxes each. Over any fixed pair of boxes the relation confines the third coordinate modulo shifts to width \(O((d+1)^2\nu R^\#)\), with \(R^\#\) the largest translator scale. Dividing by \(i-l\) preserves integral shifts because of 6 and 36. A packing here remains separated after adding **all** third-role anchors, by the separation reserve. The \(3B_i\) bound thus allows only \(O(r^3L/\rho)\) third boxes. Within one translation separation follows from the later boxes being narrower. Between translations the larger annular residual dominates the three others, so collision would force a forbidden pure shift. Comparing outputs with boxes gives \(\rho^{10}\lesssim\delta\ell K^7L^9\).

## Limits

**CHECKED** Summing over at most \(4(3L/\alpha)^4K^3\) groups gives normalized cost \(O(L\kappa/\alpha+\sqrt{L\alpha}+\ell L^{29}\alpha^{-4}\kappa^{-24}\delta^{1/10})\). The last power is \(1/20\). For larger \(\delta\) use \(LM^2\). The power is small and both the common shifts and the omitted-role budget matter. The result gives no saving on dense scales.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26) · No present use. Two SU(2) representation labels can allow many fusion channels, breaking the first hypothesis.
- **ARGUED** Higher multilinear Hilbert transforms (2026-12-26) · Open. Test whether the relevant phase relations admit a fixed integral projection to triples with the same pair multiplicity. Failure there rules out direct transfer.
