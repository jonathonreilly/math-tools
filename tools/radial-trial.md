---
name: Radial energy comparison with nonspherical orbitals
does: Compare cumulative charges of an atomic ground state and a neutral trial using just trial kinetic energy and the first inverse moment of the ground density.
use_when: Cheap shell modes occupy particular directions but the energy estimate needs a spherically averaged Hartree term.
kind: comparison
field: Mathematical physics
status: proved
checked: CHECKED by Codex by hand. Refill.lean checks the two-coordinate rounding identity, shell integral arithmetic and normalized loss bound.
source: https://doi.org/10.5281/zenodo.25652498 §2.1 (6), §3.2 and §5.1 Lemma 5.1, pp. 5, 6, 9. Independent comparison for enlarged trials and sharper radial error here.
found: 2026-12-26
---

## Statement

**CHECKED, separate derivation.** Use the nonrelativistic fermionic Coulomb Hamiltonian with kinetic energy $-\Delta/2$, a fixed point nucleus of integer charge $Z\ge1$ at the origin and electrons of charge $-1$, with fixed finite spin multiplicity. Suppose there is a normalized $N$-electron ground state of finite kinetic energy $T_F$, $N\ge Z$. Its spin-summed density $\rho$ has mass $N$ and $A=\int \rho(x)/|x|\,dx<\infty$. Let $\gamma$ be any one-body positive contraction of trace $Z$ and finite kinetic energy $T_\gamma$. Its spin-summed density is $\sigma$. Write $m(r),M(r)$ for the respective masses of $\rho,\sigma$ inside radius $r$. For any $d>0$,
$$
\frac12\int_0^\infty
\frac{(Z-m(r))^2-(Z-M(r))^2}{r^2}\,dr
\le T_\gamma-T_F+\frac{N}{2d}+\frac{d A^2}{4}.
$$
No spherical symmetry of the state or trial is required. If $N\le2Z$, $A\le4Z^{4/3}$ and $d=1/(4Z^{5/6})$, the last two terms sum to at most $5Z^{11/6}$. This saving applies to this comparison alone.

## Why it works

**CHECKED.** Let $C(f,g)$ be the bilinear Coulomb integral with kernel $1/|x-y|$ and $J(f)=C(f,f)/2$. Bars denote rotation averages. The form is positive on signed charges of finite absolute energy, for instance by the positive Gaussian mixture of $1/r$ from integrating $e^{-s^2r^2}$ over $s>0$. Each Gaussian kernel is positive by convolution of two Gaussians. Thus averaging cannot increase $J$. Angular integration of a unit sphere of radius $r$ gives potential $1/\max(r,t)$ at radius $t$, by integrating over the cosine of the polar angle. Since $1/\max(r,t)=\int_{\max(r,t)}^\infty u^{-2}du$, the difference between the two radial energies
$$U(f)=J(\bar f)-Z\int f(x)/|x|\,dx$$
is exactly the integral on the left. Each term is finite since the mass and inverse moment are finite. For the trial the inverse moment follows by Cauchy–Schwarz and $\|v/|x|\|_2\le2\|\nabla v\|_2$ on its occupied orbitals, the latter by integrating $\operatorname{div}(x/|x|^2)=1/|x|^2$ against $|v|^2$ and then using density.

**Lower comparison.** In every electron configuration replace each point charge by a uniform probability on a sphere of radius $d$ centered there. Call that spherical probability at the origin $\eta_d$. A pair interaction can only decrease by two applications of the angular formula. Each added self-energy is $1/(2d)$. Taking the expectation and then averaging over rotations gives an electron repulsion lower bound $J(\eta_d*\bar\rho)-N/(2d)$. For $f=\bar\rho$,
$$J(f)-J(\eta_d*f)\le C(f,f-\eta_d*f)$$
by positivity of the energy of the difference. At radii $r,t>0$ the angular mean of the kernel lost on the right is
$$
\frac1{2rt}\int_{|r-t|}^{r+t}(1-a/d)_+\,da\le\frac{d}{4rt}.
$$
Indeed the distance $a$ has density $a/(2rt)$ on that interval. Integrate to get at most $d A^2/4$. The nuclear term used here is the original unsmeared one. Hence the ground energy is at least $T_F+U(\rho)-N/(2d)-dA^2/4$.

**Upper comparison.** Average $\gamma$ over spatial rotations first. This preserves contraction, trace and kinetic energy, and gives density $\bar\sigma$. For the unbounded kinetic operator this follows by increasing bounded spectral truncations. Diagonalize the averaged operator. Round its eigenvalues in $[0,1]$ to occupations with exactly $Z$ ones, retaining their means and never increasing pair products in expectation. For two fractional values $a,b$ take $u=\min(1-a,b)$ and $v=\min(a,1-b)$. Change the pair by $(u,-u)$ or $(-v,v)$ with probabilities $v/(u+v),u/(u+v)$. Both conditional means are unchanged and the conditional product drops by $uv$. Products with untouched entries preserve their conditional means. At least one coordinate becomes integral. For a countable list always pick the first two fractional entries. Each coordinate is a bounded martingale and so converges almost surely. Two fractional limits would be impossible since only finitely many indices precede the second and at least one among that finite prefix would freeze at each subsequent step. Fatou bounds the limiting sum by $Z$ and bounded convergence coordinate by coordinate gives expectation $Z$ for that sum by Tonelli. It therefore equals $Z$ almost surely. A single fractional limit is impossible. Pair bounds pass by bounded convergence.

Take the Slater determinant on the chosen orbitals. Expanding the determinant gives the sum over unordered occupied pairs of direct minus exchange integrals. The exchange integral is nonnegative by Coulomb positivity applied to the orbital overlap density. Thus the expected repulsion is at most $J(\bar\sigma)$ by the pair bounds, dropping the nonnegative diagonal terms in the Hartree sum. The one-body terms have the prescribed means. Consequently the $Z$-electron infimum is at most $T_\gamma+U(\sigma)$. The $N$-electron infimum is no larger. Approximate any chosen finite-energy determinant by compactly supported smooth orbitals and reorthonormalize, then add $N-Z$ disjoint normalized packets of width $L$ at mutual and nuclear distances of order $L^2$ and let $L$ grow. Their kinetic costs and interactions vanish. The same inverse-square estimate in a relative coordinate controls the Coulomb terms in this approximation. Comparing the two bounds proves the claim.

## Limits

**CHECKED.** Simply averaging the density of an arbitrary determinant in its Hartree upper bound can decrease that bound without justification. Average the one-body operator before rounding. Integer neutral trace and positivity of the exchange form matter. The proof gives no improvement to any exterior field estimate involving the same discrepancy parameter. The measure, spectral, variational and martingale arguments are hand deductions. Lean checks the scalar identities only.

## Tried on

- Ionization conjecture (2026-12-26) · CHECKED. The [eighteen disjoint boxes](neutral-layer.md) give a trial contraction of trace $Z$ even after adding the occupied modes to the cutoff one-body matrix. This verifies the enlarged trial comparison in the $80Z^{6/7}$ calculation, conditional on the other cited atomic inputs. Failure of orthogonality to the retained range or trace different from $Z$ would kill that use. The conjecture remains open.
- Yang–Mills (2026-12-26) · ARGUED. No direct use seen. The signed interaction bound uses an additive Coulomb density and repulsive pair costs. A projected Wilson ensemble would need an analogue of both before the rounding argument could transfer.
