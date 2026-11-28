# Every intermediate numerical index with a fixed complex Hilbert endpoint

**Theorem.** Let $H$ be any complex Hilbert space of dimension at least two. For every $c\in[0,1/2]$ there exists a Banach space $Y$ obtained by putting an equivalent norm on $H$, and a norm-one complex-linear isomorphism $G:H\to Y$, such that $n_G=c$. The same assertion holds with $H$ as the codomain. These are all possible values when either endpoint is $H$.

For a norm-one operator $G:X\to Y$, its numerical index $n_G$ is the largest $c\ge0$ such that, for every bounded complex-linear $T:X\to Y$,

$$
\max_{|\omega|=1}\|G+\omega T\|\ \ge\ 1+c\|T\|.
$$

Quero de la Rosa asked whether an index different from $0$ and $1/2$ can occur when either $X$ or $Y$ is a complex Hilbert space of dimension greater than one. The general upper bound $n_G\le1/2$ is Proposition 4.13 of Kadets, Martín, Merí, Pérez and Quero. We prove attainment throughout that interval. [Original problem, Conclusions and open problems, Problem 5](https://digibug.ugr.es/handle/10481/85066) · [Numerical index bounds, Propositions 4.12–4.13](https://doi.org/10.4064/dm805-9-2019)

## 1. A family of range norms

Fix orthonormal vectors $e_1,e_2$. Use the inner product linear in its first variable. For $0\le s\le1/\sqrt2$ put

$$
U_s=\{u\in S_H:\min(|\langle u,e_1\rangle|,|\langle u,e_2\rangle|)\le s\},
\qquad \|y\|_s=\sup_{u\in U_s}|\langle y,u\rangle|.
$$

The unit spheres of both coordinate hyperplanes $e_j^\perp$ lie in $U_s$. Consequently $\|y\|_s$ dominates each $\|P_{e_j^\perp}y\|_2$. At least one of the two squared coordinate moduli is at most $\|y\|_2^2/2$, so the larger of these two projection norms is at least $\|y\|_2/\sqrt2$. Cauchy–Schwarz gives the upper bound $\|y\|_s\le\|y\|_2$. The supremum is a norm, and its equivalence with the Hilbert norm makes $Y_s=(H,\|\cdot\|_s)$ complete. Let $G_s:H\to Y_s$ be the identity. Testing at any $u\in U_s$ itself gives $\|u\|_s=1$. Thus $G_s$ is an isomorphism of norm one.

## 2. The formula for the index

Let $T$ be any Hilbert-bounded operator on $H$. Equivalence of the norms ensures that these are exactly the operators from $H$ to $Y_s$. Set

$$
Q_s(T)=\sup_{u\in U_s}|\langle Tu,u\rangle|,
\qquad D_s(T)=\sup_{u\in U_s}\|T^\dagger u\|_2 .
$$

Here $T^\dagger$ is the Hilbert adjoint. Taking the supremum of $|\langle Tx,u\rangle|$ over $u\in U_s$ and $\|x\|_2=1$ shows that $D_s(T)=\|T:H\to Y_s\|$. In particular $D_s(T)\ge\|T\|_2/\sqrt2$, where $\|T\|_2$ denotes the ordinary operator norm on $H$. Cauchy–Schwarz gives $Q_s(T)\le D_s(T)$.

For $t>0$, maximize first over the input unit vector and then over the unimodular phase. Suprema may be interchanged, and norm continuity in $\omega$ gives a maximum on the unit circle. Expanding the square yields

$$
M(t):=\max_{|\omega|=1}\|G_s+t\omega T\|
=\sup_{u\in U_s}\sqrt{1+2t|\langle Tu,u\rangle|+t^2\|T^\dagger u\|_2^2}.
$$

The radicand dominates $(1+t|\langle Tu,u\rangle|)^2$ for each $u$. Thus

$$
1+tQ_s(T)\le M(t)\le\sqrt{1+2tQ_s(T)+t^2\|T\|_2^2}.
$$

It follows that $(M(t)-1)/t\to Q_s(T)$ as $t\downarrow0$. Every admissible index $c$ satisfies $M(t)\ge1+ctD_s(T)$, hence $cD_s(T)\le Q_s(T)$. Conversely, the lower bound at $t=1$ shows that the infimum of these ratios is admissible. This proves

$$
n_{G_s}=\inf_{T\ne0}\frac{Q_s(T)}{D_s(T)}.
$$

The argument uses no compactness of the Hilbert sphere and does not require a minimizing operator.

## 3. Continuity in the cut-off

Fix $0\le s\le r\le1/\sqrt2$. The probe sets are nested. For $u\in U_r\setminus U_s$, choose a coordinate of smaller modulus $a\in(s,r]$. Write $u=a\eta e_j+\sqrt{1-a^2}\,w$, where $|\eta|=1$ and $w\in e_j^\perp$ is a unit vector. Then $v=s\eta e_j+\sqrt{1-s^2}\,w$ belongs to $U_s$. The absolute derivative of $a\mapsto\sqrt{1-a^2}$ on this interval is at most one, so

$$
\|u-v\|_2^2=(a-s)^2+\big(\sqrt{1-a^2}-\sqrt{1-s^2}\big)^2\le 2(r-s)^2 .
$$

For $u\in U_s$ choose $v=u$. Subtracting quadratic forms shows that the absolute diagonal values at two unit vectors differ by at most $2\|T\|_2\|u-v\|_2$. The analogous bound for adjoint norms has coefficient $\|T\|_2$. Therefore, writing $\Delta Q=Q_r(T)-Q_s(T)$ and $\Delta D=D_r(T)-D_s(T)$,

$$
0\le\Delta Q\le2\sqrt2\|T\|_2(r-s),\qquad
0\le\Delta D\le\sqrt2\|T\|_2(r-s).
$$

For $f_s=Q_s(T)/D_s(T)$ and $T\ne0$, the identity $D_r(T)(f_r-f_s)=\Delta Q-f_s\Delta D$ gives $|f_r-f_s|\le6(r-s)$ using $0\le f_s\le1$ and $D_r(T)\ge\|T\|_2/\sqrt2$. The constant is uniform in $T$. Taking the infimum gives $|n_{G_r}-n_{G_s}|\le6(r-s)$.

## 4. Endpoints and the prescribed Hilbert codomain

Take $T_0x=\langle x,e_2\rangle e_1$. For every $s$, $e_1\in U_s$ and $T_0^\dagger e_1=e_2$, hence $D_s(T_0)=1$. The product $|\langle T_0u,u\rangle|$ vanishes on $U_0$, so $n_{G_0}=0$.

At $s=1/\sqrt2$ the probes comprise the entire sphere. Now $Q_s(T)$ is the Hilbert numerical radius and $D_s(T)=\|T\|_2$. For each of the self-adjoint parts $\mathrm{Re}\,T$ and $\mathrm{Im}\,T$, the absolute diagonal values are at most $Q_s(T)$, so the self-adjoint norm formula bounds each operator norm by $Q_s(T)$. The identity $T=\mathrm{Re}\,T+i\,\mathrm{Im}\,T$ gives $\|T\|_2\le2Q_s(T)$. For $T_0$ the maximum coordinate product is $1/2$, attained at $(e_1+e_2)/\sqrt2$. Hence $n_{G_{1/\sqrt2}}=1/2$. The intermediate value theorem supplies every $c\in[0,1/2]$.

For the opposite orientation, take the Banach adjoint $G_s^*:Y_s^*\to H^*$. The map $T\mapsto T^*$ is a complex-linear isometry between the two operator spaces and is onto. Indeed, given $S:Y_s^*\to H^*$, its adjoint goes from $H^{**}$ to $Y_s^{**}$. With the canonical identifications of both reflexive spaces this defines $T:H\to Y_s$ such that $T^*=S$, by evaluation on $x\in H$ and $y^*\in Y_s^*$. It follows directly from the defining phase inequality that $n_{G_s^*}=n_{G_s}$. Composing the conjugate-linear Riesz correspondence with conjugation relative to an orthonormal basis gives a complex-linear isometry $H^*\to H$. Norm equivalence likewise identifies $Y_s^*$ with an equivalently normed copy of $H$. Transporting the operator through these identifications gives the specified codomain.

## 5. A parameter with explicit strict bounds

For $0<s\le1/\sqrt2$ put $\alpha=\sqrt{1-s^2}$ and $b=s\alpha$. The largest product of the first two coordinate moduli of a probe is $b$. Indeed, if their smaller modulus is $a\le s$, the product is at most $a\sqrt{1-a^2}$, increasing on $[0,1/\sqrt2]$. The bound is attained at $se_1+\alpha e_2$. Thus $Q_s(T_0)=b$ and $n_{G_s}\le b$.

To bound the index below, let $Q=Q_s(T)$ and $K=\{e_1,e_2\}^\perp$. The compressions of $T$ to $e_1^\perp,e_2^\perp,K$ each have Hilbert numerical radius at most $Q$ and hence Hilbert norm at most $2Q$ by the preceding norm formula. For the zero subspace the compression is zero. Extend the three compressions by zero to $H$. Their sum with coefficients $1,1,-1$ agrees with $T$ in every block of $\mathbb Ce_1\oplus\mathbb Ce_2\oplus K$ except the two off-diagonal entries $B=\langle Te_1,e_2\rangle$ and $C=\langle Te_2,e_1\rangle$.

For $z=\pm1,\pm i$, the vector $u_z=\alpha e_1+zs e_2$ belongs to $U_s$. Subtracting $\langle Tu_{-z},u_{-z}\rangle$ from $\langle Tu_z,u_z\rangle$ gives $2b(\bar zB+zC)$, of modulus at most $2Q$. The choices $z=1,i$ give $|B+C|,|B-C|\le Q/b$. Consequently both $|B|$ and $|C|$ are at most $Q/b$. The omitted two-entry block has norm $\max(|B|,|C|)$. Adding the compression bounds gives $D_s(T)\le\|T\|_2\le(6+1/b)Q$.

At $s=1/\sqrt5$ we have $b=2/5$, and therefore

$$
\frac{2}{17}\ \le\ n_{G_{1/\sqrt5}}\ \le\ \frac25 .
$$

This single norm-one isomorphism already answers the existence question in every permitted Hilbert dimension. Its exact interior value is undetermined by these estimates.

[Manuscript PDF](paper/manuscript.pdf) · [Bibliography](paper/references.bib)
