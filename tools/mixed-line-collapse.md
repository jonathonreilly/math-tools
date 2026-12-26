---
name: Collapsing a mixed propagator with a soft mode
does: Reduce a derivative vertex to a source integral with explicit momentum mismatch and endpoint terms.
use_when: An exchange diagram has a homogeneous soft mode and a hard mixed line satisfying an inhomogeneous equation.
kind: comparison
field: Cosmological perturbation theory
status: proved
checked: Codex derived an exact finite-interval identity including the omitted mismatch and Wronskian.
source: https://arxiv.org/pdf/2612.41150v1 §3.2.2, (3.21)–(3.32), PDF pp. 15–17 and §4, (4.10)–(4.13)
found: 2026-12-26
---

## Statement

PROVED at matched hard momenta in the paper's leading soft-mode reduction. CHECKED finite-interval form. On $[\eta_i,\eta_f]\subset(-\infty,0)$ take $a=-1/\eta$, $D_k=\eta^2\partial_\eta^2-2\eta\partial_\eta+k^2\eta^2+M^2$. Let $s=(-\eta)^r$, $r(r-3)+M^2=0$, $r\ne0$. Let $K,G$ be complex $C^2$ functions with $\eta^2K''-2\eta K'+k^2\eta^2 K=0$, $D_lG=J$. For real $k,l$,
\[
2r\int a^3 s K' G\,d\eta
=-\int a^4sKJ\,d\eta
-\big[a^2(G(sK)'-G'sK)\big]_{\eta_i}^{\eta_f}
+(l^2-k^2)\int a^2sKG\,d\eta .
\]
All integrals run over the stated interval with bilinear products, without conjugation.

## Why it works

CHECKED. Product differentiation gives $D_l(sK)=2r\eta sK'+(l^2-k^2)\eta^2sK$. The differential part of $a^4D_l$ is $\partial_\eta(a^2\partial_\eta)$, so Green's identity moves it onto the mixed line. Its source removes an integration. PROVED in the perturbative calculation. Applying the reduction at either end gives the cross term and square of a common mixing coefficient. Sum these with the direct term before estimating the amplitude.

## Limits

ARGUED. The application uses a soft-line asymptotic, large mass and a separated saddle. The endpoint term requires a branch sum and the initial-state prescription. I did not check its removal in every diagram or the stationary-phase errors. Small momentum mismatch alone does not bound its integral.

## Tried on

- Yang–Mills mass gap (2026-12-26) — ARGUED, untested. Try summing integration-by-parts identities for a signed set of insertions before estimating a finite-size difference. First compute the contact terms on both tori. A leftover extensive term or the absence of an exact matching source ends this approach. No matching Wilson identity is established.
