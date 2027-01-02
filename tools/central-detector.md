---
name: Minimum dimension for detecting a cyclic centre
does: Compute the smallest linear detector of an infinite central fibre by testing first cohomology of pairs of simple modules.
use_when: A central element has finite order in the abelianization, so characters do not detect all its powers.
kind: algebraic
field: Group cohomology and Seifert manifolds
status: proved
checked: Codex checked the three-block filtration, trace obstruction and division-algebra duality step.
source: [Sharp linear dimensions of Seifert and geometric three-manifold groups](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.37/sharp-linear-dimensions.pdf) · §§2.1–2.2 Theorem 2.1 pp. 3–5, equations (2.2)–(2.6)
found: 2026-12-29
---

## Statement

PROVED. Let $1\to\langle t\rangle\cong\mathbb Z\to E\to\Gamma\to1$ be central, with $\Gamma$ the group of a closed orientable hyperbolic two-orbifold and $t$ of finite order in $E_{\rm ab}$. For $k=\mathbb R,\mathbb C$, minimize $2\dim_k U+\dim_k W$ over ordered pairs of finite-dimensional simple $kE$-modules on which $t$ acts by the same scalar in $k^\times$ and
$$H^1(\Gamma,\operatorname{Hom}_k(U,W))\ne0.$$
Call the minimum $q_k$, allowing infinity. Least dimensions faithful on $\langle t\rangle$ are $q_{\mathbb C}$ over $\mathbb C$ and $\min(q_{\mathbb R},2q_{\mathbb C})$ over $\mathbb R$.

## Why it works

CHECKED. The section cocycle $c$ has nonzero class $e$, since a primitive would extend $t\mapsto1$ additively. Determinants on generalized eigenspaces force roots of unity. An infinite-order image needs a Jordan block. For eigenvalue $\alpha$ put $T=\rho(t)/\alpha-I$, $P=T(\ker T^2)$ and $Q=\ker T/P$. The filtration of $\ker T^2$ has layers $P,Q,P$. Write matrices as a unitriangular block times the diagonal action. Adjacent entries $a,b$ are cocycles on $\Gamma$ and the corner satisfies $dz=cI_P-a\smile b$. Trace gives $(\dim P)e\ne0$, forcing nonzero first cohomology from $P$ to $Q$. Filtering both modules yields the simple pair. A nonreal block over the reals costs its conjugate too.

PROVED converse. For $0\ne b\in H^1(\Gamma,\operatorname{Hom}(U,W))$ the map $f\mapsto bf$ on $\operatorname{End}_E U$ is injective since every nonzero $f$ is invertible. Extend the functional $bf\mapsto(\mathrm{tr}\, f)e$ and use local-coefficient duality (CITED) to represent it by $a$. Testing every $f$ gives $a\smile b=eI_U$, so solve the corner equation. At $t^m s(p)$ use diagonal modules $U,W,U$ and upper entries $a(p),b(p),mI+z(p)$, the last in the far corner.

## Limits

The trace test at identity alone can miss real endomorphisms. Faithfulness on the quotient needs separate control. I did not check the low-dimensional triangle group classification.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED, no use seen. The SU(2) centre is finite and unitary matrices have no such Jordan block.
