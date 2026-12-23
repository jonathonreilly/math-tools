---
name: A change of scale that produces an empty gapped limit
does: Exhibits admissible counterterms for which all positive gap bounds hold while the excited Hilbert space vanishes.
use_when: A proposed continuum theorem fixes the size of a counterterm without fixing a physical normalization or an excitation.
kind: counterexample
field: Constructive field theory
status: proved
checked: Codex verified the parameter shift and scale bound, kernel-checked the site identity in work/Checks.lean, and inspected R2.main_infinite_mass. No project build.
source: https://github.com/marikgoldstein/qed3-mass-gap/blob/ae798153b56caf21b5efdfac843fa8aeece07744/paper/mass_gap_abelian_higgs_3d.pdf §11.6 p. 47 and Appendix B. https://github.com/marikgoldstein/qed3-mass-gap/blob/ae798153b56caf21b5efdfac843fa8aeece07744/lean/Paper/PaperRtwo.lean#L754-L761.
found: 2026-12-22
---

## Statement

**PROVED** Fix $m_s>0$, a sufficiently small $\delta_0>0$ and sufficiently large $\ell$ in the paper's regime. On a periodic three-dimensional cubic lattice of side a multiple of even $j$ times $5^N$, use spacing $\delta_0 5^{-N}$, $e_f=e^{-\ell}5^{-N/2}$, $\rho=\delta_0 e^\ell5^{-N/2}$. At sites integrate $r\ge0$ with $r\,dr$, on edges $B\in(-\pi/e_f,\pi/e_f]$ with Lebesgue measure, and sum closed integer plaquette fields $n$. Use density exponential of minus the sum of
\[
 \frac{m_s^2e_f^2}{8}(r^2-\rho^2)^2+\frac{d}{2}r^2,\quad
 \tfrac12|e^{i e_f B}r'-r|^2,\quad
 \tfrac12 |d_{\rm ext}B+2\pi n/e_f|^2
\]
on sites, edges and faces respectively. There exist box-dependent $|d|\le C(\ell)5^{-N}$ and a family of subsequential volume limits of the smeared-curvature characteristic functionals admitting continuum subsequences, with every such limit reflection positive and satisfying the gap inequality for every positive rate. All positive-time vectors then have zero centered reflection norm.

## Why it works

**CHECKED** For $1\le k\le N/2$ use the genuinely gapped parameters $N'=N-k$, $\ell'=\ell+k\log(5)/2$, with tuned $|d'|\le C e_f^2$ and a common rate $m>0$ per primed block. Then $e'_f=e_f$, $\rho'=5^k\rho$. Put $d=d'+m_s^2 e_f^2(\rho^2-\rho'^2)/2$. The site action changes by a constant [checked in Lean](../work/qed3/b00/Checks.lean). The extra term is at most $m_s^2\delta_0^2 25^{k-N}/2\le m_s^2\delta_0^2 5^{-N}/2$. Allowed unprimed periods also fit the primed law. A primed block now has side $\delta_0 5^{-k}$. Choose $k\to\infty$ slowly enough to meet the thresholds. Reflection positivity removes observable prefactors at each fixed cutoff, so the physical rate $5^k m/\delta_0$ diverges. The centered pairing vanishes at every positive time and hence at zero by continuity.

## Limits

**CHECKED** This uses the source's uniform primed rate and compactness for the retuned family. It gives an empty reflection space beyond the vacuum, without asserting a point mass for every equal-time law. A separated excitation test defeats the construction.

## Tried on

- **ARGUED · Clay Yang–Mills (2026-12-22), worked as a logical test only.** Pure Wilson theory lacks this scalar knob. Check any proposed retuning by testing a nonvanishing centered reflected norm on the same calibrated subsequence. A rate alone cannot certify the theory. No separate open problem with this exact rescaling is apparent.
