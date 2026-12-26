---
name: Shared-sample covering of spread extension trees
does: Cover one full adaptive path with a product sample at logarithmic cost in the largest level capacity.
use_when: Each child law is diffuse on subsets, but later choices depend on earlier labels and reusing a sample creates selection bias.
kind: multiscale
field: Random graphs
status: proved
checked: CHECKED by Codex for the outside-coordinate density, the exponent sum and the recovery induction.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-second-Kahn-Kalai-conjecture-September-24-2026/paper.pdf §§2–4, local resampling, reduction and tree covering
found: 2026-12-26
---

## Statement

**PROVED.** In a finite probability tree of depth \(k\ge1\) all leaves have depth \(k\). Child arcs have labels \(A_b\subseteq X\), \(X\) finite, disjoint along each path. At each node the child law \(\nu\) satisfies \(\Pr(J\subseteq A_b)\le\sigma^{|J|}\) for every nonempty \(J\subseteq X\). At level \(i\) assume \(|A_b|\le m_i\) for positive integers \(m_{i+1}\ge16m_i\) (successive levels). With probability at least \(2/3\), an independent Bernoulli subset of density
\[
 \min(1,16e^{50}\sigma(1+\log_2 m_k))
\]
contains the union on some full path. Child labels may be repeated or empty. There is no full-path spread assumption.

## Why it works

Use one common sample \(W\) at rate \(\rho=4e^{50}\sigma<1\) per attempt in the nontrivial case. At each node of capacity \(m\), draw a source \(c\sim\nu\), plant \(Y=W\cup A_c\), and resample a target \(b\) with weights \(\nu_b\rho^{-|A_b|}1_{A_b\subseteq Y}\), sum \(Z\). This planting scheme is **CITED** to Mossel, Niles-Weed, Sun and Zadik. The remainder \(A_b\setminus W\) lies in \(A_c\). Fail locally if it exceeds \(m/2\) or \(Z<e^{-10m}\).

**CHECKED.** At current spread \(a\le4\sigma\), \(Z\) is the density of \(Y\) relative to the product law. A small denominator costs at most \(e^{-10m}\). Otherwise an overlap of size \(j\) costs at most \(e^{10m}\binom mj(a/\rho)^j\) after summing sources and targets. Summing \(j>m/2\) gives total local failure below \(e^{-9m}\). For the probability \(t_b(W)\) of successful transition to a fixed child, every nonnegative \(f(W\setminus A_b)\) satisfies
\[
 E[t_b f]\le e^{10m}\nu_b(1+a/\rho)^m E f\le e^{11m}\nu_b E f.
\]
Indeed the required coordinates \(A_b\setminus A_c\subset W\) are inside the target, independent of the outside test after removing the denominator.

Keep a node if good children receive at least \(1-e^{-m}\) successful mass, starting at the leaves. A majorant for a bad root is \(D_v=e^m(d_v+\sum t_bD_b)\), zero at leaves, where \(d_v\) is local failure probability at fixed \(W\). Descendant \(D_b\) depends only on the outside coordinates, so
\[
 E D_{\rm root}\le\sum_j e^{12\sum_{i<j}m_i-8m_j}<1/4
\]
since prior capacities sum to at most \(m_j/15\). Normalize surviving \(t_b\) and replace labels by remainders. The source law at fixed \(W\) bounds spread inflation by \(1/(1-e^{-m})\). Repeated halving uses distinct positive capacities per level, giving product below four. Commit empty prefixes. A path lifts by adjoining all successful samples. For \(s=1+\lfloor\log_2 m_k\rfloor\), the expected attempts to obtain \(s\) successes are at most \(4s/3\), so \(4s\) attempts suffice with probability at least \(2/3\).

## Limits

Disjointness is needed before conditioning on survival. A descendant testing membership of a planted coordinate cannot use the outside estimate. The stated constants are enormous. No independent verification of the cited planting literature.

## Tried on

- **ARGUED — Yang–Mills (2026-12-26), untested for auxiliary masks only.** Try independent marks for blocks where a coupling can be repaired, with many alternative disjoint repairs across scales. Test the first compulsory edge. If every continuation needs it then \(\sigma\ge1\), making the bound vacuous. Also require \(\sigma\log m_k\) small uniformly in the cutoff and a Wilson-specific implication from successful repair to contraction. No such family has been constructed.
