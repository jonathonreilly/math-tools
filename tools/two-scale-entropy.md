---
name: Controlling all blow-up centres from one earlier slice
does: Bounds Gaussian entropy of a moving blow-up using domination before the singular time.
use_when: Only the unscaled limits can be ordered, while the blow-up must satisfy an estimate at every translated centre.
kind: multiscale
field: Mean curvature flow
status: proved
checked: CHECKED here as a conditional limit argument, with direction of both semicontinuity inequalities
source: https://mathpreprints.org/GNBQQ.BSWVH/v1.pdf §4.1, Lemma 4.1 step 3, pp. 41–42, equations (4.8)–(4.9)
found: 2026-12-26
---

## Statement

PROVED limit step, abstracted from the curved setting. Let \(X_0=(x_0,t_0)\) and \(\lambda_i\downarrow0\). Suppose nonnegative local Gaussian integrals \(G_i(X,s)\) on flows \(\mu^i\) are nondecreasing in backward time lag \(s>0\) after a vanishing-at-zero nonnegative correction included in \(G_i\). For a full-measure set of times \(t<t_0\) near \(t_0\), require weak slice convergence to a measure dominated by a reference slice \(\mu^0_t\). Require continuous nonnegative kernels supported in one common compact set at each such fixed time, converging uniformly as centres approach \(X_0\), with scalar corrections converging to the reference correction. Suppose \(G_0(X_0,s)\to\Theta_0\) as \(s\downarrow0\).

In three-dimensional spatial charts rescaled by \((\lambda_i,\lambda_i^2)\), suppose the measures with the area rescaling converge weakly on every fixed time slice to \(\nu\), and the correspondingly scaled kernels converge locally uniformly to the two-dimensional backward Gaussian. Then
\[
 \sup_{y\in\mathbf R^3,\,\tau\in\mathbf R,\,r>0}
 \int (4\pi r^2)^{-1}e^{-|z-y|^2/(4r^2)}\,d\nu_{\tau-r^2}(z)\le\Theta_0 ,
\]
where \(y\) and \(\tau\) range over all space and time with the stated convergence.

## Why it works

CHECKED. For fixed \(y,\tau,r\), move the base centre to \(X_i=(x_0+\lambda_i y,t_0+\lambda_i^2\tau)\) in coordinates. Compact cutoffs in rescaled space give the target integral \(\le\liminf_i G_i(X_i,\lambda_i^2r^2)\) by nonnegativity. Compare before taking limits to lag \(t(X_i)-t\) for a single good unscaled slice \(t\). Its limsup is \(\le G_0(X_0,t_0-t)\) by domination. Only now let good times increase to \(t_0\). The bound is independent of the chosen centre and radius.

## Limits

This is an upper entropy bound. The opposite inequality at a marked singular point needs uniform tail control. The paper uses CITED compactness, multiplicity and Euclidean density drop. I did not reprove these inputs. Support inclusion without multiplicity control is insufficient.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no present use. A scale-monotone localized trace with uniform tails and genuine measure domination would be needed. Inclusion of supports is especially uninformative for positive Wilson densities.
