---
name: A terminal turning angle for bounding gain in a confined path
does: Convert a joint gain and curvature constraint into an endpoint estimate depending only on diameter.
use_when: Increasing the quantity carried by a curve makes turning harder and its total travel can be arbitrarily long.
kind: bound
field: Geometric control and particle dynamics
status: proved
checked: Codex derived the supporting inequality and both chord cases by hand
source: https://hexagonmath.org/pdf/2612.07695v1 §§2.2–2.3, Lemma 2.1 and proof of Theorem 2.2, pp. 4–6
found: 2026-12-26
---

## Statement

PROVED (arclength step). Let a unit-speed curve in Euclidean space on \([0,L]\) have absolutely continuous tangent \(n\), curvature \(k=|n'|\) a.e. and diameter at most \(2R\). Let \(W\ge0\) be absolutely continuous. Assume for a.e. length and all \(a\in[0,\pi/2]\), with \(C,\beta>0\),
\[
 W'\cos a+Wk\sin a\le C(\beta+\sin a).
\]
Define \(S(y)=\sin a/(\beta+\sin a)\) parametrically by \(y=\cos a/(\beta+\sin a)\). Solve \((y\sin\psi)'=S(y)\sin\psi\) with \(y(0)=0\) up to its first hit \(y(\psi_T)=1/\beta\). Then
\[
 W(L)-W(0)\le 2CR\beta/\sin\psi_T .
\]
If total turning reaches \(\psi_T\), the same upper bound applies to \(W(L)\). Here \(\pi/2<\psi_T<\pi\).

## Why it works

PROVED. The integral equation for \(y\) contracts near zero with factor \(\beta\tan(\psi/2)\). The upper bound \(y\le\tan(\psi/2)/(1+\beta)\) excludes early hitting, while the growing numerator and vanishing sine force a hit before \(\pi\). Work backward with \(\psi(s)=\psi_T-\int_s^L k\), keeping only the suffix with \(\psi\ge0\). Put \(G=y\sin\psi\). The hypothesis times \(\sin\psi/(\beta+\sin a)\) yields \((GW)'\le C\sin\psi\).

CHECKED. Project onto the tangent at \(\psi=\pi/2\) or at the retained start if already past that angle. Total turn between points bounds their tangent angle, so the projection is at least \(\sin\psi\) in either case. Integrate and use the diameter. The initial term vanishes at zero angle, otherwise \(G\le G_T\). Dividing by \(G_T=\sin\psi_T/\beta\) gives \(2CR\beta/\sin\psi_T\).

## Limits

The full family of supporting directions is needed. For the particle, \(C=qcB,\ \beta=E/(cB)\) and the constraint follows by Euclidean duality on the parallel and transverse electric fields using \(W\le p v\). Sharpness constructions were not checked.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED No direct use seen. Wilson loop holonomy does not obey an energy-dependent curvature constraint merely because the path lies in a box.
