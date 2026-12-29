---
name: Extending complete transport from the punctured zero level
does: Upgrade transport on one punctured level to a jointly invertible ambient trivialization preserving every function value.
use_when: Uniform derivative control near a singular section fails, but complete horizontal lifts exist on a resolution or a punctured level.
kind: local-to-global
field: Topological triviality of holomorphic functions
status: proved
checked: CHECKED by Codex for compact continuation, the reverse-transport argument and the nodal Euler loss.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Topological-triviality-of-mu-constant-families-of-surface-singularities-September-24-2026/build/sections/13-lifting.tex#L11-L164 (§9, tube lifting and resolution) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Topological-triviality-of-mu-constant-families-of-surface-singularities-September-24-2026/build/sections/12-resolution.tex#L71-L121 (§8, excluding smoothing of nodes) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Topological-triviality-of-mu-constant-families-of-surface-singularities-September-24-2026/build/sections/16-continuous-gradient.tex#L23-L142 (Appendix B, continuous lifts)
found: 2026-12-26
---

## Statement

**PROVED.** Let \(G(x,u)\) be holomorphic near \(B\times D\), \(B\) a closed ball centred at zero in \(\mathbb C^n\), \(D\) a parameter disk about zero. Assume \(G(0,u)=0,\ d_xG\ne0\) off the axis \(x=0\), and transversality to \(\partial B\) of every spatial level with \(|G|<\eta\), for a common \(\eta>0\). On \(Z^*=\{G=0,\ x\ne0\}\) in this product suppose there are smooth real fields \(v_1,v_i\) tangent to the sphere boundary with \(du(v_a)=a\). For every \(u\) require complete transport along the segment from 0 to \(u\) and back by the field \(\Re(u)v_1+\Im(u)v_i\) for time one and its reverse.

Write \(T_u=\{x\in B:|G(x,u)|<\eta\}\). After shrinking the disk there are homeomorphisms \(H_u:T_0\to T_u\) fixing zero with \(H_0={\rm id}\), \(G(H_u(x),u)=G(x,0)\), and joint continuity of both directions.

## Why it works

**PROVED.** Off the axis, \((G,u)\) is a submersion even at the sphere boundary. Extend the fields subject to \(dG=0\), the prescribed base velocity and boundary tangency. Subtract a local lift, extend the remaining kernel section off the closed zero submanifold, and patch by a partition of unity. Integrate along segments. Completeness on zero was assumed. A fixed nonzero value over the segment cuts out a compact subset of the closed ball product disjoint from the axis, so continuation in both directions follows.

**CHECKED.** For \(x_j\to0,\ u_j\to u\), any nonzero subsequential limit of \(H_{u_j}(x_j)\) belongs to the zero level at \(u\). Smooth reverse transport there sends it to a nonzero limit of \(x_j\), impossible. Compactness therefore gives continuity at zero. Exchange forward and reverse to prove inverse continuity. This avoids estimating the extending field on the axis.

**PROVED.** A proper resolution of the zero family, smooth over \(D\), isomorphic off the axis and with relative normal crossing exceptional divisor, suffices. Lift tangent to each branch upstairs. Properness and uniqueness give complete transport preserving its complement. For a proper family of reduced exceptional nodal curves cut by a Cartier divisor in a smooth surface family, constant Euler number supplies the relative condition. In \(z_1z_2=a(u)\) every nonpersistent node loses one unit of Euler number, since a crossing becomes an annulus. Properness excludes new nodes elsewhere. This includes self-nodes.

## Limits

**CHECKED.** Mere continuity or vanishing velocity at the axis does not ensure uniqueness. The scalar equation \(\dot x=\sqrt{|x|}\) already permits delayed departure. In Appendix B small gradient ratio is supplemented by exclusion of finite-time endpoints in both directions. There the two flows can be used successively if completeness for combinations is unavailable. I did not check Okuma's resolution theorem, which supplies the paper's initial fibrewise resolution.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No direct use. A continuous map of configuration spaces need not preserve the Gibbs density or compare Dirichlet energies.
- **PROVED · Constant Milnor number (2026-12-26).** Worked after finite base change. Use [disk-descent](disk-descent.md) to remove that change.
