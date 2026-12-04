Two congruence counts from one recurrence
=========================================

The central estimate compares a Diophantine lower bound with a geometric and
combinatorial upper bound. The October and November arguments use the same
two shifted traces. They obtain their upper bounds by counting different
objects and comparing with Roth for the corresponding modulus.

The recurrence
--------------

Define polynomials

.. math::

   q_0(T)=0,\qquad q_1(T)=1,\qquad
   q_{n+1}(T)=Tq_n(T)-q_{n-1}(T).

If :math:`A\in\mathrm{SL}_2` has trace :math:`s`, Cayley--Hamilton gives

.. math::

   A^n=q_n(s)A-q_{n-1}(s)I

and hence

.. math::

   \operatorname{Tr}(A^nG)
   =q_n(s)\operatorname{Tr}(AG)-q_{n-1}(s)\operatorname{Tr}G.

Cassini's identity reads

.. math::

   q_n(T)^2-q_{n-1}(T)q_{n+1}(T)=1.

Thus consecutive specialized values :math:`q_{N-1}(s)` and
:math:`q_N(s)` generate the unit ideal.  Put

.. math::

   P=q_{N-1}(s),\qquad Q=q_N(s).

The positive and negative trace projections become

.. math::

   \begin{aligned}
   Q\operatorname{Tr}(AG)-P\operatorname{Tr}G
      &=\operatorname{Tr}(A^NG),\\
   Q\operatorname{Tr}G-P\operatorname{Tr}(AG)
      &=\operatorname{Tr}(A^{-(N-1)}G).
   \end{aligned}

Choosing elements with controlled recurrence divisors
------------------------------------------------------

For a fixed recurrence index :math:`N`, the proof chooses elements
:math:`A_m=b^mh_m` that vary with :math:`m`, where
:math:`|h_m|\leq\theta m`. A sieve using expansion modulo rational prime
squares makes every prime exponent in

.. math::

   \mathfrak c_m=
   \bigl(q_{N-1}(\operatorname{Tr}A_m)
         q_N(\operatorname{Tr}A_m)\bigr)

bounded independently of :math:`m`.  Bounded-power superapproximation then
supplies uniform congruence counting for these ideals.
Simultaneous-place Roth gives the complementary reduced-divisor lower bound.

The length-two-path inequality
------------------------------

Let :math:`A` be a Dedekind domain, let nonzero :math:`P,Q\in A` generate
coprime ideals, and let
:math:`\varnothing\ne G\subset U\times V` be a finite bipartite graph with
:math:`U,V\subset A`.  Define the two coordinate supports

.. math::

   \begin{aligned}
   X_-&=\{Qu-Pv:(u,v)\in G\},\\
   X_+&=\{Qv-Pu:(u,v)\in G\}.
   \end{aligned}

For ordered length-two paths :math:`(u,v,u')`, the map

.. math::

   (u,v,u')\longmapsto(Qu-Pv,\;Qv-Pu')

has controlled fibers.  Equality of the image confines :math:`v` to one
residue class modulo :math:`(PQ)` by the Chinese remainder theorem; once
:math:`v` and the image are fixed, :math:`u,u'` are determined.  If
:math:`M_{(PQ)}(V)` is the largest population of a residue class, then

.. math::

   |X_-|\,|X_+|
   \ge \frac{1}{M_{(PQ)}(V)}\sum_{v\in V}\deg_G(v)^2
   \ge \frac{|G|^2}{|V|M_{(PQ)}(V)}.

In the manuscript, :math:`R=Cm` with :math:`C` fixed.  A
radius-:math:`R` ball contains :math:`e^{R+O(1)}` group elements.  Its
graph edges are the trace pairs
:math:`(\operatorname{Tr}(A_mg),\operatorname{Tr}g)` obtained from group
elements in that ball.  Each such pair has at most :math:`e^{o(m)}`
preimages.  Dividing the group-element count by this fiber bound leaves at
least :math:`e^{R-o(m)}` distinct graph edges.  Trace sparsity bounds the
vertex sets, while congruence equidistribution bounds residue-class
occupancy.  The two
recurrence projections identify :math:`X_-` and :math:`X_+` with
trace supports at shifted radii.

The determinant and scalar congruences
--------------------------------------

The other ideal comes from the determinant of the two coordinate forms,
up to sign. The addition identity for the recurrence gives

.. math::

   q_{2N-1}(s)=q_N(s)^2-q_{N-1}(s)^2.

Write :math:`I` for the prime-to-:math:`S` part of the divisor of this
value at :math:`s=\operatorname{Tr}_y(a_m)`, and put
:math:`q=|\mathcal O_k/I|`. Cayley--Hamilton gives
:math:`A^{2N-1}=cI_2` modulo the ideal. Taking determinants gives
:math:`c^2=1`, so multiplication by :math:`c` permutes the residue
classes. For the two shifted traces this says

.. math::

   \operatorname{Tr}(A^N G)\equiv
      c\operatorname{Tr}(A^{-(N-1)}G)\pmod I .

Fix displacement radius :math:`R=Cm` at the original surface and set
:math:`T=e^{R/2}`, the corresponding operator norm threshold.
Choose :math:`C` after fixing the exponent bound on the ideal so that the
uniform coset counting error is smaller than a fixed fraction of the main
term. Here the exceptional set includes the finitely many factors needed for
surjective reduction. An open subgroup of the adelic product contains
the full product away from those factors. In the full matrix quotient,
every trace :math:`r` occurs at least
:math:`q |(\mathcal O_k/I)^\times|` times. Indeed, the top left entry can
be chosen freely, the bottom right entry is then forced by the trace, and
each invertible bottom left entry determines the top right by the
determinant. Consequently the number :math:`n_r` of ball elements with
first shifted trace in class :math:`r` satisfies

.. math::

   n_r\gg T^2\alpha(I)/q,\qquad
   \alpha(I)=| (\mathcal O_k/I)^\times |/q .

Let :math:`U_r,V_s` count distinct numerical traces at the specialization
in the indicated classes for the first and second shifts. Each pair has at
most :math:`M_m=e^{o(m)}` preimages. The scalar congruence gives
:math:`n_r\le M_m U_rV_{cr}`. Taking square roots, summing in :math:`r`,
and applying Cauchy--Schwarz gives

.. math::

   T^2 q\alpha(I)/M_m \ll
      \left(\sum_r U_r\right)\left(\sum_s V_s\right).

Persistence of squared-trace equalities bounds each total by twice the
number of distinct squared traces on the corresponding original ball.
If :math:`H=\|x(a_m)\|`, the original signed traces lie in intervals with
endpoints :math:`\pm2TH^{N-1}` and :math:`\pm2TH^N`. With :math:`N,C` fixed
and :math:`\log H=O(m)`, critical growth bounds the product above by
:math:`T^2 H^{2N-1} e^{o(m)}`. The factor :math:`T^2` cancels.
Furthermore :math:`\log\alpha(I)^{-1}=o(m)` when :math:`\log q=O(m)`:
small primes contribute a bounded amount at any fixed cutoff, and the
contribution per large prime tends to zero as the cutoff grows. This gives
:math:`\log q\le(2N-1)\log H+o(m)`.

For the lower bound apply the same rational-function Roth lemma to
:math:`(Q-P)/(Q+P)`. Its numerator and denominator have degree
:math:`N-1` and their product is :math:`q_{2N-1}`, which has
:math:`2N-2` simple roots. After removing the primes above two and the
bad-reduction primes, the two values are coprime. Their product therefore
has the same ideal norm as the reduced numerator and denominator together.
The coefficient is :math:`2(N-1)-2-\varepsilon=2N-4-\varepsilon`. Thus the upper and lower estimates for
the determinant ideal have the same leading coefficients as the respective
estimates for the product ideal. The estimates must be paired for the
same ideal, with the short correction chosen for that polynomial.

Comparing the lower and upper bounds
------------------------------------

For either choice of ideal, the two estimates yield

.. math::

   (2N-4-\varepsilon)
   \bigl(m\mathcal J_{k_y}(\operatorname{Tr}_y b)-O(\theta m)-O(1)\bigr)
   \le
   \frac{2N-1}{2}
   \bigl(m\ell_x(b)+O(\theta m)+O(1)\bigr)+o(m).

The order of limits is part of the statement: first :math:`m\to\infty`,
then :math:`\theta\to0`, then :math:`\varepsilon\to0`, and finally
:math:`N\to\infty`.  The ratio of the leading coefficients tends to
:math:`1/2`, giving :eq:`local-expansion-bound`.
