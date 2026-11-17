# SVEIRS model of diphtheria transmission in Nigeria

## Model formulation

The population is divided into five classes: susceptible $S$, vaccinated $V$,
exposed $E$, infectious $I$ and recovered $R$. The dynamics are

$$
\begin{aligned}
\frac{dS}{dt} &= \Lambda + \theta V + \phi R - \lambda S - \alpha S - \mu S \\
\frac{dV}{dt} &= \alpha S - \theta V - (1-\varepsilon)\lambda V - \mu V \\
\frac{dE}{dt} &= \lambda S + (1-\varepsilon)\lambda V - (\sigma + \mu)E \\
\frac{dI}{dt} &= \sigma E - (\gamma + \delta + \mu)I \\
\frac{dR}{dt} &= \gamma I - (\phi + \mu)R
\end{aligned}
$$

with force of infection and total population

$$
\lambda = \frac{\beta I}{N}, \qquad N = S + V + E + I + R.
$$

## Parameters

| Symbol | Description |
| --- | --- |
| $\Lambda$ | Recruitment (birth) rate into the susceptible class |
| $\beta$ | Transmission rate |
| $\alpha$ | Vaccination rate of susceptible individuals |
| $\theta$ | Waning rate of vaccine-induced immunity |
| $\varepsilon$ | Vaccine efficacy |
| $\sigma$ | Rate of progression from exposed to infectious |
| $\gamma$ | Recovery rate |
| $\delta$ | Disease-induced death rate |
| $\phi$ | Loss rate of infection-acquired immunity |
| $\mu$ | Natural death rate |

## Initial conditions

$$
S(0) \ge 0, \quad V(0) \ge 0, \quad E(0) \ge 0, \quad I(0) \ge 0, \quad R(0) \ge 0.
$$

## Positivity and boundedness

Adding the five equations gives

$$
\frac{dN}{dt} = \Lambda - \mu N - \delta I \le \Lambda - \mu N,
$$

so that

$$
N(t) \le \frac{\Lambda}{\mu} + \left( N(0) - \frac{\Lambda}{\mu} \right) e^{-\mu t}.
$$

Hence the region

$$
\Omega = \left\{ (S, V, E, I, R) \in \mathbb{R}^5_{+} : N \le \frac{\Lambda}{\mu} \right\}
$$

is positively invariant, and the model is well posed in $\Omega$.

## Disease-free equilibrium

$$
S^* = \frac{\Lambda(\theta + \mu)}{\mu(\alpha + \theta + \mu)}, \qquad
V^* = \frac{\Lambda \alpha}{\mu(\alpha + \theta + \mu)}, \qquad
E^* = I^* = R^* = 0.
$$

## Reproduction numbers

Using the next-generation matrix method (van den Driessche and Watmough, 2002):

$$
\mathcal{R}_0 = \frac{\beta \sigma}{(\sigma + \mu)(\gamma + \delta + \mu)}, \qquad
\mathcal{R}_c = \mathcal{R}_0 \, \frac{\theta + \mu + (1-\varepsilon)\alpha}{\alpha + \theta + \mu}.
$$

The disease-free equilibrium is locally asymptotically stable if
$\mathcal{R}_c < 1$ and unstable if $\mathcal{R}_c > 1$.

## Critical vaccination rate

Setting $\mathcal{R}_c = 1$ gives

$$
\alpha_c = \frac{(\theta + \mu)(\mathcal{R}_0 - 1)}{1 - \mathcal{R}_0 (1-\varepsilon)},
\qquad \text{provided } \mathcal{R}_0 (1-\varepsilon) < 1.
$$

## Numerical solution

The system has no closed-form solution and is solved numerically with the
`ode` function of the R package deSolve (LSODA method, adaptive step size).

## Reference

van den Driessche, P. and Watmough, J. (2002). Reproduction numbers and
sub-threshold endemic equilibria for compartmental models of disease
transmission. *Mathematical Biosciences*, 180, 29–48.
