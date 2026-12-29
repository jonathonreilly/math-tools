---
name: Factorial cost of observing an omitted lattice star
does: Construct physical unit vectors with arbitrarily expensive preimages under partial observation.
use_when: A density argument needs a bounded lift in the original probability norm.
kind: counterexample
field: Lattice gauge theory
status: proved
checked: Codex checked both Jensen steps, the interpolation constant and the SU(2) cutoff by hand. Spectral application is a separate hand argument.
source: https://doi.org/10.5281/zenodo.25655678 Thm 1.2 on p. 3 and §4 pp. 8–9
found: 2026-12-26
---

## Statement

PROVED. On $\mathbb Z\times\mathbb Z^3$ use a gauge- and time-reflection-invariant $SU(3)$ Gibbs law with Wilson plaquette weight $w(U)=e^{-\beta(1-\Re\operatorname{tr}U/3)}$, $\beta>0$, probability Haar reference and site reflection positivity. Write $[g]$ for the class of a nonnegative-time gauge-invariant cylinder in the completion for $\|[g]\|^2=E[\overline{g\circ\theta}g]$ at reflection plane zero. Extend by path $L^2$ continuity. Delete incident spatial and temporal links at every time at roots mutually at spatial $\ell^1$ distance at least four.

For any $k\ge1$ selected roots, $1\le m\le3$ integral and integer $n\ge1$, there is a time-zero local $f$ of unit physical norm such that every $g$ in the path $L^2$ closure of retained gauge-invariant future cylinders with $\|[g]-[f]\|\le\epsilon<1$ satisfies
$$
\|g\|_2\ge (1-\epsilon)e^{-12\beta k}
\left(\frac{n!}{2(3\beta/4)^n}\right)^{2mk}.
$$

## Why it works

CHECKED. At each star take the first $m$ pairs $(+1,+2),(-1,+3),(-2,-3)$. Multiply characters of type $(n,0)$ on their plaquettes to form $X$. Divide by the product $V$ of **all** $12k$ incident spatial weights, then normalize $F=X/V$ to get $f$. Condition on everything except these stars' time-zero spokes and adjacent root time links. The density is $VW/Z$ with $W$ the $12k$ temporal weights. Relative to omitted Haar, $\int |X|^2=1$ by disjointness. Both Haar and its $|X|^2$ tilt give mean action one per face by center symmetry. Jensen gives $Z\ge e^{-24\beta k}$ and $\int |X|^2W/V\ge1$.

In the first moment $V$ cancels. With time links fixed each used spoke has two weights $e^{-2\beta+t}$, $-\beta\le t\le2\beta$. Degree $n-1$ interpolation at Chebyshev zeros costs at most $r_n=2(3\beta/4)^n/n!$ since the monic nodal norm is $2^{1-n}(3\beta/2)^n$. CITED tensor rules increase highest-weight sum by at most one per factor. Orthogonality thus kills every term except the product of $2mk$ errors. The conditional mean divided by conditional RMS is at most $r_n^{2mk}/\sqrt Z$. Square and integrate, then pair with $g$ using that reflection fixes $f$.

## Limits

PROVED for path cost even with unlimited retained future. At fixed $n$ growing $\beta$ can make the bound useless. The theorem assumes neither a time-stationary law nor a spectral restriction.

## Tried on

- Yang–Mills (2026-12-26) — CHECKED by hand, the same test defeats an unrestricted $SU(2)$ path-norm lift. Use $\operatorname{Sym}^n$ of the doublet and $w=e^{-\beta(1-\operatorname{tr}U/2)}$. The center sign still fixes $|X|^2$, the two-weight interval becomes $[-2\beta,2\beta]$, and fewer than $n$ doublets cannot reach spin $n/2$. Thus replace $3\beta/4$ by $\beta$ throughout. At any fixed $\beta$ let $n$ grow.
- Low energies (2026-12-26) — ARGUED, failed as a uniform obstruction for these witnesses. Suppose time translations are stationary with positive self-adjoint contraction $T$ realizing time correlations. Put $\delta=e^{12\beta k}r_n^{2mk}$ for the appropriate group. The conditioning above leaves the **entire next spatial slice** measurable. Pair its translate $f_1$ with $f$ to get $\langle[f],T[f]\rangle\le\delta$. Thus $\|1_{[e^{-aE},1]}(T)[f]\|^2\le e^{aE}\delta$ at lattice spacing $a>0$. Whenever the certified cost diverges at fixed tolerance the witness loses its fixed-energy weight. This leaves open the cost on other vectors. See [the transfer argument](../work/yang-mills.md).
