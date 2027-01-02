---
name: Telescoping log-optimal coverage across scales
does: Bound accumulated drops of locally optimized coverage even when the optimizers at different scales are unrelated.
use_when: Witnesses are fractionally charged and a coarse window can be covered by boundedly many fine windows.
kind: multiscale
field: String combinatorics
status: proved
checked: Codex checked the weighted derivative, the reverse increments and the seven-chain telescope
source: https://github.com/yeohj0710/ai-found-math/blob/fb935d25ed101cf2a18a20864dd82a000b14ceee/studies/reachability/paper/String-Attractor-Representation-EN-HJ-Yeo.pdf §4, pp. 7–9, Lemmas 4.1–4.4
found: 2026-12-26
---

## Statement

PROVED in the substring setting. CHECKED abstract form. Give a finite set $P$ weights $\mu_p>0$ of sum $G$. At each of $m+1$ levels take a finite family of subsets covering $P$. Each level-$j+1$ set is contained in the union of at most $K$ level-$j$ sets. At each level independently distribute mass $G$ among its sets to maximize $\sum_p\mu_p\log z_{jp}$, where $z_{jp}$ is total mass of sets containing $p$. Then
\[
 \sum_{j<m,p}\mu_p\log^+(z_{jp}/z_{j+1,p})\le G\log|P|+mKG .
\]

## Why it works

CHECKED. Mixing toward all mass on any available set $A$ gives the derivative inequality $\sum_{p\in A}\mu_p/z_{jp}\le1$, whence $\mu_p\le z_{jp}\le G$. Signed drops telescope to at most the entropy budget $G\log|P|$. Multiply the fine-level derivative bounds on a cover by each coarse set's optimized mass and sum. This gives $\sum_p\mu_p z_{j+1,p}/z_{jp}\le KG$, paying the negative part via $\log^+t\le t$.

PROVED application. Use fractional attractor positions and sets of positions whose directed local words occur anywhere in a window of length $64u$. Each length-$64(128u)$ window is covered for all words of length $\le3u$ by stride-$32u$ windows plus the last window. The local words nest. Split scales by dyadic exponent modulo seven. This pays large drops in the encoding of occupied rank cells without supplying the optimizer to the decoder.

## Limits

Without bounded refinement the reverse increments can be large. The application separately needs bounded multiplicity for the charges. I did not verify all run cases or the word-RAM time analysis.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Untested. Try fractional assignments of seam defects to admissible local charts. First check that a coarse chart covers its witnesses by a bounded number of admissible finer charts, including defects at the seam. Even with this property the $mKG$ term grows with the number of scales and cannot be spent as a uniform error.
