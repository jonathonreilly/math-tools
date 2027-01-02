---
name: Averaging local Sobolev constants by coupled shrinking balls
does: Converts center-dependent Sobolev inequalities into a sharp bound involving the masses of radius-R balls.
use_when: Fixed cutoffs lose a constant because different centers see very different local masses.
kind: local-to-global
field: Metric geometry
status: proved
checked: Codex checked the signed derivative identity, its endpoint terms and the transition layer error
source: https://arxiv.org/pdf/2612.36922v1 Theorem 2.1 and §3.3, (3.5)–(3.8), pp. 7–8, 15–21
found: 2026-12-28
---

## Statement

PROVED. On a closed connected Riemannian manifold take a Borel probability \(\mu\), a finite nonnegative Borel measure \(\nu\), \(R>0,\ p,q>1,\ 1/p+1/q=1\). Let \(b\ge0\) be Borel. If \(b(x)\|f\|_{L^p(\mu)}\le\int|\nabla f|\,d\nu\) for each \(x\in\operatorname{supp}\mu\) and every \(C^1\) function compactly supported in \(B(x,R)\), then
\[
 R\int b\,d\mu\le q\int\mu(B(y,R))^{1/q}\,d\nu(y).
\]

## Why it works

Take a smooth symmetric approximation \(d\le D\le d+\epsilon\) to distance, separately 1-Lipschitz (Lemma 3.1), and a smooth nondecreasing cutoff \(K\) from 0 to 1 over \([\epsilon,2\epsilon]\). Start \(r_x=R/2\), set \(P_{xy}=K(r_x+r_y-D(x,y))\), \(v_x^p=\epsilon+\int P_{xy}d\mu(y)\), and evolve \(\dot r_x=-v_x^2\). At \(r_x-r_z\ge d(x,z)\) one has \(v_x\ge v_z\), preserving the spatial Lipschitz bound. The test \(2v_xP_{xy}\) in \(y\) is supported in the ball and vanishes once \(r_x\le0\).

CHECKED. With \(w=\nabla r_y,\ e=\nabla_yD\), use \(|w-e|^2\le1+2\langle w,w-e\rangle\) and weighted AM–GM. Since \(-\dot P=K'(v_x^2+v_y^2)\), symmetry gives
\[
 \int 2v_x|\nabla_yP_{xy}|\,d\mu(x)
 \le -q\partial_t(v_y^{p-1})-\tfrac p2 v_y^{p-1}\partial_t|\nabla r_y|^2 .
\]
The second term integrates to a nonpositive number since gradients start at zero and \(v_y\) decreases. The first costs at most \(q\mu(B(y,R))^{1/q}\) after subtracting the terminal floor.

For \(N_x=\|P_{x\cdot}\|_p\) and \(T\) the first zero time of \(r_x\), \(\int_0^T2v_x^2dt=R\). Each pair crosses the transition once at speed at least \(v_x^2\), giving \(\int_0^T v_x^2(v_x^p-N_x^p)dt\le\epsilon(R/2+1)\). Until \(r_x=a>0\), \(v_x^p\ge\mu(B(x,a/4))>0\) for small \(\epsilon\). The last interval costs at most \(2a\). Thus the time integral of the test norm tends to \(R\). Integrate the hypothesis, then use Fatou.

## Limits

The signed correction cannot be discarded pointwise. I did not rebuild the distance smoothing lemma. The conclusion controls an average of local constants from above. It supplies no lower bound on a Poincaré constant.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED. No gap implication. A finite-dimensional link manifold admits the construction, but even for uniform Haar it bounds the wrong side of the functional inequality. A proposed direct spectral transfer fails this direction test.
- Optimal systolic ratio of the three-torus (2026-12-28) · ARGUED. The question on p. 3 asks whether the flat optimum is sharp. At half the systole on a flat torus the ball has exactly Euclidean volume. Any proposed strict gain in the average ball bound alone already fails there. An improvement would have to measure the volume outside those balls or use more information. Open here.
