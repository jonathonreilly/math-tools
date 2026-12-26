---
name: Replacing a roughness cutoff inside a marked bilinear sum
does: Preserve a bounded test of the unmarked cofactor while substituting a weaker roughness condition with a local density.
use_when: The outer test ignores all prime powers in the marked bands, but a progression restriction does not.
kind: comparison
field: Sieve theory
status: proved
checked: CHECKED by reader for the density normalization, squareful error and fixed-character insertion. The imported marked estimates and long-frequency bounds were not reproduced.
source: §10 scalar criterion https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Primitive-roots-for-every-admissible-integer-base-October-4-2026/primitive-roots-all-integer-bases.pdf | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Primitive-roots-for-every-admissible-integer-base-October-4-2026/build/sections/08-type-ii.tex#L12-L125 | §10 rough comparison https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Primitive-roots-for-every-admissible-integer-base-October-4-2026/primitive-roots-all-integer-bases.pdf | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Primitive-roots-for-every-admissible-integer-base-October-4-2026/build/sections/08-type-ii.tex#L316-L394 | §12 progression https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Primitive-roots-for-every-admissible-integer-base-October-4-2026/primitive-roots-all-integer-bases.pdf | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Primitive-roots-for-every-admissible-integer-base-October-4-2026/build/sections/12-construction.tex#L92-L138 | Companion §4 conditional use https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Simultaneous-primitive-roots-a-conditional-lower-bound-for-prime-bases-October-4-2026/simultaneous-primitive-roots-conditional-lower-bound-prime-bases.pdf | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Simultaneous-primitive-roots-a-conditional-lower-bound-for-prime-bases-October-4-2026/build/sections/04-marked-family.tex#L101-L210
found: 2026-12-26
---

## Statement

PROVED · Write \(L=\log x,\ W=\exp(L^{.24}),\ V(W)=\prod_{p\le W}(1-1/p)\), \(R_y(m)=1_{\{p\mid m\Rightarrow p>y\}}\). Fix \(0<q<1,\delta,C,D>0,\ 0<\gamma<s_-<s_+<1\). Take \(H_m,H_n\ge x^\delta,\ X=H_mH_n\asymp x\) with fixed comparison constants and \([\log H_m/L,\log(2H_m)/L]\subset[s_-,s_+]\). Choose sufficiently large fixed \(K\), then fixed \(.1<a_1<\dots<a_K<.2\). Band \(i\) contains primes between \(e^{L^{a_i}}\) and \(e^{2L^{a_i}}\). Let \(V_i\) sum their reciprocals and \(\omega_i(h)\) count distinct such prime divisors. Define
\[
 M(h)=q^{\sum\omega_i(h)-K}\prod_{i=1}^K(\omega_i(h)/V_i),
\quad
 D_\gamma(s)=\frac1s+\sum_{j\ge2}\frac1{j!}
 \int_{\substack{t_i\ge\gamma,\ i<j\\\sum_{i<j}t_i\le s-\gamma}}
 \frac{\prod_{i<j}dt_i/t_i}{s-\sum_{i<j}t_i}.
\]
Let \(|F(h)|\le1\) and \(F(ph)=F(h)\) for every band prime and positive \(h\). For \(I\subset[H_m,2H_m]\) an interval, \(|v|\le L^C\), and \(|\beta_n|\le L^C\) supported on \(W\)-rough integers in \([H_n,2H_n]\),
\[
 \left|\sum_{m\in I,n}m^{iv}\left(R_{x^\gamma}(m)
 -\frac{D_\gamma(\log m/L)}{LV(W)}R_W(m)\right)
 \beta_n F(mn-1)M(mn-1)\right|\ll XL^{-D}.
\]
The lower threshold for \(K\) is independent of the band exponents. The onset in \(x\) need not be. The estimate persists with a fixed reduced progression on \(mn\).

## Why it works

PROVED · Expand one marked prime per band, then apply Cauchy in the remaining cofactor, removing the arbitrary bounded test. CITED · The paper uses the major/minor arc machinery of the Poisson–Dirichlet companion. PROVED · It isolates a sufficient scalar estimate for the parenthesized coefficient including \(m^{iv}\). Its normalized sums against every \(\chi(m)m^{it}\) with character modulus \(\le L^{A_0}\), \(|t|\le2XL^B\), must be \(O_A(L^{-A})\) for arbitrary fixed \(A_0,B,A>0\).

CHECKED · A rough integer has at most \(\lfloor s_+/\gamma\rfloor\) prime factors. Counting ordered products divided by \(j!\) loses only numbers with a repeated prime, at most \(O(H_m x^{-\gamma})\) by summing \(2H_m/p^2\). Changing the last prime variable to the product leaves the denominator \(L(s-\sum t_i)\) and gives the displayed density for low frequencies. The proxy has matching mean. At high frequencies both terms need separate cancellation. Expand a reduced progression on \(mn\) into characters on each scalar sequence. The new test modulus is at most \(\mathrm{lcm}(k,M_0)\le L^{A_0+1}\) for fixed modulus \(M_0\), even with zero extensions at nonunits.

## Limits

CHECKED · Deleting one copy of a marked prime is insufficient if the test sees its higher powers. Character tests with only logarithmic frequencies do not supply the required scalar hypothesis. The simultaneous paper assumes the estimate.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no use seen. There is no demonstrated analogue of complete band removal for Wilson interactions.
- Quantitative Artin density (2026-12-26) · ARGUED, untested. The marked family is too sparse for an asymptotic over all primes. A first test is whether one can remove the band restrictions at a controlled cost.
