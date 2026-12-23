---
name: Localized data for a weighted monodromy equation
does: Cancel all slow modes of a forced recurrence by a fixed finite set of admissible initial perturbations.
use_when: The one-period operator is contracting modulo compact errors but its unstable vectors are inadmissible data.
kind: multiscale
field: Evolution equations
status: proved
checked: Codex reindexed both geometric sums and checked the dense-subspace lift and a resonance example.
source: https://github.com/tristanbuckmaster/navier-stokes/blob/main/paper/finite-time-blow-up-navier-stokes.pdf Proposition 4.3 and Lemmas 4.4–4.6, pp. 18–21
found: 2026-12-22
---

## Statement

**PROVED** (discrete part). Let $M$ be bounded on a complex Banach space $X$ with essential spectral radius below 1, $D\subset X$ a dense linear subspace. Choose $r_{\rm ess}(M)<\theta<1$ with no spectrum on the circle. Let $P$ project spectrally outside it, $U=M|_{PX}$, and
$$A=\sum_{j\ge0}\theta^{-j}\|M^j(I-P)\|,\qquad B=\sum_{j\ge1}\theta^j\|U^{-j}P\|.$$
Both are finite. There exists a finite-dimensional $E\subset D$ with $J=(P|_E)^{-1}:PX\to E$. For $\|f_n\|\le F\theta^n$, $n\ge0$, independent of the initial datum, a unique $x_0\in E$ makes $x_{n+1}=Mx_n+f_n$ satisfy
$$\sup_n\theta^{-n}\|x_n\|\le(F/\theta)(A+B+A\|J\|B).$$
For real data use complexification and the conjugation-invariant projection.

## Why it works

**CHECKED** The range outside the circle is finite dimensional. Hence $PD$ is closed and dense there. Lift a basis to $D$. The spectral radius formula gives summability on both restrictions. Choose
$$x_0=-J\sum_{m\ge0}U^{-m-1}P f_m.$$
Then $Px_n=-\sum_{m\ge n}U^{n-1-m}Pf_m$, costing $B F\theta^{n-1}$. The other component is $M^n(I-P)x_0+\sum_{m<n}M^{n-1-m}(I-P)f_m$. Bounding these two terms gives the stated constant. For uniqueness apply $U^{-n}$ to the difference in projected solutions.

**PROVED** For the profile, rescaled heat flow contracts by $e^{-S/4}$ in homogeneous $H^1$. The Duhamel perturbation is compact by spatial decay and integrable time singularity. This permits smooth compactly supported solenoidal lifts even if spectral vectors have tails.

## Limits

At M = θ and forcing θⁿ the response contains nθⁿ⁻¹. Finite rank at each cutoff gives no common bound on the projection or lift. The paper separately treats the nonlinear and large-torus errors.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED. A test for a proposed scale recursion, not yet an application. Count slow directions and estimate the inverse lift from permitted bare parameters uniformly along the cutoff sequence. If an extra observable must be tuned or the scale map is nonautonomous with no uniform splitting, this form fails.
- Euler blow-up with localized data (2026-12-22) — ARGUED. Check essential radius first. Heat smoothing was important here.
