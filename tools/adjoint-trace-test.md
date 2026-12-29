---
name: A finite adjoint test for the entire excited trace
does: Combine approximate adjoint solves on finitely many directions with a power bound on the remainder to control a periodic doubling.
use_when: A coarse positive transfer is dominated by a small operator plus a few explicit modes whose crude norm is too large.
kind: decay-and-gaps
field: Spectral theory, adapted from hydrodynamic stability
status: conditional
checked: Codex derived the min–max and adjoint test by hand and kernel-checked the scalar calibration in work/Trace.lean. The Wilson inputs are open
source: https://mathpreprints.org/RMSBK.DPWTN/v1.pdf §§8.1–8.3, (8.6)–(8.10), pp. 11–18 for the adjoint technique only. Trace test derived here
found: 2026-12-26
---

## Statement

**CHECKED conditional implication by hand.** Take a nonzero compact positive self-adjoint transfer \(T\). Fix integers \(d\ge1,\ D\ge d,\ n=\lfloor D/d\rfloor\). Choose a unit trial vector \(v\), \(a=\langle v,T^dv\rangle>0\). Compress \(T^d/a\) to \(v^\perp\), calling the result \(R\). No vacuum vector is required.

On this complement assume, in quadratic form order,
\[
 0\le R\le H+B^*B,\qquad 0\le H\le hI,\qquad
 \operatorname{Tr}H^p\le C,\quad B:v^\perp\to\mathbb C^m
\]
with \(H\) compact, \(1\le p\le n\) integral and \(B\) bounded. Let \(0\le h<q<1\). Take \(\eta\ge q\) bounding \(\|R\|\), for instance \(h+\|B\|^2\) if large enough. Find a bounded \(Z:v^\perp\to\mathbb C^m\), a real shift \(\gamma\) and numbers \(z,r\) with
\[
 \|Z\|\le z,\qquad \|B-Z(\gamma I-R)\|\le r.
\]
Test the two endpoints
\[
 h+(r+z|\gamma-x|)^2<x\qquad (x=q,\eta).
\]
Then for decreasing eigenvalues \(\lambda_i\) of \(T\), starting at \(i=0\),
\[
 \sum_{i\ge1}(\lambda_i/\lambda_0)^D
 \le m q^n + C h^{n-p}=:\delta,\quad
 0\le 2\log\operatorname{Tr}T^D-\log\operatorname{Tr}T^{2D}
 \le 2\log(1+\delta)\le2\delta
\]
with \(0^0=1\). Each norm of a map to \(\mathbb C^m\) is the square root of the largest eigenvalue of its \(m\times m\) row Gram matrix.

**One calibration.** Take \(n\ge16,\ p=4,\ m\le16,\ h=1/16,\ C\le16^8,\ \|B\|\le9/8,\ \gamma=1,\ z=1,\ r=1/8\). One can take \(\eta=3/2,\ q=1/2\). Then \(\delta\le17/65536\).

## Why it works

PROVED in the source for its inverse estimate. Solve approximate adjoint equations only for the bad functionals and use the joint residual norm. CHECKED variation here. For a unit \(R\)-eigenvector with eigenvalue \(x\), its \(B\)-image has norm at most \(r+z|\gamma-x|\). Thus \(x\le h+(r+z|\gamma-x|)^2\). Subtract \(x\) on the right. The result is convex, so strict negativity at both endpoints rules out the whole interval. In the calibration \(\|R\|\le85/64\) and the tested right hand side is \(29/64\) at either endpoint.

Write \(\rho_j,\nu_j\) for the eigenvalues of \(R,H\) starting at 1, padding by zeros. Min–max gives \((\lambda_j/\lambda_0)^d\le\rho_j\) by codimension one and \(a\le\lambda_0^d\). Also \(\rho_{m+j}\le\nu_j\) by excluding the range of \(B^*\) and the top \(j-1\) modes of \(H\). Charge the first \(m\) terms at \(q^n\) each, then sum \(\nu_j^n\le h^{n-p}\nu_j^p\). The remainder \(D-nd\) only reduces each ratio. Keep the largest term in the doubled trace for the upper bound. For the lower bound expand the square of the trace.

## Limits

CHECKED example. With \(d=1\), take \(T=1\oplus R\), \(v\) the first coordinate, \(R=\operatorname{diag}(0,1/3,1/32)\), \(H=\operatorname{diag}(0,1/16,1/32)\). Use \(B=\operatorname{diag}(9/8,9/16)\) and \(Z=\operatorname{diag}(1,27/32)\) on the first two coordinates of the complement, zero on the third. The crude majorant has norm \(81/64>1\), while the residual is \(\operatorname{diag}(1/8,0)\) with a zero third column. The second diagonal of the majorant is \(97/256>1/3\). Hence the calibration applies. The improvement comes from locating the large error along a fast direction. The cleared interval inequalities, power budget, rectangular arithmetic and selected example constants are kernel-checked in work/Trace.lean. The operator implications are hand proofs.

A small Gram residual does not certify the tail hypothesis. Arbitrarily many modes at \(h\) can be added with \(B,Z\) zero on them. Conversely testing only the lower endpoint fails if \(\|R\|\) can lie above the shift. The bound uses the actual transfer and a uniform trace estimate on \(H\), even when the lattice is refined.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED Open. On each successive rectangle with \(j=0,1,2,3\) already doubled axes, take \(T\) along the next axis and \(d=\lfloor D/16\rfloor\), \(D\ge16\). Four log defects have weights \(8,4,2,1\), so the calibration gives at most \(30\cdot17/65536<1/100\). First try residuals on winding loop and neutral plaquette modes in the same transverse box. A unit vector in \(\ker B\) with \(\langle u,Ru\rangle>1/16\) kills the proposed split immediately. A collection forcing \(\operatorname{Tr} H^4>16^8\) kills the multiplicity estimate. The nonabelian work would be to establish both estimates with a physical slab thickness uniformly along one admissible family. No such bound is known from this test alone.
