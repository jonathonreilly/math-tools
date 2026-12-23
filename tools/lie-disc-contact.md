---
name: Contact doubling along flat discs of the Lie norm
does: Converts transverse error of order k into normal contact of order at least 2k on a holomorphic arc.
use_when: A complexified polynomial constraint has null directions at a minimum, possibly on a singular variety.
kind: rigidity
field: Nonlinear elliptic equations
status: proved
checked: Codex differentiated the exhaustion, checked the flat disc and tested sharpness with an explicit arc.
source: https://arxiv.org/pdf/2612.33686 §2 pp. 5–8 Lemmas 2.3 and 2.6, application in Proposition 2.17 pp. 8–14
found: 2026-12-22
---

## Statement

PROVED — Use the complex **bilinear** dot product. Put \(r=w\cdot\bar w,\ Q=w\cdot w,\ L=\sqrt{r^2-|Q|^2},\ \rho=r+L\). Suppose \(x\) minimizes \(\rho\) on an arbitrary subset \(E\subset\mathbb C^n\) and is not a complex multiple of a real vector. Let \(\eta=(\rho\bar x-\bar Qx)/L\) at \(x\). If \(\gamma\) is a holomorphic germ into \(E\) through \(x\), \(\lambda\) holomorphic with \(\lambda(0)=0\), \(k\ge1\) integral, then
\[
\gamma(s)-x=\lambda(s)\eta+O(s^k)\quad\Longrightarrow\quad
\eta\cdot(\gamma(s)-x)=O(s^{2k}).
\]

## Why it works

CHECKED — Differentiation gives \(d\rho(h)=2\Re(\eta\cdot h)\). The identity \(\rho^2+|Q|^2=2r\rho\) gives \(\eta^2=\eta\cdot\eta=0\) and \(x=\bar\eta/2+Q\eta/(2\rho)\). On \(w=\bar\eta/2+t\eta,\ |t|<1/2\), we have \(r=|\eta|^2(1/4+|t|^2)\), \(L=|\eta|^2(1/4-|t|^2)\). Both \(\rho\) and its differential are constant. Taylor expand at the moving point \(x+\lambda\eta\). Minimality bounds the real part of the claimed scalar below by \(-C|s|^{2k}\). A lower nonzero term would violate this along a ray.

PROVED application — For homogeneous real \(u\), \(g=\nabla u,\ G=g\cdot g,\ q=g^T D^2u\,g=KG\), the complex gradient flow preserves \(u=1,G=0\) since the derivatives are \(G,2KG\). At a hypothetical minimum a ramified arc in a three-dimensional slice and its flow variation (independent normals), or a graph tangency identity (parallel normals), contradict contact. I checked the flow identity, not every coefficient in these two cases.

## Limits

CHECKED sharpness — Take null \(x=(1,i,0)\), \(\eta=2\bar x\), \(\gamma=x+s^k e_3+c s^{2k}x\), \(0<c<1/4\). Here \(Q=s^{2k}\), so \(\rho=4+2|s|^{2k}+8c\Re s^{2k}+O(|s|^{4k})\). The image germ has a minimum there and the scalar order is exactly \(2k\). At \(L=0\) the differential formula breaks down.

## Tried on

- Yang–Mills (2026-12-22) — No immediate use. A complex Wilson saddle would need a preserved analytic constraint and a minimum off the real cone. The estimate controls order of vanishing, with no uniform prefactor.
- Unique continuation for p-harmonic functions (2026-12-22) — Relevant to finite leading jets. A function flat to infinite order supplies no first jet, so that case remains open to this approach.
