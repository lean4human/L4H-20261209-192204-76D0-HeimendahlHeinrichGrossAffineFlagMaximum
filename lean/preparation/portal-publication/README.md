# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Heimendahl–Heinrich–Gross Remark 4 conjecture on affine flag partitions

## Original statement

    Let $V=\mathbb F_p^n$. An affine partition of $V\setminus\{0\}$ is a finite family $\mathcal K$ of nonempty affine subspaces of $V$ that are pairwise disjoint and whose union is $V\setminus\{0\}$. Its score is $Q(\mathcal K)=\sum_{K\in\mathcal K}|K|^2$.
    
    For $0\le i<n$ and $x\in\mathbb F_p\setminus\{0\}$, let $K_{i,x}=\{v\in V: v_j=0\ \text{for all }0\le j<i,\ v_i=x\}$. Write $\mathcal K_{\mathrm{flag}}$ for the family of these cells.
    
    Prove that $\mathcal K_{\mathrm{flag}}$ is an affine partition of $V\setminus\{0\}$ and that for every affine partition $\mathcal K$ of $V\setminus\{0\}$,
    
    $$Q(\mathcal K)\le Q(\mathcal K_{\mathrm{flag}})=\sum_{k=0}^{n-1}(p-1)p^{2k}.$$

## Source or original work

    Arne Heimendahl, Markus Heinrich and David Gross, The axiomatic and the operational approaches to resource theories of magic do not coincide, arXiv:2011.11651v3 (18 January 2022).

## Definitions and assumptions

    The field size $p$ is prime and $n$ is any nonnegative integer. Coordinates are numbered from $0$ to $n-1$. At $n=0$ the flag family is the empty partition and the sum is empty.
