---
name: Compressing graph profiles by one partition label
does: Cover a signed hull uniformly using labels for greedy pivots in place of the original centers.
use_when: Many graphs arise by retaining most of a fixed family of partitions, each with few labels.
kind: bound
field: Asymptotic convex geometry
status: proved
checked: Codex checked the mass accounting, disconnected case and encoding by hand. A sparse variant is distinguished below.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Counterexamples-to-the-duality-conjecture-for-metric-entropy-September-24-2026/main.pdf §3, §5
found: 2026-12-22
---

## Statement

**PROVED.** Let \(X\) be finite nonempty, and \(L_i:X\to\Sigma_i\), \(1\le i\le u\), have at most \(q\) realized labels each. Fix \(0<\theta<1\), \(s=\lceil1/\theta\rceil\) and a nonempty family \(\mathcal T\) of subsets of \([u]\), each missing at most \(\theta u\) indices. Join distinct points sharing some label in \(T\), with graph distance \(d_T\) (infinite across components). Choose a positive integer \(h\) with \(\log3/\log(h+1)\le\theta\). Use columns
\[
 g_{v,T}(x)=\left(1-\log(d_T(x,v)+1)/\log(h+1)\right)_+
\]
valued zero at infinity. Put \(M=s2^u,\ Q=u q^{hs}(1+M/\theta)^{hM}\).
All positive combinations of mass at most one have a common list of at most \(Q\) approximants, with pointwise error (approximant minus target) in \([-3\theta,\theta]\). Signed combinations of total variation at most one have a uniform \(6\theta\)-net of size at most \(Q^2\). Centers may be external.

## Why it works

**CHECKED** by hand. For positive weights pick a single \(i\) absent from columns of total mass at most \(\theta\), by averaging. Discard those columns. At radius \(j<h\), greedily choose points whose incident columns (balls containing the point) add more than \(\theta\) previously uncovered mass. At most \(s\) pivots suffice. Assign each covered column to its first pivot. Replace the pivot by a fixed representative of its \(i\)-label. Its distance to the assigned center is at most \(j+1\) in that column's graph. Hence the representative's ball of radius \(2j+1\) contains the original ball and lies in its enlargement to \(3j+2\).

At each point lost mass is at most \(2\theta\), including the initial discard. Weight levels by \(\log((j+2)/(j+1))/\log(h+1)\). This recovers the profile. Extra levels satisfy \((d+1)/3\le j+1\le d\), so telescoping costs at most \(\theta\), also at the cutoff. Infinite distances contribute nothing. Group masses by slot and \(T\), rounding down to multiples of \(\theta/M\). The further loss is at most \(\theta\). Count one index, \(hs\) labels, and \(hM\) weights. Take differences for signed data. In fact the asymmetric interval already gives error \(4\theta\) with \(Q^2\) entries.

**ARGUED — variant derived here.** If free to design the profiles, use \(s\) equal weights on radii \(j_\ell=3^\ell-1,\ 0\le\ell<s\). Use the average of these ball indicators as the new column. Since \(3j_\ell+2=j_{\ell+1}\), enlargement gains at most one level, hence at most \(1/s\). The same proof replaces \(h\) by \(s\) in the list size, while separation still needs distances beyond the largest radius. This changes the profile. It does not give that smaller list for arbitrary logarithmic columns.

## Limits

The cost grows exponentially in \(u\) in the logarithm of the list size. The graphs and representatives must be fixed for the whole class. A varying index per column would lose the saving. No arbitrary distance kernel or total-variation-free version follows. I did not check the cited results on convexified packing.

## Tried on

- **ARGUED — Yang–Mills (2026-12-22), untested.** A possible net for boundary responses only if they admit a uniformly bounded signed profile decomposition. Test the variation budget by evaluating two boundary points sharing most labels and comparing their known response. Also reject a label count that grows with the bare area. A uniform function net alone does not bound an excited trace.
- **ARGUED — quantitative entropy duality (2026-12-22), open.** Optimize the scale dependence of lower examples by using sparse radii. The \(2^u\) term remains.
