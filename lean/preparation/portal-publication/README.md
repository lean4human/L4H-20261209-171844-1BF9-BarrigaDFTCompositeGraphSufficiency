# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Barriga et al.’s graph sufficiency conjecture for the discrete Fourier transform in composite dimensions

## Original statement

    For each composite integer $N\ge 6$, let $\ell_N$ start at $2$ for $N=6$ and increase by one at each successive composite dimension. Let $K_m$ be the complete graph on $m$ vertices. Does every connected simple graph $G$ on $N$ vertices with
    $$
    |E(K_{N-1})|-\ell_N\ \le\ |E(G)|\ \le\ |E(K_N)|
    $$
    realize the normalized $N$-dimensional discrete Fourier transform in a single stage of evolution with input and output phase shifts and port relabeling?

## Source or original work

    Edgar Barriga, Camila Muñoz, Alejandro Muñoz, Santiago Rojas-Rojas, Pablo Solano, Carla Hermann-Avigliano, and Aldo Delgado, N-dimensional discrete Fourier transform via bosonic Hamiltonian, arXiv:2609.05644v1 (4 September 2026). §III.D, p. 11, second bullet, Eq. (41) and Table I.

## Definitions and assumptions

    Index the vertices by $0,\ldots,N-1$. A realization consists of a real symmetric coupling matrix $C$ with freely chosen diagonal propagation constants. For distinct $j,k$, the coupling $C_{jk}$ is nonzero exactly when $\{j,k\}$ is an edge of $G$. The interaction length is absorbed into $C$. Put $U=\exp(-\mathrm{i}C)$, the matrix exponential. There must exist row and column permutations $\sigma,\tau$ and real phases $\theta_j,\phi_k$ such that for every $j,k$,
    $$
    e^{\mathrm{i}\theta_j} U_{\sigma(j),\tau(k)} e^{\mathrm{i}\phi_k}
    = (F_N)_{jk}
    = \frac{1}{\sqrt N}\exp\!\left(-\frac{2\pi\mathrm{i}jk}{N}\right).
    $$
