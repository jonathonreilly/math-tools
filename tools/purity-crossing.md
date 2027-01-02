---
name: Logarithmic derivative of the purity crossing time
does: Expresses the time needed for a prescribed purity as a positive weighted average of the logarithmic speeds of the excited levels, integrated from a known starting point.
use_when: A family of positive transfer operators admits a thermal trace estimate at one end but energy gaps can move at different speeds.
kind: decay-and-gaps
field: Statistical mechanics
status: proved
checked: CHECKED the variant for purity above one half, the electric initial values and all constants by hand. The speed estimate is open.
source: https://zenodo.org/records/25724222/files/switching-on-spatial-plaquettes-su2.pdf#page=2 · Rémondière, Proposition 1 and Theorem 1, for the 3/4 test and starting interval. https://zenodo.org/records/25728166 §7 for the correction. The purity variant is derived here.
found: 2027-01-01
---

## Statement

**CHECKED.** On a finite periodic four-dimensional Wilson lattice with spatial section $(2n)^3$, $4\mid n$ and $n>0$, take temporal coupling $\beta>0$ and spatial coupling $s\beta$, $0<s\le1$. Use physical transfer $T_s=e^{s\beta S/2}K_\beta e^{s\beta S/2}$ on gauge-invariant functions. Here $S$ sums normalized spatial plaquette traces and $K_\beta$ is the electric convolution on SU(2). Include every eigenvalue with multiplicity. Put $m_j=\log(r_0/r_j)$, $F(t)=\log\sum_j e^{-tm_j}$, $p_j(t)=e^{-tm_j-F(t)}$, $E(t)=\sum_j p_j(t)m_j$ and $\sigma(t)=\sum_j p_j(t)\langle j|S|j\rangle$.
For $0<b<\log2$, there is exactly one $t=\tau_b(s)>0$ with $2F(t)-F(2t)=b$. Setting $q_j=p_j(t)-p_j(2t)$, all $q_j>0$ for $j>0$, and
$$\omega_b=\frac{d\log\tau_b}{d\log s}=s\beta\frac{\sigma(t)-\sigma(2t)}{E(t)-E(2t)}
=\frac{\sum_{j>0}q_jm_j(-s\partial_s\log m_j)}{\sum_{j>0}q_jm_j}.$$
The target $2F(n)-F(2n)\le b$ at $s=1$ holds precisely when $\int_{s_0}^1\omega_b\,ds/s\le\log(n/\tau_b(s_0))$ for any $0<s_0\le1$.

## Why it works

**PROVED.** For the source transfer the vacuum is simple and the positive powers are trace class by factorial decay of the electric multipliers. Bounded logarithmic change of eigenvalues follows by min–max under congruence. Sum derivatives on a positive time interval by bounding tails at half its minimum. At crossings diagonalize the compression of $S$, giving $m'_j=-\beta(S_{jj}-S_{00})$.

**CHECKED.** The time derivative is $-2[E(t)-E(2t)]<0$ since $E'=-\operatorname{Var}(m)$. The infinite spectrum gives divergence at zero and the simple top gives convergence to zero at infinity. Differentiate implicitly. At the solution $p_0(t)\ge P=\sum_jp_j(t)^2=e^{-b}>1/2$. Thus $p_j(2t)/p_j(t)=p_j(t)/P<1$ for every excited index.

**PROVED, then CHECKED.** Let $H=\max(1,\beta)$ and $s_0=\min(1,1/(175\lceil4H\rceil\beta))$. The paper gives $4F(3v/4)-3F(v)=\log(1.014)$ there with $v\le300H(1+\log n)$. Put $u=3v/4$. Then $F(u)\le\log(1.014)$ and $F(2u)\le\log(1+0.014^2)$. This gives $\tau_b(s_0)\le225H(1+\log n)$ at $b=\log(16/15)$ and $\le450H(1+\log n)$ at $b=0.01$.

## Limits

**CHECKED.** Signs of the speeds are unrestricted. For energies scaled by $\exp(-c\beta s)$ the speed is $c\beta s$. Replacing the starting time by an upper bound makes the integrated test sufficient only. **CITED.** Version 1.2 §7 restricts the conjectured uniform speed to three dimensions with $4\mid n$ and $n\ge4\max(1,\beta)$. The all-sizes conjecture fails on a fixed spatial section. **CHECKED.** The flux-tunnelling entry gives a fixed-section obstruction for the four-dimensional purity crossing as well.

## Tried on

- Yang–Mills mass gap (2027-01-01) · **ARGUED · Open.** Try $n=rL^k$ divisible by four. At $\beta\asymp\log n$ the sufficient allowance is $\log n-2\log\log n+O(1)$. Check multiplicities and a common energy rescaling first. An integrated lower bound above the exact allowance kills the box. No control of the necessary spatial plaquette response has been obtained.
