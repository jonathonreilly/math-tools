---
name: From weighted replica switches to affinity
does: Bound the cost of exchanging two outputs by the relative variance of the switch weight conditional on observed ends.
use_when: Many overlapping exchanges exist or the chance of any one exchange is tiny but nearly independent of the observed ends.
kind: comparison
field: Probability and transfer operators
status: conditional
checked: CHECKED by Codex by hand for the extension, with square identities and example arithmetic checked by the Lean kernel.
source: https://hexagonmath.org/pdf/2612.08195v1 pp. 44–47 Lemma 3.5 and pp. 79–81 §§5.9–5.10, earlier entry https://hexagonmath.org/pdf/2612.05729v1 pp. 2–3 Lemma 3, extension in ../work/weighted.md
found: 2026-12-26
---

## Statement

CHECKED extension. On a probability space with observed output \(Z\) of law \(Q\), let \(\tau\) be a measurable involution on outputs. Suppose a nonnegative weight \(W\) has finite positive mean \(m\), \(w(Z)=E[W\mid Z]\) has finite second moment, and the measure \(wQ\) is \(\tau\)-invariant. A sum of integrable weights each supporting a measure-preserving exchange under its **own weighted law** suffices. Put \(v=\operatorname{Var}_Q(w)/m^2\). With densities \(a,b\) of \(Q,\tau_*Q\) relative to their sum, one has
\[
 \operatorname{Aff}(Q,\tau_*Q)=\int\sqrt{ab}\ \ge\int\frac{2ab}{a+b}\ \ge\frac1{1+v}.
\]
For independent outputs of laws \(p_x,p_{x'}\) and \(\tau\) swapping them, the left side is \(\operatorname{Aff}(p_x,p_{x'})^2\). If an invariant success event of probability \(1-e>0\) supplies the original exchange, take its indicator for \(W\). Then \(1-\operatorname{Aff}(p_x,p_{x'})^2\le e\), also trivial for \(e=1\). Average conditional on a shared initial label to bound the within-label loss in the library's label-purity entry.

## Why it works

Let \(s=aw/m\), a symmetric density. CHECKED. Where either input density vanishes, \(s=0\). On the rest, with \(h=2ab/(a+b)\),
\[
 \int s^2/h=\tfrac12\int s^2(1/a+1/b)=E_Q[(w/m)^2]=1+v.
\]
Cauchy applied to \(\int s=1\) gives the result. For the indicator comparison use \(E[w^2]\le E[W^2]=1-e\). To estimate \(E[w^2]\), sample two independent hidden configurations conditional on the **same observed ends** and multiply their weights. Estimating \(E[W^2]\) can be exponentially worse.

CITED from the earlier library entry, Pei, Lemma 3 and proof of (1), pp. 2–3. With two zero-field Ising replicas of a planar signed coupling model, open jointly satisfied edges with probability \(1-e^{-4\beta|J_e|}\). Opposite overlap colors cancel the energy. A separated component can be flipped in both copies, and forcing a cut closed costs at most \(4\beta\sum_{\rm cut}|J_e|\) in negative log probability. PROVED in the new spin source, two commuting reversals couple a tilted law to a product on separated regions. Its theorem is a different comparison. The weighted inequality here is my derivation. The original planar information bound uses further geometric input.

## Limits

Do not infer exchange from a large count alone. Exact invariance is required. Optimizing over arbitrary symmetric densities just gives harmonic overlap, so an explicit weight and an independent variance estimate are essential. The sharpness example and the conditional bridge calculation are in [weighted.md](../work/weighted.md).

## Tried on

- Yang–Mills (2026-12-26). CHECKED reduction, open estimate. In two independent periodic paths of even period, observe both starts and both midpoints. Swap the midpoints. Affinity is the rectangular trace ratio by direct integration. For each of the four rectangles \(v\le1/1500\) suffices. First try the two seam factors in the linked calculation on gauge-integrated slabs. Stop if the relative variance grows with the cutoff, or if the only proof would force the same small defect in the abelian comparison. For an alternative that prices a local action response see [pairing-response](pairing-response.md). Raw link labels may retain the pairing. No uniform bound is established.
- Binary product transfer (2026-12-26). CHECKED, worked. For twenty independent coordinates at period 82 the mean accepted weight is below \(1/90000\) yet \(v<1/1500\). Direct diagonalization checks the trace ratio separately.
