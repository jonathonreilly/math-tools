---
name: Transferring a flat spiral to cyclic pursuit
does: Builds nonconvergent pursuit on a compact smooth manifold by controlling the velocity error below an exponentially small angular drift.
use_when: Decreasing energy and convergence to a critical set are being used to infer convergence to one point or orbit.
kind: counterexample
field: Riemannian geometry and dynamics
status: proved
checked: Codex derived the fixed-endpoint estimate, phase signs and obstruction modulo rotations by hand.
source: https://hexagonmath.org/pdf/2612.07569v1 §§2–6, Theorems 1–5, pp. 2–6 and §9
found: 2026-12-28
---

## Statement

PROVED. On the three-torus of period \(2\pi\) in each coordinate use \(dx^2+dy^2+a^2 dz^2\). Write \(u\) for \(x\) reduced to \([-\pi,\pi]\). Take a smooth \(0\le\chi\le1\) equal to 1 on \(|u|\le1/2\) and 0 on \(|u|\ge1/\sqrt2\). Set
\[
 a=1+\chi(u)e^{-1/u}\bigl(1+\tfrac45\sin(y-1/u)\bigr)\quad(u>0),
 \qquad a=1\quad(u\le0).
\]
The paper takes \(\chi(u)=\tau(2-4u^2)\) with a smooth transition from 0 to 1 on \([0,1]\). Flatness kills every derivative at zero, and \(1\le a\le2\).

For some integer \(N\ge3\), set \(h=2\pi/N\). There are initial points \((x_0,y_0,ih)\) for \(0\le i<N\) whose unit-speed pursuit of their cyclic successors along the unique shortest segments lasts forever. All neighbor distances stay below one global injectivity radius bound and are at least \(h\). The constant-speed polygonal loops have length at least \(2\pi\). For every \(y_*\) some subsequence converges uniformly to a vertical geodesic over \((0,y_*)\) with some fiber phase. There is no single limiting loop even up to parameter rotation.

## Why it works

PROVED. Fiber translations keep the points equally spaced. For the minimizing segment \((B,Z)\) on \([0,1]\) with both base endpoints \(b=(x,y)\), length \(L\), eliminate the cyclic coordinate,
\[
 J=h/\int_0^1 a(B)^{-2},\qquad Z'=J/a(B)^2,\qquad B''=J^2\nabla a(B)/a(B)^3 .
\]
The Dirichlet inverse of the second derivative has sup norm \(1/8\). Bounded derivatives and \(a\ge1\) make the fixed-point map for \(B-b\) contractive with constant at most \(1/2\) for small fixed \(h\). Choose \(2h\) below the injectivity bound. Then \(h\le L\le ha(b)\).

CHECKED by hand. Write \(E=e^{-1/x}\). Twice the first-iterate displacement bounds \(\|B-b\|_\infty=O(h^2E/x^2)=o(x)\). On this ball the Hessian is \(O(e^{-2/(3x)}x^{-4})=O(x^4)\), so the change in gradient is \(O(x^2E)\). Also \(J/h=1+O(x^4)\). Integrating \(B''\) against \(-(1-s)\) gives
\[
 \dot b=B'(0)/L=-(h/2)\nabla a(b)+o(E)
\]
uniformly in \(y\) at fixed \(h\). The improvement from \(o(E/x^2)\) to \(o(E)\) is essential.

Put \(\psi=y-1/x\), \(H=1+4(\sin\psi+\cos\psi)/5\). On \([5\pi/4,17\pi/12]=[A,B_*]\), \(\cos\psi<-1/4\). The endpoint values of \(H\) are \(1-4\sqrt2/5<0\) and \(1-2\sqrt6/5>0\). Thus \(\dot y\ge hE/20\) and \(x^4\dot\psi/E=-hH/2+o(1)\) points strictly inward. Start in the interior with \(y_0-B_*>1/\epsilon\) for sufficiently small \(\epsilon\). Then \(1/x=y-\psi\) keeps \(x<\epsilon\), and bounded speed prevents \(x=0\) in finite time. A bounded \(y\) would bound \(E\) below, contradicting boundedness. Hence \(y\to+\infty\) and \(x\to0\). The loops straighten by the segment estimates. Fibers over \(y=0,\pi\) stay separated by at least \(\pi\), independently of rotations.

## Limits

CITED in §9 is White's flat spiral precedent. PROVED in the prose after Theorem 4 is also \(\dot b=-\nabla_b L/2\), by fiber reflection and endpoint variation. The paper explicitly excludes this identity from its Lean claim. I did not replay the companion package or independently audit its injectivity formalization. Analyticity at \(x=0\) fails.

## Tried on

- **Yang–Mills, 2026-12-28. ARGUED · warning only.** A monotone scalar along a proposed flow need not select one limiting phase. A uniform bound on total displacement, or a gradient inequality giving it, would defeat this example. The team's subsequence strategy already allows multiple limits. This construction gives no pressure estimate.
- **Real-analytic cyclic pursuit. ARGUED · open in §9.** The example fails the first test, analyticity. In the symmetric reduction one can instead try a Łojasiewicz gradient inequality for the analytic short-segment length. A general pursuit configuration still needs a comparison of its velocity modulo rotations to the perimeter gradient.
