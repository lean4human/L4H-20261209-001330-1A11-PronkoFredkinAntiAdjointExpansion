# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Pronko’s Conjecture 2 on anti-adjoint expansions for the periodic Fredkin chain

## Original statement

    On the $N$-site spin space $V_N=(\mathbb C^2)^{\otimes N}$, use the ordered one-site basis $(\uparrow,\downarrow)$ and the matrices
    
    $$
    \sigma^+=\begin{pmatrix}0&1\\0&0\end{pmatrix},
    \qquad
    \sigma^-=\begin{pmatrix}0&0\\1&0\end{pmatrix}.
    $$
    
    Write $\sigma_j^\pm$ for the corresponding matrix on site $j$, acting as the identity on all other sites. Set $\sigma_j^0=I$ and $\sigma_j^{\pm1}=\sigma_j^\pm$ and define
    
    $$
    S^\pm=\sum_{j=1}^{N}\sigma_j^\pm,\qquad
    \Sigma^\pm=
    \sum_{\substack{(r_1,\ldots,r_N)\in\{-1,0,1\}^N\\r_1+\cdots+r_N=\pm1}}
    \sigma_1^{r_1}\cdots\sigma_N^{r_N}.
    $$
    
    For endomorphisms of $V_N$, write $\{U,V\}=UV+VU$ and $A_\pm(X)=\{S^\pm,\{S^\mp,X\}\}$. Here $A_\pm^m$ denotes $m$-fold composition, with $A_\pm^0$ the identity map. For every $N$, does there exist one family of complex numbers $\gamma_1,\ldots,\gamma_{\lceil N/2\rceil}$ giving both identities?
    
    $$
    \Sigma^+=\sum_{k=1}^{\lceil N/2\rceil}\gamma_k A_+^{\,k-1}(S^+),
    \qquad
    \Sigma^-=\sum_{k=1}^{\lceil N/2\rceil}\gamma_k A_-^{\,k-1}(S^-).
    $$

## Source or original work

    Andrei G. Pronko, Symmetries of the periodic Fredkin chain, arXiv:2507.18291v2 (30 September 2025). §3.2, Conjecture 2 (p. 7). The one-site and total spin operators are in §2.1 (p. 3), and Σ± are defined in Theorem 2, equation (3.1) (pp. 6–7).

## Definitions and assumptions

    $N$ ranges over the natural numbers. At $N=0$ take $V_0=\mathbb C$ and use the empty coefficient family and empty sums. The coefficients may depend on $N$. The identities hold as operators on the full spin space.
