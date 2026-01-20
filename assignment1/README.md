# BSE666 - Assignment 1
## Group Members
* **Question 1:** Suryansh Dwivedi (221110)
* **Question 2:** Sangam Gupta (220961)
* **Question 3:** Shivam Kumar (228071013)

## Question 1
For the parts a-d refer to the code present in the file named question1.m

part f:

<img src="./images/1.jpg">

## Question 2
For the part b refer to the code present in the file named Q2.m

part a and c:

<img src="./images/2.jpg">

## Question 3
We have given tehe tank-tube problem in which the height of the water level in the tank is depicted by the below differential equation and we have to solve the ordinary differential equation (ODE) using 3 methods:
$$\frac{dh}{dt} + \sqrt{h} = q(t), \quad h(0) = H = 2, \quad q(t)=0$$

The 3 methods are:
1.  **Analytical Solution:** In this approach we solve the equation and get the exact theoretical solution.
2.  **Explicit Method:** In this method we generate solution by doing time-marching using Forward Euler.
3.  **Implicit Method:** In this method we generate solution by doing time-marching using Backward Euler.


## [Question 3] Analytical solution and final equations for Explicit and Implicit methods

<img src="./images/a.jpeg">
<img src="./images/b.jpeg">
<img src="./images/c.jpeg">

## [Question 3] Code Explanation

| Variable Name | Description |
| :--- | :--- |
| **H** | Initial water height in the tank at $t=0$. |
| **delta_t** | Time step size for the numerical integration. |
| **h_half** | The target height at which the simulation stops. |
| **t_max** | Theoretical time required for the tank to empty completely ($h=0$).|
| **max_steps** | Maximum number of iterations (loops) required to reach $t_{max}$. |
| **t** | Array storing discrete time points. |
| **h_exact** | Array storing analytical solution values. |
| **h_explicit** | Array storing height values calculated via Explicit Method. |
| **h_implicit** | Array storing height values calculated via Implicit Method. |

## [Question 3] Numerical Logic & Implementation

### A. Analytical Solution
The exact solution after solving the ODE is as below and the derivation is written in the image above:
$$h(t) = \left( \sqrt{H} - \frac{t}{2} \right)^2$$

### B. Method (i): Explicit Approach
Given $\sqrt{h} \approx \sqrt{h^{(n)}}$ and the $h^{(n+1)}$ varies as :
$$h^{(n+1)} = h^{(n)} - \Delta t \sqrt{h^{(n)}}$$
*Note: A `max(h, 0)` is used in the code to prevent incorrect or imaginery solution when $h$ approaches $0$.*

### C. Method (ii): Implicit Approach
Given $\sqrt{h} \approx \sqrt{h^{(n+1)}}$, this leads to the quadratic equation for $u = \sqrt{h^{(n+1)}}$:
$$u^2 + (\Delta t)u - h^{(n)} = 0$$
The positive root is found using the quadratic formula, and the new height is updated as $h^{(n+1)} = u^2$.

---

## [Question 3] Sensitivity Analysis: Effect of Time Step ($\Delta t$)
To solve for the judicious time step, we ran the simulation with five different orders of magnitude for $\Delta t$. The target metric is the time required for $h(t)$ to drop to $H/2 = 1.0$.

### Convergence of Solution vs. $\Delta t$
| delta_t (s) | Analytical Time (s) | Explicit Time (s) | Implicit Time (s) |
| :--- | :--- | :--- | :--- |
| **1.0** | 0.8284 | 0.7071 | 1.0000 |
| **0.1** | 0.8284 | 0.8114 | 0.8464 |
| **0.01** | 0.8284 | 0.8267 | 0.8302 |
| **0.001** | 0.8284 | 0.8283 | 0.8286 |
| **0.0001** | 0.8284 | 0.8284 | 0.8284 |

*(Note: Analytical time is constant $\approx 0.8284s$.)*

### Graphical Comparison
Below are the plots generated for each time step, showing how the numerical solutions converge to the analytical truth as $\Delta t$ decreases.

| delta_t = 1.0 | delta_t = 0.1 |
| :---: | :---: |
| ![Graph dt=1](./images/1.png) | ![Graph dt=0.1](./images/2.png) |

| delta_t = 0.01 (Chosen) | delta_t = 0.001 |
| :---: | :---: |
| ![Graph dt=0.01](./images/3.png) | ![Graph dt=0.001](./images/4.png) |

| delta_t = 0.0001 |
| :---: |
| ![Graph dt=1](./images/5.png) |

It can be seen from the table that as the $\Delta t$ decreases then the solution become convergent. When it was taken as 1 seconds then the difference between the Analytical, Eplicit and Implicit times were comparatively larger and as the value decreased then the difference was getting smaller and for $\Delta t$ = 0.0001 seconds, they all converged after 4 decimal places.

The same can be interpreted from the graphs for different values of $\Delta t$. WHen it was 1 then all the 3 curves were different and as the value decreased they all become convergent. I showed the zoomed-view of the graph where it can be seen that to get distinct curves i had to a very precised difference in time which also can be validated from the question3.m file code on MATLAB.

---

## [Question 3] Conclusion  and why $\Delta t$ = 0.01 is a judicious choice

The theoretical time for emptying the tank is approximately 2.83 seconds. When the $\Delta t$ was taken in orders of 1 or 0.1 then the Explicit and Implicit solutions deviated heavily from the Analytical solution.

When $\Delta t$ was taken as 0.001 or 0.0001 then the deviations in the solutions was negligible but it was computationally very expensive as they would take around 2800 or 28000 steps approximately.

So taking care of the deviations from the analytical solutions and computaional complexity, $\Delta t$ = 0.01 is a judicious choice.

