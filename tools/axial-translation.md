---
name: Reducing translation bounds by spin and axial weight
does: Certify quadratic translations for a stack of compatible fields using small matrices on two different symmetry decompositions.
use_when: Constitutive laws have full rotation symmetry but each Fourier constraint fixes a direction.
kind: comparison
field: Elasticity and homogenization
status: proved
checked: I checked the representation multiplicities and the Fourier test, not the optimized curves.
source: https://arxiv.org/pdf/2612.35862v1 PDF pp. 2–4, (5)–(17) and supplement (65)–(70)
found: 2026-12-26
---

## Statement

**PROVED** with the classical translation inequality **CITED**. On a periodic three-dimensional cell stack six symmetric tensor fields as \(F\in W=\mathrm{Sym}^2\mathbb R^3\otimes\mathrm{Sym}^2\mathbb R^3\), the second factor indexing loads. For every nonzero frequency \(k\), require every load to lie in the complexified strain space \(\{\mathrm{sym}(k\otimes u)\}\), or every load in the stress space \(\{S:Sk=0\}\). Denote the stacked space at \(k\) by \(E_k\). Take isotropic self-adjoint phase tensors \(L_i=l_i\otimes I\), with phase at \(x\) specified by \(L(x)\). For a constant isotropic self-adjoint \(T\), test

1. \(L_i-T\succeq0\) in every phase.
2. \(\langle F,TF\rangle_{\rm cell}\ge\bar F\cdot T\bar F\) for every admissible square-integrable field, with normalized cell mean \(\bar F\).

The first test reduces to one matrix per spin with sizes \(2,1,3,1,1\). The second is equivalent to positivity of the **compression** of \(T\) to \(E_{e_3}\) separately on each nonnegative axial weight, of sizes at most four. For prescribed mean \(F_0\), the effective minimum of \(\langle F,L F\rangle_{\rm cell}\) is then at least
\[
 F_0\cdot T F_0+
 F_0\cdot\big(\overline{(L-T)^{-1}}\big)^{-1}F_0
\]
when the differences are positive definite. For semidefinite differences use the limit of the second term with \(\epsilon I\) added inside \(L-T\).

## Why it works

**CHECKED.** The representation is \((V_0\oplus V_2)^{\otimes2}\), hence \(2V_0\oplus V_1\oplus3V_2\oplus V_3\oplus V_4\). Symmetric multiplicity matrices cost 12 numbers. Parseval reduces condition 2 to a single wave at a time. Rotate its direction to the third axis. The strain factor has weights \(0,\pm1\), the stress factor \(0,\pm2\), and the load factor \(0,0,\pm1,\pm2\). Add weights to obtain the stated maximum and use conjugacy for negative weights. After subtracting \(T\), dropping all constraints except the mean gives the harmonic bound by minimizing a quadratic form. For the semidefinite limit use any fixed admissible field before taking \(\epsilon\downarrow0\).

## Limits

**ARGUED.** The direction reduction needs rotation covariance of the full symbol family. A cubic lattice has fewer spatial symmetries. Guessing ranks or fitting a rational boundary gives no positivity certificate.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26), open for a local estimate.** Stack several gauge-invariant probes and retain off-diagonal terms in a quadratic correction. First split under the actual stabilizer of a lattice momentum and the color action. Compare an axis and a diagonal momentum. If the bound only uses the linearized curl, the U(1) control survives and the proposed gap mechanism fails.
- **ARGUED · Elastic G-closure (2026-12-26).** The source gives outer bounds. Test sharpness against realizable microstructures in the same loading directions.
