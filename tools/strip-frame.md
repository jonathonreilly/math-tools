---
name: The scale at which two thin Wilson loops resolve a relative rotation
does: Match an upper bound from positive transfer with a lower bound from spreading a rotation along each strip.
use_when: Gauge projection can erase a direction and the conditioning of a trace coordinate system matters as the coupling grows.
kind: comparison
field: Lattice gauge theory and matrix analysis
status: claimed
checked: CHECKED by hand on periodic SU(2) Wilson cubes. Lean checks the determinant, counts and scalar convexity identity.
source: Local follow-up to https://arxiv.org/pdf/2612.36305v1#page=25 pp. 25–32 on invisible directions and ordered variations. Uses the rotation proof in commutator-tail.md.
found: 2026-12-28
---

## Statement

**CHECKED by hand, separate from the paper.** On the periodic four-cube of side $D\ge3$ take normalized SU(2) Haar links with density proportional to $\exp[-\beta\sum_p(1-\operatorname{Re}U_p)]$. Use unit quaternions, so $\operatorname{Re}$ is half the matrix trace. Let $\beta\ge1$, $V=D^4\ge\log\beta$. Let $H,G$ traverse the boundaries of $n\times1$ and $m\times1$ coordinate rectangles based at the same vertex, in planes $(1,2)$ and $(3,4)$ respectively, $1\le n,m<D$. For another based holonomy $X$ the four simultaneous-conjugation invariants
$$\operatorname{Re}X,\quad\operatorname{Re}(HX),\quad\operatorname{Re}(GX),\quad\operatorname{Re}(HGX)$$
are linear functions of the four real coordinates of $X$ in any common frame. With $H,G$ held fixed the absolute determinant is $D_*=|\operatorname{Im}H\times\operatorname{Im}G|^2$. Put $t_j=\min(1,j/\beta)$ and $a=t_n t_m$. Then
$$\Pr(D_*\le u)\le32u/a\quad(u\ge0),\qquad
\frac{2}{3\sqrt{32}}\sqrt a\le E\sqrt{D_*}\le 2C_0\sqrt a,$$
where one may use
$$c=8/(3\pi^3),\qquad d=\frac2\pi\int_0^\infty y^2e^{-y^2/\pi^2}\,dy,\qquad
C_0=(54+4\log(1/c)+3\log d)/3.$$
Thus both lengths of order at least $\beta$ suffice for a uniform lower-tail estimate. If either length is $o(\beta)$ the determinant tends to zero in probability. These are statements about the specified raw trace coordinates.

## Why it works

**CHECKED · Lower estimate.** After removing the first coordinate, the three rows are, up to signs, $h=\operatorname{Im}H$, $g=\operatorname{Im}G$ and $(\operatorname{Re}H)g+(\operatorname{Re}G)h+h\times g$. This gives the determinant. In each rectangle select one long side. No plaquette contains two links of the same side. The [rotation estimate](commutator-tail.md) gives the tail with $2(1+3\beta/n)(1+3\beta/m)\le32/a$. Integrating against the law of a uniform variable on $[0,a/32]$ gives the lower mean.

**CHECKED · Obtain the energy bound without losing a factor of $\log\beta$.** Write $F(\beta)=-\log Z(\beta)$ for the normalized action above. Fix links on a spanning tree to identity. In coordinates $0,\ldots,D-1$, the tree consists of the nonwrapping links in direction $j$ with all earlier coordinates zero. Every nonzero vertex has the unique parent obtained by decrementing its first nonzero coordinate. Integrating the tree links costs one because, conditional on them, the gauge transformation setting them to identity preserves Haar on the other links and preserves the action.

There are $3V+1$ links left. Keep four free, one wrapping link in each direction at zero transverse coordinates. Pair **each other link** with a different plaquette in the following order.

1. Process nonwrapping links by increasing direction $j$, then increasing sum of earlier coordinates. If $x_i>0$ for some $i<j$, use the $(i,j)$ face based at $x-e_i$ to determine the $j$ link at $x$. It uses two already known $i$ links and a $j$ link one step earlier.
2. Process wrapping $j$ links by increasing transverse sum. Use the same face rule with any transverse $i$ with $x_i>0$. Both $i$ links are nonwrapping. The preceding wrapping $j$ link is already available.

Each chosen plaquette is a translate of its new variable or its inverse, with the other arguments earlier. Changing to the $3V-3$ face variables preserves product Haar by successive integration. Discard all other action terms for an upper bound on $Z(\beta/2)$. A single retained integral is at most $d\beta^{-3/2}$ by $\sin\theta\le\theta$, $1-\cos\theta\ge2\theta^2/\pi^2$ on $[0,\pi]$ and Haar angle density $2\sin^2\theta/\pi$.

For a lower bound on $Z(\beta)$ restrict every nontree link to angle $\le\beta^{-1/2}$. Each ball has mass at least $c\beta^{-3/2}$ by $\sin\theta\ge 2\theta/\pi$ on $[0,1]$. Every plaquette has chord length at most $4/\sqrt\beta$. Thus
$$Z(\beta)\ge e^{-48V}(c\beta^{-3/2})^{3V+1},\qquad
Z(\beta/2)\le(d\beta^{-3/2})^{3V-3}.$$
The unmatched log cost is just $6\log\beta$. By symmetry and $F''=-\mathrm{Var}(\sum_p(1-\operatorname{Re}U_p))$, the mean plaquette energy satisfies
$$e_\beta=F'(\beta)/(6V)\le\frac{F(\beta)-F(\beta/2)}{3\beta V}\le C_0/\beta.$$

**CHECKED · A strip costs length times energy.** Write $W(j)$ for the expected scalar part of a $j\times1$ loop, $W(0)=1$. Take its long direction as time. For spatial link configurations $x,y$ and spatial plaquette weight $w$, form
$$T(x,y)=\sqrt{w(x)w(y)}\prod_e \exp[-\beta(1-x_e\cdot y_e)].$$
This compact positive operator is Hilbert–Schmidt. The exponential series in the real dot product is a sum of Gram kernels with nonnegative coefficients. The spatial gauge group acts by $(g.y)_{ab}=g_a y_{ab} g_b^{-1}$, preserving $T$ under simultaneous action.

Let $K$ be $T$ followed by gauge averaging on scalar functions. On matrix functions with normalized Hilbert–Schmidt fiber norm, let $K'$ be componentwise $T$ followed by averaging the unitary action $B(y)\mapsto g_a B(g^{-1}.y)g_b^{-1}$ at the endpoints $a,b$ of the unit edge. Both averages are orthogonal projections commuting with $T$, so both operators are positive. For $Jf(x)=x_{ab} f(x)$,
$$W(j)=\frac{\operatorname{Tr}(K^{D-j}J^*(K')^j J)}{\operatorname{Tr}K^D}.$$
Indeed the scalar kernel integrates $T(x,g.y)$ over the temporal links $g$. The matrix kernel also transports a matrix by $g_a$ on the left and $g_b^{-1}$ on the right. The $j$ transports between the two edge insertions give precisely the rectangle after taking normalized trace. The spatial weights multiply once per slice. Cycle integrals follow by pairing Hilbert–Schmidt factors, and $J^*J=I$ handles zero.

In eigenbases the numerator is a sum of $\lambda^{D-j}\mu^j$ with nonnegative weights $|\langle\psi_\mu,J\phi_\lambda\rangle|^2$. Each term is convex in the integer $j$ by the square $(\lambda-\mu)^2$, including zero eigenvalues with zeroth power one. Thus $1-W(j)\le j(1-W(1))=je_\beta$. Consequently $E|\operatorname{Im}H|^2\le\min(1,2ne_\beta)\le 2C_0t_n$, and likewise for $G$. Cauchy–Schwarz proves the upper mean without independence.

## Limits

**CHECKED scope.** [FrameScale.lean](../work/2026-12-23/b10/FrameScale.lean) checks the integer determinant, tree and face counts and convexity algebra. The change of variables, transfer representation and inequalities over real measures are hand arguments, using the CITED spectral theorem for compact self-adjoint operators. The estimate allows the four raw coordinates to be ill-conditioned on rare events. Inverting an entire determinant in expectation would need more than a linear small-ball bound. Passing to normalized axes changes the conditioning question.

## Tried on

- Yang–Mills (2026-12-28). CHECKED · The last conjugation in [the ordered angle model](word-chart.md) is lost by the trace of the moving loop alone. The two reference loops above let the four traces distinguish every change of that loop while the references are fixed. The scale test rejects elementary anchors and permits lengths comparable to $\beta$ for this purpose. On U(1) the determinant is zero. ARGUED · First test whether the references really stay fixed in the proposed variation and whether the compared law still has the required private links. No estimate of a Wilson transfer trace follows from resolving one rotation.
