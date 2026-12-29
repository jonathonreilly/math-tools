---
name: Small balls by norm-preserving row swaps
does: Obtain an exponentially small conditional ball probability by selecting well-separated swaps before exposing their orientations.
use_when: Normalizing a row couples its entries, atoms defeat density bounds, and the nuisance scale is invariant under swaps.
kind: concentration
field: Random matrix theory
status: proved
checked: Codex checked the matching, Gram separation, exceptional-pair exponent and anti-concentration. No independent limit-law proof.
source: https://github.com/gjf-web/Jinfu-Gu-Research/blob/d16b2c87cd597f5d0a184f58314d3bf1092e336b/papers/heavy-tailed-row-spectra.pdf §§2–3, especially Lemma 3, pp. 2–4
found: 2026-12-28
---

## Statement

**PROVED.** For iid real or complex coordinates $x_j$ with $\Pr(|x_j|>u)=u^{-\alpha}L(u)$, $0<\alpha<2$, $L$ slowly varying, write $R=\|x\|_2$. Let $P$ be an independent orthogonal projection of rank at least $\theta n$, $y$ fixed conditional on $P$, and $D_0=8/\alpha$. For fixed $c_1>0$, $c_1/\log^2 n\le\theta\le\theta_0$ with $\theta_0$ sufficiently small and $n$ large,
$$
 \Pr(\|P(x/R-y)\|<\theta^{2D_0+1/2}/8\mid P)
 \le C\theta^4+C e^{-c/\theta}+\frac{C}{n\theta^{28}} .
$$
Count a zero row as failure. Constants may depend on the law and $c_1$. No angular limit is needed here.

## Why it works

**CHECKED.** For rank $r$, $\sum_{j<k}\|P(e_j-e_k)\|^2=nr-\|P\mathbf1\|^2$. Average over random pairings to get a fixed matching of energy at least $r-1$. Keep squared lengths $\ge\theta/2$, leaving $\gtrsim n\theta$ pairs. With $h=\lceil1/\theta\rceil$ there are $O(n\theta^{-4})$ pairs of projected differences with inner product above $\theta/(4h)$ in modulus, since the unprojected columns are orthogonal of squared norm two and the Gram squared Frobenius norm is at most $4n$.

**PROVED** choose $a_n$ at upper tail $1/n$, $L_*=a_n\theta^{D_0}$ and $U_*=a_n\theta^{-D_0}$. Dyadic tail ratios with exponents $\alpha/2$ and $\min(3\alpha/2,1+\alpha/2)$ bound $\Pr(R>U_*)\lesssim\theta^4$ by truncation and give selection probability $c/(n\theta^4)\le p\le C/(n\theta^{12})$ for $|x_j-x_k|>L_*$. Independent selections have mean at least $c\theta^{-3}$. The chance of selecting both ends of an offending pair is at most $O(n\theta^{-4}p^2)$. Off these failures take the first $h$ selected columns. Their Gram matrix dominates $(\theta/4)I$. Fair pair swaps preserve selection and $R$, and different orientations separate outputs by at least $\sqrt\theta L_* /(2U_*)$. At most one of $2^h$ choices hits.

## Limits

**CHECKED.** The geometry works conditional on unordered pairs when their orientations are independently fair. The heavy-tail estimates need the original iid draws. Constant directions are invisible to swaps. The least singular value argument separately excludes vectors close to a constant plus sparse support.

## Tried on

- Yang–Mills (2026-12-28) · **ARGUED, untested.** Look for independently exchangeable replica blocks conditional on unordered boundary data. Kill the direct transplant if a single straddling plaquette changes the conditional orientation odds. Anti-concentration alone would not control the purity.
- Circular laws for dependent normalized rows (2026-12-28) · **PROVED** here at intermediate codimension. The limiting singular-value law used in §4 is **CITED**.
