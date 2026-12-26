---
name: Reading a residue while writing at a smaller scale
does: Embed an unbounded sequence of finite updates in smooth unit-time pulses whose derivatives decay faster than every inverse power.
use_when: Finite total displacement is allowed but an exact detector can resolve arbitrarily small signals.
kind: construction
field: Computable dynamics
status: proved
checked: Codex checked scale divisibility, disjoint supports and the two-derivative cost of viscosity.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Computation-under-Rapidly-Vanishing-Navier-Stokes-Forcing-September-27-2026/manuscript.pdf §3 especially scales and localized curls, §§4–5 alternative memories
found: 2026-12-26
---

## Statement

**PROVED** (addressed construction). Take computable integer lengths \(1\le L_n\le C(n+1)\) with integer \(C\ge1\), \(M_n=2^{L_n}\), uniformly computable rules \(F_n:[0,M_n)\cap\mathbb Z\to[0,M_{n+1})\cap\mathbb Z\), flags \(h_n\in\{0,1\}\) on the same domain and initial code \(k_0\). There is a smooth compactly supported-in-space incompressible velocity from rest on \(\mathbb R^3\) carrying the origin into \(x_1<-1\) iff the recursion \(k_{n+1}=F_n(k_n)\) ever flags its current code. For fixed computable \(\nu>0\), this field and its prescribed force \(U_t+U\cdot\nabla U-\nu\Delta U\) have bounded mixed derivatives after multiplication by any \((1+t)^J,\ J\ge0\).

## Why it works

Put \(s_n=C2^{(n+2)^2},\ \delta_n=2^{-s_n},\ b_n=M_{n+1}\delta_{n+1}\). Write \(y_n=\sum_{j\le n}\delta_j k_j\). Since \(s_n-s_{n-1}\ge L_n\), \(m=y_n/\delta_n\) is integral with \(m\bmod M_n=k_n\). The sum stays below one.

Load to \((-1,y_0,0)\) in one unit. On the next unit for each \(n\), at all centers \((-1,m\delta_n,0)\), \(0\le m\le1/\delta_n\), move by \((-b_n h_n(k),\delta_{n+1}F_n(k),0)\) with \(k=m\bmod M_n\). For center path \(c\) using a fixed flat smooth step, take the curl of \(\zeta((x-c)/\delta_n)\dot c\times(x-c)/2\) with a smooth unit plateau near zero supported in the sup ball of radius \(1/8\). Use scale one for loading.

**CHECKED** Since \(s_{n+1}/s_n=2^{2n+5}\), \(b_n\le\delta_n^{n+10}<\delta_n/8\). Supports stay disjoint. Normalizing the moving centers by \(\delta_n\) costs bounded time derivatives. Spatial order \(k\) therefore costs \(O(b_n\delta_n^{-k})\) in velocity and \(O(b_n\delta_n^{-k-2}+b_n^2\delta_n^{-k-1})\) in force, with no grid-size factor. The paper also keeps a donor coordinate fixed by alternating two memories or keeps the write inside one periodic selector plateau.

## Limits

A late flag can be arbitrarily small. The nonflagged path sits on the detector boundary. The table can be enormous and no uniform complexity or noise guarantee follows. I did not check all alternative decoders or uniqueness classes.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26), no useful transfer. A fixed physical smoothing of the flag destroys detection at late steps. The construction is a test for any purported finite-time decision procedure based only on rapid derivative decay.
