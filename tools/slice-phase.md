---
name: Transferring a modulus bound through connected slices
does: Transfer a lower bound for a constant-mode occupation to a complex vector by paying for missing volume.
use_when: The modulus is tractable and the phase is constant on connected components, but the whole domain may be disconnected.
kind: comparison
field: Hard-sphere Bose gas
status: proved
checked: Codex checked the phase inequality and a sharper bound. The probabilistic estimates for the discarded volume were not audited.
source: OpenAI math, [§2, slices and phase transfer](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Ground-state-condensation-in-the-dilute-hard-sphere-gas-September-24-2026/build/sections/setup.tex#L175-L260), [§9, filled components and clearance](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Ground-state-condensation-in-the-dilute-hard-sphere-gas-September-24-2026/build/sections/geometry.tex#L33-L141)
found: 2026-12-22
---

## Statement

**PROVED.** Let $\Psi(x,Y)$ have unit $L^2$ norm on a product of a space of volume $0<V<\infty$ and a bath with measure $dY$. Put $\Phi=|\Psi|$, $m(Y)=\int\Phi^2\,dx$, $B(f)=V^{-1}\int|\int f\,dx|^2dY$. Suppose a jointly measurable family $U_Y$ has a common phase for the nonzero values of $\Psi$ on each retained slice, almost everywhere. An empty slice is allowed. For
$$
p(Y)=1-|U_Y|/V,\qquad \delta=\int m(Y)p(Y)dY,
$$
the paper obtains $0\le B(\Phi)-B(\Psi)\le4\sqrt\delta$. **CHECKED · Refinement.** The upper bound can be replaced by $2\sqrt\delta$. In particular $B(\Phi)\ge c>0$ and $\delta\le c^2/16$ imply $B(\Psi)\ge c/2$.

## Why it works

**CHECKED.** Write $A=\int_{U_Y^c}\Phi\,dx$ and $B=\int_{U_Y}\Phi\,dx$ locally. The unnormalized loss is bounded by $(A+B)^2-(B-A)_+^2$. Cauchy–Schwarz gives $A^2/p+B^2/(1-p)\le Vm$ for $0<p<1$. If $B\ge A$, the loss is at most $4AB\le 2Vm\sqrt{p(1-p)}$. If $A>B$ and $p<1/2$, at fixed $A+B$ that quadratic cost on $A\ge B$ is minimized at equality. Thus $(A+B)^2\le 4Vmp(1-p)\le2Vm\sqrt{p(1-p)}$. For $p\ge1/2$ use the trivial bound $Vm$, and $p=0$ costs zero. Integrate $2m\sqrt p$ using the probability measure $m\,dY$.

**PROVED · Geometry supplying the premise.** In the periodic lift in three dimensions, mark every closed mesh cube touching a closed excluded ball. Group marked sites at maximum-norm distance one. Reject the bath if a component is infinite. For each finite component remove it and the finite face-connected holes in its complement. Two retained cubes can be joined through unmarked cubes. Detour from the predecessor of the first hit to the successor of the last hit of one component at a time. **CITED** The exterior boundary at maximum-norm distance one, visible by face paths to infinity, is face-connected (the lattice boundary lemma using Timár). Each detour removes hits and creates none. A finite chain of closed good cubes has positive clearance. The hard-sphere ground vector has constant phase on each allowed component by equality of the kinetic energy with that of its modulus and interior positivity there.

## Limits

**CHECKED.** It is the marginal of the bath that weights the deleted volume. No measurable choice of phases is needed. A small obstacle volume alone does not control enclosed holes. Opposite phases on two half-slices can destroy all occupation. Connectivity without phase rigidity gives no implication.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), no direct use.** Scalar ground-state positivity already removes the phase issue in a positive transfer description. For charged observables test the parallel transport around one allowed loop. Nontrivial action on the putative common line kills the phase premise.
- **ARGUED · Continuum Bose condensation with hard obstacles (2026-12-22), untested.** Test for a macroscopic trapped region under the bath marginal before trying to prove coherence there.
