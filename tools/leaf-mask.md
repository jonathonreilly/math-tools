---
name: Masking unbounded leaves in dual certificates
does: Repair one common cut normal without paying the most adverse residual on leaves that have finite bounds.
use_when: Tree branches give different finite endpoints for the same variable and residuals are enclosed by intervals.
kind: computation-to-proof
field: Mixed integer optimization
status: proved
checked: Codex checked the interval implication and split algebra by hand. No binary64 implementation audit.
source: https://doi.org/10.5281/zenodo.25654217 (pp. 5–7, Thm. 1 and equations (3)–(5), p. 12 Prop. 1)
found: 2026-12-26
---

## Statement

PROVED. A finite nonempty collection of leaves covers a target set. On leaf \(t\) let \(A_tx\ge b_t\) be valid rows with finite right sides (flip upper rows), \(\ell^t\le x\le u^t\) valid possibly infinite bounds and \(y_t\ge0\). Enclose \(a-A_t^\top y_t\) componentwise in \([l^t,h^t]\). A shared change \(\delta_j\) to \(a_j\) makes every **translated interval** sign-safe exactly when
\[
 \max_{t:u_j^t=\infty}(-l_j^t)\le\delta_j\le
 \min_{t:\ell_j^t=-\infty}(-h_j^t)
\]
with absent restrictions omitted. The paper uses the one-sided case and moves only as needed from zero. Re-enclose at the actual stored normal \(a'\) and reject if any required sign fails. With the new intervals \(I^t_j\), a safe inequality is
\[
 (a')^\top x\ge\min_t\left(b_t^\top y_t+
 \sum_j\inf_{r\in I^t_j,\ z\in[\ell^t_j,u^t_j]} rz\right).
\]
Use outward bounds and zero times infinity interpreted by the infimum over finite \(z\).

## Why it works

CHECKED. Decompose the linear form into weighted rows and residual. Only an infinite endpoint can turn an arbitrarily small wrong sign into unbounded loss. A finite leaf with residual −10 and \(u=2\) may cost 20 but cannot force a shift of 10 on another leaf with \(u=\infty\) and residual \(-10^{-8}\).

PROVED implementation idea for a split. In coordinates \(z_j\ge0\) measured from active bounds, write the integer split expression as \(k+f-\sum r_jz_j\), \(k\) integral, \(0<f<1\). Subtract an integer from each eligible tableau coefficient to put its remainder in \((f-1,f]\), adjusting the split by integer variables with integral endpoints. On the two leaves the rows give coefficients \(r_j/f\) and \(-r_j/(1-f)\), each with right side 1. Their coordinatewise maximum works on both. Undo the bound changes and slack substitutions before recertifying.

PROVED common multiplier rule. In exact arithmetic write each leaf certificate of \(a^\top x\ge\beta_t\) as a nonnegative combination of its rows, including finite variable bounds for the positive and negative residuals. On rows valid with identical right sides at the root and all leaves, take the componentwise minimum of the multipliers. If these common terms sum to \(g^\top x\ge\kappa\), then
\[
 (a-g)^\top x\ge\min_t\beta_t-\kappa
\]
is valid on the convex hull of the leaves. The remaining multipliers are nonnegative on every leaf. Adding back the root rows recovers the tree bound throughout the root relaxation. Using a tightened branch bound as a common row without ensuring root validity invalidates this dominance proof.

## Limits

ARGUED. A cut for a changed objective needs a separate correction to bound the original objective. A free variable needs an exact zero. Rounding and summation hypotheses in Appendix A matter. No solver performance claim is used.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. Could validate an auxiliary finite polyhedral relaxation only. Reject a certificate that shifts the pressure functional without a uniform correction. No direct gap use.
