---
name: Separating residence averages from volume averages with stripes
does: Prescribes two interior diagonal covariances independently using three materials and three stripe orientations.
use_when: Smoothing averages volume while diffusion samples inverse normal diffusivity.
kind: construction
field: Homogenization of nondivergence operators
status: proved
checked: Codex verified the barycentric inversion and positivity. The multiresolution limiting-law construction was not replayed.
source: https://doi.org/10.5281/zenodo.25648788 §4.1, Lemma 4.2, p. 24 and Appendix B (149)
found: 2026-12-26
---

## Statement

**PROVED.** In dimension at least three let \(M_i\), \(i=1,2,3\), be diagonal with first three entries \(3(1+(R-1)1_{i=j})/(R+2)\) in coordinate \(j\), \(R>1\), and remaining entries one. Given probability vectors \(w,b\) with positive entries, set \(U=\sum w_i M_i,\ V=\sum b_i M_i\). If \(a=(\sum b_i/w_i)/(R+2)<\min_j b_j/w_j\), there are three regions each with layered effective covariance \(U\) and with pooled spatial mean \(V\). In region \(j\) use stripes normal to \(j\), of fractions
\[
 p_i^j=w_i(1+(R-1)1_{i=j})/[1+(R-1)w_j],\quad
 t_j=[1+(R-1)w_j](b_j/w_j-a)/(R-1)
\]
where \(t_j\) is that region's share.

## Why it works

**CHECKED.** For the driftless nondivergence generator the periodic normal invariant density is proportional to the reciprocal normal variance, since its product with that variance has zero second derivative. Residence weights therefore cancel the multiplier in \(p_i^j\). Write \(s_j=t_j/[1+(R-1)w_j]\). Then \(\sum s_j=a\), so \(\sum t_j p_i^j=w_i(a+(R-1)s_i)=b_i\). Summing over \(i\) normalizes the region shares. The assumed inequality ensures positivity.

## Limits

**CITED** passage from fast periodic layers to effective laws. One must take the fine stripe limit inside the larger regions. This algebra alone gives neither a unique law at a discontinuous coefficient nor the simultaneous subsequence assertion of §4. Divergence form has different averaging rules.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26), no direct transfer.** Use only as a warning about inferring path dynamics from matching averaged local coefficients. Test any analogy against the exact Wilson action and reflection positivity.
