---
name: Phase-equivalent pulses with a positive interior
does: Construct two unequal smooth positive pulses of equal integral whose particle counts agree at every positive frequency.
use_when: An intertwiner would give a phase ambiguity, but compact support, strict positivity and a common clock are required.
kind: counterexample
field: One-dimensional scattering
status: proved
checked: CHECKED by Codex by hand for the sign estimate, scalar intertwining identity and exterior multipliers.
source: https://doi.org/10.5281/zenodo.25657414 §2, pp. 2–3 and Thm 1
found: 2026-12-26
---

## Statement

PROVED. For the equation \(u''+(q^2+W)u=0\), normalize the incident wave to \(e^{-iqx}\) on the left and outgoing coefficients to \(\alpha,\beta\) for frequencies −q,+q on the right. Fix \(Q\ge1,\ K=10^4Q^2,\ D=10^4K,\ \epsilon=10^{-3}/D\). On \(|x|<1\) set \(f=\exp[-Kx^2+x-1/(1-x^2)]\), zero elsewhere, and \(p=1-\epsilon f\). Define
\[
 B=D(p^{-2}-1)+(1-p^2)/4-p''/(2p)+(p')^2/(4p^2),\quad
 W_{1,2}=B\mp p'.
\]
Both are smooth, strictly positive inside [−1,1], zero outside, of equal area and unrelated by translation or reversal. For all real \(q>0\),
\[
 \alpha_2=\alpha_1,\qquad
 \beta_2=\frac{D+1/4-q^2-iq}{D+1/4-q^2+iq}\beta_1 .
\]
In particular counts coincide. A common support of center t₀ and half-width τ is obtained with \(V(t)=\tau^{-2} W((t-t_0)/\tau)\), \(q=\tau\omega\).

## Why it works

CHECKED. With \(y=(1-x^2)^{-1}\), \(l=f'/f=1-2x(K+y^2)\), one has \(l'\ge-2K-10y^3\). For \(y\ge40\) use \(l^2\ge2x^2y^4-1\), and for smaller y bound \(10y^3\le640000\). Thus \(f''/f\ge3l^2/4-2K-640001\). Since \(p\ge0.999\), the positive \(2D\) in \(B/(\epsilon f)\) dominates the negative constant and the minimum of \(3l^2/8-|l|\). The difference integrates to zero and is nonzero at the center.

For \(U=-W_1,\ c=D-1/4\) take \(A=\partial^2-p\partial+p'/2+p^2/2-U+c\). The scalar part of \(A(-\partial^2+U)=(-\partial^2+U-2p')A\) reduces after integration to \(p^2U=pp''/2-(p')^2/4+p^2p'+p^4/4+cp^2-D\), exactly the definition. The exterior operator is \(\partial^2-\partial+D+1/4\). Divide by its incident multiplier after application.

## Limits

The second-order intertwining method is CITED prior work. The simultaneous sign and support constraints are the useful specialization. Phase differences vanish wherever β vanishes. I did not check the paper’s quantitative covariance lower bound.

## Tried on

- Yang–Mills mass gap (2026-12-26). ARGUED, no direct use. This is a warning about recovering amplitudes from counts. Pressure traces already have a different structural ambiguity and no scalar intertwiner was identified.
