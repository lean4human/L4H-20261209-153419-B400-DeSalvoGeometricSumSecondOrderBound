# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Second-order bound for mean-matched geometric sums (DeSalvo, Open Problem 2)

## Original statement

    Let \(c\ge 1\) be an integer and let \(X_1,\dots,X_c\) be independent with \(X_j\sim\mathrm{Geom}(1-y_j)\), where \(0<y_j<1\). Set
    \[
    W=\sum_{j=1}^c X_j,\qquad w=\frac{1}{c}\sum_{j=1}^c y_j,\qquad S_2=\sum_{j=1}^c (y_j-w)^2.
    \]
    Write \(P=\mathrm{NB}(c,w)\) and let \(T\) be the law obtained by shifting \(\mathrm{NB}(c+2,w)\) upward by two. Use the signed correction
    \[
    \Delta=\frac{S_2}{2(1-w)^2}(T-P).
    \]
    Prove the second-order bound
    \[
    d_{\mathrm{TV}}\bigl(\mathcal L(W),P+\Delta\bigr)\leq \frac{9}{2(1-w)^2}S_2.
    \]

## Source or original work

    Stephen DeSalvo, Stein’s method for negative binomial and hyper-negative-binomial laws, with applications, arXiv:2611.00275v1 (2026). §6, Open Problem 2, printed p. 34. Corollary 2.14 (p. 10) and Remark 2.18 (p. 11) give the independent-summand setting and arithmetic parameter match.

## Definitions and assumptions

    The geometric mass on \(\mathbb N=\{0,1,2,\ldots\}\) is \(\Pr(X_j=n)=(1-y_j)y_j^n\). For any positive integer \(k\), \(\mathrm{NB}(k,w)\) is the law of the sum of \(k\) independent \(\mathrm{Geom}(1-w)\) counts. The match uses the arithmetic mean of the continuation probabilities \(y_j\). The correction has total mass zero. For the resulting absolutely summable masses, the signed total variation distance is \(d_{\mathrm{TV}}(p,q)=\tfrac12\sum_{n\geq 0}|p(n)-q(n)|\). The constant is uniform in \(c\) and the vector at a fixed \(w\).
