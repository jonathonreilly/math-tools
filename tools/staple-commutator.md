---
name: SU(2) commutator contraction with separate endpoint data
does: Bound products of tilted commutators even when each endpoint sees one entire side of the pairing.
use_when: Independent link fluctuations enter a representation in crossed order and endpoint functions can be separated.
kind: decay-and-gaps
field: Harmonic analysis and lattice gauge theory
status: conditional
checked: Codex derived the operator extension by hand, checked Haar normalization separately and checked seven scalar implications in Lean.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000201-delsarte-lp-limit/delsarte-lp-limit.pdf (§13.1, pp. 30–31, operator idea), https://hexagonmath.org/2612.05871v1 (§4.1, prior exchange idea). The SU(2) arguments are separate.
found: 2026-12-22
---

## Statement

**CHECKED by hand, conditional on the laws below.** This extends the library's mean estimate to functions of entire lists. The source paper treats scalar phase kernels. It makes no claim about this group.

Condition throughout on arbitrary exterior data \(\mathcal E\). Identify SU(2) with the unit quaternions. Draw \(2m\) independent variables \(U_i,V_i\) with laws
\[
 d\mu_\kappa(g)=Z_\kappa^{-1}\exp[-\kappa(1-\Re g)]\,dg,\qquad
 0\le\kappa\le K-4,\quad K\ge4,
\]
where \(dg\) is Haar probability and each parameter can differ. Fixed conjugations preserve these laws. Put \(W=\prod_{i=1}^m[U_i,V_i]\) in the specified order, \([u,v]=uvu^{-1}v^{-1}\). In a unitary direct sum \(\rho\) of nontrivial irreducibles, for any square-integrable vectors \(a(U_1,\ldots,U_m),b(V_1,\ldots,V_m)\),
\[
 |\mathbb E\langle a(U),\rho(W)b(V)\rangle|
 \le r^m\|a\|_2\|b\|_2,\qquad r=1-\frac{1}{75K^2}.
 \tag{1}
\]
The norms and expectation are conditional. Exterior-dependent unitaries between pairs are allowed. Each pair matrix may instead be \(\rho(vu)\), even with fixed translations and inversions of the variables. With no endpoint dependence the original commutator estimate is stronger,
\[
 \|\mathbb E\rho(W)\|\le q^m,\qquad q=1-\frac{12}{5K^2}.
 \tag{2}
\]

**CHECKED Wilson realization.** On a four-dimensional periodic box with periods at least three use Haar probability on each link and plaquette weight \(\exp(\beta\Re\operatorname{tr}U_p/2)\), \(\beta\ge0\). Select links with no two in one plaquette and fix all others. Reorienting a square if necessary gives a term \(\beta\Re(gS)\) at each selected link, with \(\Re\) on quaternions and \(S\) the sum of six three-link staples. The selected links are conditionally independent. Set \(U=gS/|S|\) when \(S\ne0\), otherwise \(U=g\). This gives the stated law with \(\kappa=\beta|S|\), \(K=4+6\beta\). For an actual product \(v C u\), move the exterior group element \(C\) through \(u\) by conjugation. This absorbs translations in (1).

## Why it works

**CHECKED.** For a central variable \(g\) write \(s(g)=\mathbb E[1-(\Re g)^2]\). Under \(\mu_\kappa\) the scalar part \(x\) has density proportional to \(e^{\kappa x}\sqrt{1-x^2}\). Integrate the derivative of \(x(1-x^2)^{3/2}e^{\kappa x}\) to obtain \(3=4s+\kappa\mathbb E[x(1-x^2)]\), hence \(s\ge3/(4+\kappa)\).

For independent central \(g,h\) of scalar parts \(x,y\), put \(A=(1-x^2)(1-y^2)\). The dot product \(z\) of their independent uniform axes is uniform on \([-1,1]\). Quaternion multiplication gives \(\cos\phi=\Re[g,h]=1-2A(1-z^2)\). Thus
\[
 \mathbb E_z\sin^2\phi=4(10A-8A^2)/15\ge 8A/15.
\]
**CITED** Schur's lemma and the symmetric-power description of SU(2) irreducibles. In dimension \(d\ge2\) the phases are \(e^{i(d-1-2j)\phi}\), \(0\le j<d\). Group them into adjacent pairs, with one triple for odd \(d\). Their respective absolute means are \(|\cos\phi|\) and \(|1-\tfrac43\sin^2\phi|\), both at most \(1-\sin^2\phi/2\). The commutator law is central, so its averaged matrix has norm at most
\[
 1-\tfrac4{15}s(g)s(h).
 \tag{3}
\]
Independence now gives (2).

**CHECKED new step.** For a single pair let \(T:L^2(\mu_\ell;H)\to L^2(\mu_\kappa;H)\) have kernel \(\rho([u,v])\). Multiply on the left by \(\rho(u^{-1})\) and on the right by \(\rho(v)\), then invert \(u\). These unitary changes give kernel \(A(u,v)=\rho(vu)\). The kernel of \(AA^*\) is \(X(uu'^{-1})\) with \(X(h)=\mathbb E_v\rho(vhv^{-1})\). Set
\(H(u')=\mathbb E_u X(uu'^{-1})^*X(uu'^{-1})\).
The triangle inequality in \(L^2(du)\), here using the tilted law, gives
\[
 \|AA^* f\|_2\le \mathbb E_{u'}\sqrt{\langle f(u'),H(u')f(u')\rangle}
 \le(\mathbb E_{u'}\|H(u')\|)^{1/2}\|f\|_2 .
\]
Consequently \(\|T\|^4\le\mathbb E_{u'}\|H(u')\|\). Bounding the norm of the mean here would be insufficient.

For **each** \(u'\) the law of \(h=uu'^{-1}\) dominates \(b(u')\mu_{2\kappa}\), where
\[
 b(u')=(Z_{2\kappa}/Z_\kappa)e^{-2\kappa(1-\Re u')},\qquad
 \mathbb E b=\frac{Z_{2\kappa}Z_{3\kappa}}{Z_\kappa^2}\ge6^{-3/2}\ge1/15 .
\]
Indeed \(|hu'-1|^2\le2|h-1|^2+2|u'-1|^2\). In the normalization integral \(t=1-\Re u\) has Haar density \(2\sqrt{t(2-t)}/\pi\). Restricting to \(0\le t\le2/c\) and changing variable to \(ct\) gives \(Z_{c\kappa}\ge c^{-3/2}Z_\kappa\) for \(c\ge1\).

On the remaining mass use \(X^*X\preceq I\). On the common part, average \(X^*X\) over \(h\sim\mu_{2\kappa}\). The integrand after expansion is the representation of \(v h^{-1}v^{-1} w h w^{-1}\) for independent \(v,w\sim\mu_\ell\). Its law is central and its character equals that of \([h^{-1},v^{-1}w]\). Now \(s(h)\ge3/(2K)\) and, by averaging the dot product and its square,
\(s(v^{-1}w)=2s(v)-4s(v)^2/3\ge2s(v)/3\ge2/K\).
Equation (3) gives
\[
 \|T\|^4\le1-\tfrac1{15}\tfrac4{15}\tfrac3{2K}\tfrac2K
 =1-\frac4{75K^2}.
\]
Use \(1-x^4\le4(1-x)\) for \(0\le x\le1\). For many pairs integrate the last \(V\) against its kernel, leaving the other variables untouched. Repeat backwards, applying the one-pair norm with spectator variables each time. This preserves matrix order and pays no dimension factor. It proves (1).

**CHECKED independently.** At Haar in dimension two, \(X(uu'^{-1})=(u\cdot u')I\) in real four-coordinates. The coordinate functions have squared norm \(1/4\) and are orthogonal. Thus \(\|T\|=1/2\). The exact Haar answer in dimension \(d\) is \(1/d\), used in [line-holonomy](line-holonomy.md). Lean checked the radial implication, angular and triple inequalities, product moment, minorization constant and final fourth-power arithmetic in Pair.lean. The integrals and operator steps are hand arguments.

## Limits

**CHECKED.** For U(1) the commutator is one. For SU(2) a trivial summand survives. Allowing the left endpoint to read both lists defeats contraction by taking \(a=\rho(W)b\) for constant \(b\). With the order \(uv\) in place of \(vu\) one can take \(a(u)=\rho(u)c,\ b(v)=\rho(v)^{-1}c\). No gain then remains. A bound on a centered row by this method requires a separate approximation estimate.

**CHECKED radial obstruction.** Reveal the scalar parts as well as the exterior, giving \(\mathcal D\). For any \(\mathcal D\)-measurable vector \(G\),
\[
 \inf_{b=b(\mathcal E)}\|G-\rho(W)b\|_2^2\ge(1-q^m)\|G\|_2^2 .
\]
At fixed radii the angular estimate bounds the mean norm by \(\prod(1-4A_i/15)\). Its conditional second moment is at most \(q^m\) by independence and the bound by one. The optimal coefficient is \(b_*=\mathbb E[\rho(W)^*G\mid\mathcal E]\). Condition first on \(\mathcal D\) and apply Cauchy–Schwarz to bound \(\|b_*\|_2^2\). For arbitrary \(G\) the distance is at least \(\sqrt{1-q^m}\|\mathbb E[G\mid\mathcal D]\|_2-\|G-\mathbb E[G\mid\mathcal D]\|_2\) by the triangle inequality.

## Tried on

- **Yang–Mills (2026-12-22), CHECKED for straight winding lines.** Pair consecutive links in traversal order \(V_i,U_i\). For \(m\ge75K^2t\) (1) saves at least a factor \(e^{-t}\). The all-spin calculation and its transfer limitation are in [line-holonomy](line-holonomy.md).
- **Yang–Mills (2026-12-22), ARGUED, worth testing on invariant rows.** In the library's return-direction test let \(G=F_X-\mathbb EF_X\) and \(Q=\|\mathbb E[G\mid\mathrm{guards}]\|_2^2\), with the guards exterior. For exterior \(b\), (2) gives \(\sqrt Q\le\|G-\rho(W)b\|_2+q^m\|b\|_2\). The best squared error is \(\|G\|_2^2-\|b_*\|_2^2\), at least \((1-q^{2m})\|G\|_2^2\) for exterior \(G\). Compare it with the library's sufficient budget \(1/(18024008\,L)\), where \(L\) is the trace of the Hilbert–Schmidt normalized half transfer. Equation (1) allows a larger class \(b=b(\mathcal E,V)\) with factor \(r^m\) and optimizer \(\mathbb E[\rho(W)^*G\mid\mathcal E,V]\). If \(G\) is already readable from \((\mathcal E,U)\), (1) forces error at least \((1-r^{2m})\|G\|_2^2\). Test this projection loss before attempting to sum sectors. No Wilson row approximation is known here.
- Yang-Mills mass gap (2026-12-29), row 2756, gpt-6.3-astra max, four sessions, author only, not checked. Worked out on the Wilson field, one trial. Calculated a Haar component of a four-packet product after retaining the action and both interleaved products. Outcome: PROVED (226)–(232). Even under the squared response the mean error is exponentially small in length divided by beta. A commutator is identically one in light. Uniformity at a prescribed rare record does not follow. Numbers in brackets are equations of the [write-up](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/astra63-toolkit-chains.md).
