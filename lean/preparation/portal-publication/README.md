# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Does the Sylow root bound imply the cyclic-subgroup bound? (Manna–Mandal, Problem 7.10)

## Original statement

    Let \(K\) be a finite nilpotent group of odd order. For each prime \(p\) dividing \(|K|\), let \(P\) be its Sylow \(p\)-subgroup and put \(m_p=|K|/|P|\). Write \(N_p(P)\) for the number of subgroups of \(P\) of order \(p\). For each cyclic subgroup \(C\le P\), write \(c_P(C)\) for the number of cyclic subgroups \(D\le P\) in which \(C\) is a maximal proper subgroup.
    
    Suppose that for every prime \(p\) dividing \(|K|\),
    \[
    N_p(P)\le 2m_p. \qquad \text{(H1)}
    \]
    Must it follow that for every such prime and every nontrivial cyclic subgroup \(C\le P\),
    \[
    c_P(C)\le 2\varphi(|C|)m_p-1? \qquad \text{(H2)}
    \]

## Source or original work

    Pallabi Manna and Santanu Mandal, On the Prime Index Elements Graph of Finite Groups, arXiv:2611.27642v1 (2026). Problem 7.10, second question (p. 15). Section 7.3 defines (H1) and (H2) just before Theorem 7.6 (p. 13).

## Definitions and assumptions

    The Sylow \(p\)-subgroup is unique because \(K\) is finite and nilpotent. The index \(m_p=[K:P]\) is taken in \(K\). Here \(\varphi\) is Euler's totient function. Each count is a count of subgroups. For a cyclic overgroup \(D\le P\), maximality of \(C\) in \(D\) is equivalent to \([D:C]=p\).
