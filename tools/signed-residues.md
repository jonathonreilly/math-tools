---
name: Matching local value laws with a truncated signed divisor sum
does: Prescribe low-conductor Fourier coefficients of polynomial values using only short-period corrections to argument weights.
use_when: The forbidden support is known but its natural distribution differs from the one forced by a tuple construction.
kind: comparison
field: Analytic number theory
status: proved
checked: Codex checked the unit counts, higher-power cancellation and exact divisor expansion, not the zero-free input or arc bounds.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Power-Saving-for-Polynomial-Differences-at-Prime-Arguments-October-5-2026/prime-argument-polynomial-differences.pdf (§6, weights and comparison, prime input in §5) https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Power-Saving-for-Polynomial-Differences-at-Prime-Arguments-October-5-2026/build/sections/kernel.tex#L93-L198
found: 2026-12-28
---

## Statement

PROVED local statement. Let \(F\in\mathbb Z[x]\), \(T(x)=r+lx,\ l\ge1,(r,l)=1\). Average arguments modulo each modulus over classes with \((T(x),b)=1\), or over all classes in the unrestricted version. Let \(D\ge1,H\ge1\), \(D\) integral. For each prime \(p\le H,\ p\nmid D\) prescribe a probability \(\pi_p\) on residues \(y\) attained at an allowed \(x_y\bmod p\) with \(F'(x_y)\ne0\bmod p\). Use one such representative per \(y\). With \(n_p\) the number of allowed classes, let \(\psi_p(x_y)=n_p\pi_p(y)\), zero elsewhere, \(B_p=\psi_p-1\). Set
\[
 W_H(x)=\sum_{\substack{u\le H\ \mathrm{squarefree}\\\gcd(u,D)=1}}\prod_{p\mid u} B_p(x).
\]
For any rational \(\xi\) of denominator \(q\le H\) coprime to \(D\), the allowed-class mean of \(W_H(x)e^{2\pi i\xi F(x)}\) over a common period is zero if \(q\) is nonsquarefree. Otherwise it is
\(\prod_{p\mid q}\sum_y\pi_p(y)e^{2\pi i\xi_p y}\), with \(\xi=\sum_{p\mid q}\xi_p\bmod1\) the prime parts. The empty product is one.

## Why it works

CHECKED. There are \(b\prod_{p\mid b,\,p\nmid l}(1-1/p)=\varphi(lb)/\varphi(l)\) allowed classes in the prime case. Measures factor and lift uniformly. A prime outside \(q\) in a summand kills its mean. All divisors of \(\operatorname{rad}q\) survive the cutoff, restoring \(\prod_{p\mid q}\psi_p\). At conductor \(p^a,\ a>1\), regularity makes higher value digits uniform. More generally if \(v_p(F'(x_0))=s\) and \(E\ge2s+1\), then \(F(x_0+p^{E-s}z)=F(x_0)+p^E(cz+pC(z))\) with \(c\) a unit. The parenthesis preserves valuations of differences and permutes every residue ring. This handles the separately fixed classes at primes dividing \(D\).

The prime manuscript puts weight \(F'(x)\varphi(l)\log T(x)/(Nl)\) times the class correction and \(W_H(x)\) on \(n=F(x)\in[1,N]\) in the increasing range with \(T(x)\) prime. Vanishing on forbidden shifts holds for either sign. The derivative matches normalized interval measure. The [integer version §5](https://github.com/openai/math/blob/25d68c071b/preprints/A-power-saving-for-intersective-polynomial-differences-with-an-exponent-depending-only-on-the-degree-October-5-2026/power-saving-intersective-polynomial-differences.pdf) uses all arguments and omits the prime-density factor.

## Limits

The exact statement concerns periodic means. It gives no uniform estimate for incomplete prime sums. CITED in §5 of the prime paper is zero-freeness of every Dirichlet \(L\)-function for \(\Re s>7/8\), permitting a principal pole at one. The manuscript derives its progression error \(O(Y^{31/32}\log^2(2bY))\) from that input. Its prime application depends on it. The local identity does not.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, no direct use. Signed changes are harmless here only because the bilinear test vanishes exactly on their support. There is no comparable zero for the positive Wilson integrand.
- Polynomial differences at shifted primes (2026-12-28) — PROVED local use. For multiple simultaneous shifts first check existence of regular preimages satisfying every unit condition, since a single forbidden residue may remove a whole desired fiber.
