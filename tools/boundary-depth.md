---
name: Boundary depth as a lower bound on the cost of edits
does: Convert controlled filtration loss per edit into a lower bound from one nonzero page differential.
use_when: A deformation simplifies after local moves whose inverses lose filtration but preserve homology.
kind: bound
field: Link homology
status: proved
checked: Codex derived the filtration and quotient indices and the sharp two-generator example. Crossing maps were not replayed.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/batson-seed-splitting.html §§2–3, 5–7, BD 2.5–6, citing BD 2.10–15
found: 2026-12-28
---

## Statement

**PROVED** in BD 2.5–6 using **CITED** comparison lemmas. For a tame oriented link with \(n\ge1\) numbered components in the three-sphere, a field with \(n\) distinct chosen component labels and any compatible sign assignment, use the Batson–Seed differential (ordinary Khovanov plus the reverse edge maps weighted by signed differences of labels). In the decreasing convention \(G_p=\{j\le n-2p\}\) on generators of quantum degree \(j\), a nonzero \(d_r\), \(r\ge1\), forces at least \(r\) mixed crossing changes to split the link.

**CHECKED** portable criterion. Take finite filtered vector spaces with square-zero filtration-preserving differential \(d\) and exhaustive separated finite decreasing integer filtration. Depth \(\le b\), \(b\ge0\), means
\[
G_p\cap dV\subseteq dG_{p-b}\quad\text{for every }p.
\]
Start from depth zero at the simplified end. For each step from \(V\) toward \(W\), take chain maps \(f:V\to W,\ g:W\to V\) lowering filtration by at most \(a,c\ge0\) respectively, with \(1-gf=dh+hd\), where \(h\) lowers by at most \(e\ge0\). Charge the step \(\max(a+c,e)\). Then any nonzero \(d_r\) at the start forces total charge at least \(r\). These are sufficient comparison data. The paper imports the one-unit depth bound directly.

## Why it works

**CHECKED.** For a boundary \(x\in G_p V\), write \(fx=dy\) at level \(p-a-b\) if \(W\) has depth at most \(b\). Then \(x=d(gy+hx)\), of primitive level at least \(p-\max(a+b+c,e)\). Iterate backwards. Put \(Z_s^p=\{u\in G_p:du\in G_{p+s}\}\). If \(u\in Z_r^p\) and \(r>b\), write \(du=dv\) with \(v\in G_{p+r-b}\subseteq G_{p+1}\). Then \(v\in Z_{r-1}^{p+1}\), so \(du\) lies in the incoming denominator of \(E_r^{p+r}\). This kills the page map.

**CITED** in §5. Distinct labels make the reverse coefficient invertible at mixed crossings. The resulting change costs one in depth. Tracked Reidemeister moves cost zero. Without mixed crossings the perturbation vanishes and the differential preserves the splitting by quantum degree.

## Limits

The strict inequality matters. A pair \(du=v,\ dv=0\) of levels \(0,b\) with \(b>0\) has depth \(b\) and its first nonzero differential is \(d_b\). An unfiltered equivalence to zero thus costs arbitrarily much. A field too small to separate labels does not meet the source hypothesis.

## Tried on

- **ARGUED — Yang–Mills (2026-12-28), no use identified.** A filtration by winding alone supplies neither a square-zero differential nor a filling estimate. The transfer operator has positive powers.
- **PROVED — link splitting (2026-12-28), worked** as a lower bound. A zero page differential gives no upper bound.
