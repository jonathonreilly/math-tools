---
name: Replacing deleted stars in the reflected Hilbert space
does: Approximate every physical vector using four slices with separated spatial stars removed.
use_when: Finite conditional kernels are explicit but a global half-space Markov property is unavailable.
kind: local-to-global
field: Lattice gauge theory
status: proved
checked: Hand check by Codex of the residual, path counts, inverse and support. No Lean replay.
source: https://doi.org/10.5281/zenodo.25655678 pp. 2–8, Thm 1.1, Lemmas 2.1–2.2 and 3.1, Prop. 2.3
found: 2026-12-26
---

## Statement

PROVED. On $\mathbb Z\times\mathbb Z^3$ take $SU(3)$ links with inverse on reversal. Let $\mu$ be gauge invariant, invariant under time reflection $\theta$ at zero and site-reflection positive on continuous gauge-invariant cylinders supported at nonnegative times. Given the complement of any finite link set $B$, require conditional density relative to probability Haar product proportional to $p_B=\prod_{p:p\cap B\ne\varnothing} w(U_p)$, counting each geometric plaquette once by shared links, $w(U)=\exp[-\beta(1-\Re\operatorname{tr}U/3)]$, $\beta>0$.

Complete these cylinders modulo nulls for $\langle A,F\rangle=E[\overline{A\circ\theta}F]$, obtaining $\mathcal H$. Choose any spatial roots with pairwise $\ell^1$ distance at least four. At all times delete their incident spatial and temporal links. The closed span of classes using retained links in $[0,3]$ equals $\mathcal H$. Without deletions $[0,1]$ suffices. At fixed roots and coupling each cylinder admits a common approximant for all such laws to any positive tolerance.

## Why it works

CHECKED. Integrate only links invisible to reflected tests, with touching squares in the nonnegative half. A conditional residual represents the same class as the error. With $\ell$ touching squares, unnormalized error at most $\eta e^{-3\beta\ell/2}$ uniformly in the exterior suffices since $w\ge e^{-3\beta/2}$. Gauge averaging preserves this bound. On finite matrix sums convolution by $w$ is invertible. For type $(p,q)$ its scalar is at least $e^{-\beta}(\beta/6)^{p+q}/(p!q!\dim(p,q))$ by taking the highest-weight term in the defining and dual character expansion. CITED inputs are compact-group orthogonality and density of finite matrix sums.

Transport along time links. Integrating penultimate spatial links $b$ below last variables $u$ leaves a kernel $H(b,z)\prod w(b_i u_i^{-1})$ with $H>0$ independent of $u$. Approximate the integrated target in $u$ first, apply inverse convolution to that polynomial and divide by $H$. Stop before integrating time-zero links.

At each relevant root divide the six spokes by a common left frame. Their adjacent-direction ratios have five independent tree coordinates on $K_{2,2,2}$. Integrating the root time link gives sixfold convolution restricted to frame invariants. Invert this between slices zero and one, dividing out the spatial and forward weights at one. This trades hidden data at zero for hidden data at one and two. For both slices integrate the twelve disjoint two-edge outer paths per star. Their Haar products are independent. Divide out retained weights, pay $(\int w)^{-7}$ per star and slice for off-tree paths, and invert the five tree convolutions in the inverse path products. The forward faces now end at three. Errors add since each new target is the preceding approximant.

## Limits

PROVED only in the reflected norm. Conditioning the reflection plane itself would invalidate the test argument. No support, path-norm or cutoff-uniform inverse estimate follows. The separate three-slice variant needs more input and is not used here.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, open. For $SU(2)$ all spins occur in powers of the defining character and $w\ge e^{-2\beta}$, so try the same reduction before testing a **physical-norm** quadratic-form contraction on the retained cylinders. Kill it if one must instead pay a uniform path norm, or if those finite-mesh vectors cannot approximate the desired continuum domain. A $U(1)$ version would also have positive Fourier coefficients. Density supplies no group-selective contraction.
- Low-energy test (2026-12-26) — ARGUED. [The cost example](omitted-star-cost.md) has little low-energy weight when its certified cost is large. [A different omission](retained-slab-trace.md) permits a quantitative trace comparison under stronger transfer assumptions.
