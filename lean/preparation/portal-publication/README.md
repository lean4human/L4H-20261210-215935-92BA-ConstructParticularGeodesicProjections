# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Constructing particular geodesic projections at prescribed integral levels

## Original statement

    Given real values $E,J$ for the integrals $h_0,f_0$, use computer algebra to construct the projections of particular solutions of the geodesic flow of $h_0$ onto the configuration plane $\mathbb{R}^2_{(w,z)}$.
    
    Give a symbolic procedure that finds a compatible initial phase point from $E,J$ and produces the time-parametrized projection $t\mapsto(w(t),z(t))$ from a chosen compatible initial phase point. Verify that the projected curve lifts to a solution of Hamilton’s equations for $h_0$ with both prescribed integral values.

## Source or original work

    Alexey V. Bolsinov, Andrey Yu. Konyaev and Vladimir S. Matveev. Research problems on relations of Integrable Systems, Liouville Foliations, and Nijenhuis Geometry. arXiv:2611.39065v1, 28 November 2026. Section 4.1, Problem 6, PDF page 27.

## Definitions and assumptions

    The configuration space is the real affine plane with coordinates $(w,z)$. The Nijenhuis operator and the contravariant metric are $M=\begin{pmatrix}-w & 1 \\ -z & 0\end{pmatrix}$ and $g^{-1}=\begin{pmatrix}0 & 1 \\ 1 & w\end{pmatrix}$. Write $(w,z,p_1,p_2)$ for the canonical coordinates on $T^*\mathbb{R}^2$, with momenta $p_1,p_2$ conjugate to $w,z$. The geodesic Hamiltonian and its quadratic first integral, in the notation of Proposition 3.1, are $h_0=I_0$ and $f_0=-I_1$. Their expressions are
    $$
    h_0=\frac{2p_1p_2+wp_2^2}{2},\qquad
    f_0=\frac{-p_1^2-2wp_1p_2+(z-w^2)p_2^2}{2}.
    $$
    A compatible initial phase point at $t=0$ satisfies $h_0=E$ and $f_0=J$. The projection is $(w,z,p_1,p_2)\mapsto(w,z)$. The domain includes all three cases $w^2-4z>0$, $w^2-4z=0$ and $w^2-4z<0$.
