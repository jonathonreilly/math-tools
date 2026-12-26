---
name: Record scales and first failure in preceding units
does: Propagates comparison estimates from sparse record scales by identifying the next scale before using its normalization.
use_when: Taking a limit at the first bad scale is circular because its normalizer may vanish.
kind: multiscale
field: Random metric scaling limits
status: proved
checked: CHECKED here by the residue decomposition, strict-margin argument and bounded centering calculation.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Metric-measure-limits-of-subcritical-FK-and-spanning-tree-planar-maps-September-24-2026/main.pdf — Part II, §17, tree bootstrap, no first failure after a late record, and §2 deterministic normalization
found: 2026-12-22
---

## Statement

**PROVED** (tree bootstrap, sufficient abstract form). Let $A_j>0$ for $j\ge0$, $p>s>0$, $m\ge1$ an integer and $R>1$. For $j\ge m$ call level $j$ good if its normalized data belong to a fixed open set $O$ in a metric space,
$1/R<A_j/A_{j-1}<R$ and $A_{j-m}/A_j<2^{-ms}$. Suppose

1. There are $r_l\to\infty$ with $A_q/A_{r_l}\le 2^{-s(r_l-q)}$ for $0\le q\le r_l$, and levels $r_l,\ldots,r_l+l$ good. The past inequality alone follows along record maxima of $2^{-sj}A_j$ if $\limsup j^{-1}\log_2 A_j\ge p$. Long good runs need a separate limit theorem.
2. Along every sequence $j\to\infty$ ending arbitrarily long good runs and satisfying $A_q/A_j\le K_0 2^{-s(j-q)}$ for all $q\le j$, $K_0=(R2^s)^{m-1}$, one can extract the enlarged window in **units $A_j$**. On that extraction $A_{j+1}/A_j\to b>0$, $A_{j+1-m}/A_j\to d$, and the next data renormalized by the positive ratio converge into $O$. The comparison gives $2^p/R_0\le b\le R_0 2^p$, $d/b\le R_0 2^{-mp}$ for fixed $R_0\ge1$ with $R>R_0 2^p$ and $R_0<2^{m(p-s)}$.

Then every sufficiently late level is good, $A_j\to\infty$ and $A_q/A_j\le K2^{-s(j-q)}$ for all $0\le q\le j$, some finite $K$.

## Why it works

**CHECKED.** Just before a first failure after $r_l$, let $j-q=am+b'$ for $q\ge r_l$ with $0\le b'<m$. The ratio is bounded by $2^{-ams}R^{b'}$, hence by the asserted bound with $K_0$. For earlier $q$ concatenate at the record. Hypothesis 2 applies at the predecessor and forces all three tests strictly at the alleged failure. Finitely many early indices can be absorbed into $K$.

**PROVED** the paper gets the enlarged-window lower bound from a rigid internal distance law and moment convergence. It also removes deterministic subsequential constants without moments. If $H_n/s_n\Rightarrow cH$ on each further extraction, $s_n\to\infty$ deterministic, $H_n\ge0$, $0<H<\infty$ a.s. with common law and $0<c<\infty$ deterministic on each extraction, put $b_n=\exp[m(\log(H_n\vee1))-m(\log H)]$, where $\mathbb E\arctan(Y-m(Y))=0$. **CHECKED** strict monotonicity and bounded continuity trap the root under weak convergence, so $b_n/s_n\to c$ there. Scaling by $b_n$ removes that factor.

## Limits

Compactness in preceding units without positivity of $b$ is insufficient. Equality at the threshold need not give eventual success. The internal comparison and uniform integrability in the map model were not independently checked. A deterministic scale cannot remove a random multiplier in general.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open.** Inspect the first failed change of coupling in the last controlled units. Test for histories with the same long controlled past but different next effective actions or an extra light mode. If such histories persist, hypothesis 2 lacks a strict margin. The paper supplies no Wilson predecessor compactness or starting runs. The scalar route needs only infinitely many successes, so an all-level argument may be unnecessary.
