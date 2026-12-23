---
name: Torsion transgression with a varying metric
does: Construct an infinitesimally invariant three-form and compute its source without metric compatibility.
use_when: An independent frame connection and metric make the ordinary torsion identity incomplete.
kind: algebraic
field: Metric-affine geometry
status: proved
checked: Codex checked the covariant product rule and infinitesimal cancellation by hand.
source: https://hexagonmath.org/2612.05778v1 §2.3 affine obstruction, §§3–4 gauge variation and fourth Bianchi identity
found: 2026-12-22
---

## Statement

PROVED locally. On an open patch of a smooth $d$-manifold take a real coframe $e^a$, arbitrary matrix connection one-form $\omega$, smooth nondegenerate symmetric $g_{ab}$ and scalar two-form $B$. Suppress wedges. Put $R=d\omega+\omega^2$, $T=De=de+\omega e$, $Q=-Dg$, with the induced connection on covariant slots. For constants $a_0,b_0\in\mathbb R$ set
$$H=dB-a_0\operatorname{tr}(\omega d\omega+\tfrac23\omega^3)+b_0g_{ab}e^aT^b.$$
For matrix zero-form $\Lambda$ and scalar one-form $\lambda$, let $\delta\omega=D\Lambda$, $\delta e=-\Lambda e$, $\delta g=\Lambda^t g+g\Lambda$, $\delta B=a_0\operatorname{tr}(\Lambda d\omega)+d\lambda$. Then $\delta H=0$ and
$$dH=-a_0\operatorname{tr}(R^2)+b_0(-Q_{ab}e^aT^b+g_{ab}T^aT^b-g_{ab}e^a R^b{}_c e^c).$$

## Why it works

The frame terms cancel because $T$ transforms like $e$. The infinitesimal change of the trace transgression is $d\operatorname{tr}(\Lambda d\omega)$, canceled by $d\delta B$. CHECKED by varying the trace as $2\operatorname{tr}(\delta\omega R)-d\operatorname{tr}(\omega\delta\omega)$ and using $DR=0$. Differentiate the scalar contraction covariantly. The last sign is negative from crossing a one-form, and the first from $Dg=-Q$. This separates the metric correction from the frame change.

## Limits

Local infinitesimal invariance does not settle global gluing or quantization. The graded cohomology test in §2 overlaps [the scaling primitive](cartan-primitive.md). I did not verify the entire higher algebra or the symbolic tests.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no direct use. The Wilson model has neither this independent coframe nor the compensating two-form. Adding them changes the theory.
