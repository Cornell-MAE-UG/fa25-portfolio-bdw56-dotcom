---
layout: project
title: Torque Wrench Design
description: End of the class materials torque wrench design project for university fifth semester engineering course
technologies: [MATLAB, Granta, Ansys]
image: /assets/images/torque_wrench2.png
---
<script>
  window.MathJax = {
    tex: {
      inlineMath: [['$', '$'], ['\\(', '\\)']],
      displayMath: [['$$', '$$'], ['\\[', '\\]']]
    }
  };
</script>

<script
  src="https://cdn.jsdelivr.net/npm/mathjax@3/es5/tex-mml-chtml.js"
  async>
</script>

**Class:** Cornell University MAE 3270 Mechanics of Engineering Materials   
<br>

**Team:** I did this assignment by myself   

<br>
<br>
<br>
<br>

### Baseline Design
For the initial analytical design, the torque wrench handle was 
modeled as a cantilever beam with a uniform rectangular cross 
section, fixed at the drive and subjected to a point 
load at a distance $L$ from the drive.

#### Hand Calculation Results

<u>Static Stress and Deflection Analysis </u>

- The applied force, $P$, was determined from the rated torque, $T$, 
and the distance from the drive to the load application point, $L$:

$$
P = \frac{T}{L}
$$

- The area moment of inertia of the rectangular cross section:

$$
I = \frac{bh^3}{12}
$$

where $b$ is the thickness and $h$ is the width of the wrench handle 
in the direction of bending.

- The maximum bending moment occurs at the fixed end.

$$
M_{\max} = PL = T
$$

- The maximum normal stress due to bending:

$$
\sigma_{\max} = \frac{M_{\max}c}{I}
$$

where the distance from the neutral axis to the outermost surface is

$$
c = \frac{h}{2}
$$

Substituting and simplifying yields

$$
\sigma_{\max} = \frac{6T}{bh^2}
$$

- Using Euler-Bernoulli beam theory, the deflection at the load 
application point is

$$
u = \frac{PL^3}{3EI}
$$

- Substituting the expressions for the applied force and area 
moment of inertia yields

$$
u = \frac{4TL^2}{Ebh^3}
$$

- The static safety factor is calculated as

$$
X_o = \frac{\sigma_{\mathrm{failure}}}{\sigma_{\max}}
$$

where the failure strength corresponds to the yield strength 
for a ductile material or the appropriate fracture strength 
for a brittle material.   
<br>

**The design must satisfy:**

$$
X_o \geq 2
$$

<u>Fracture Mechanics Analysis</u>

- To account for the presence of a potential surface flaw, an 
initial crack depth of 0.04 inches was assumed. The Mode I 
stress intensity factor was approximated using

$$
K_I = F\sigma_{\max}\sqrt{\pi a}
$$

where $a$ is the crack depth and $F$ is the approximate 
geometry correction factor where in this design case:

$$
F = 1.12
$$

- The fracture safety factor is therefore

$$
X_K = \frac{K_{IC}}{K_I}
$$

where substituting the expression for the stress intensity factor yields

$$
X_K = \frac{K_{IC}}
{1.12\sigma_{\max}\sqrt{\pi a}}
$$  
<br>

- The design must satisfy:

$$
X_K \geq 2
$$

<u>Fatigue Analysis</u>
The torque wrench is required to withstand fully reversed 
loading for $10^5$ cycles at its rated torque:

$$
T_{\max} = 600 \ \mathrm{in \cdot lbf}
$$

$$
T_{\min} = -600 \ \mathrm{in \cdot lbf}
$$

- The stress ratio is

$$
R = \frac{\sigma_{\min}}{\sigma_{\max}} = -1
$$

- The mean stress is

$$
\sigma_m = \frac{\sigma_{\max}+\sigma_{\min}}{2} = 0
$$

- The alternating stress amplitude is

$$
\sigma_a = \frac{\sigma_{\max}-\sigma_{\min}}{2}
$$

where for fully reversed loading, this simplifies to

$$
\sigma_a = \sigma_{\max}
$$

- The fatigue safety factor is calculated using the material's 
fatigue strength at $10^5$ cycles under fully reversed loading.

$$
X_S = \frac{\sigma_{\mathrm{fatigue}}}{\sigma_a}
$$   
<br>

**The design must satisfy:**

$$
X_S \geq 1.5
$$

### Design Objective and Constraints

The primary design objective is to maximize the deflection 
of the wrench handle at its rated torque while maintaining 
sufficient resistance to static failure, fracture, and fatigue.

$$
\text{Maximize} \quad u = \frac{4TL^2}{Ebh^3}
$$

Subject to the following constraints:

$$
u \geq 1 \ \mathrm{in}
$$

$$
X_o \geq 2
$$

$$
X_K \geq 2
$$

$$
X_S \geq 1.5
$$

These governing equations were implemented in MATLAB to 
evaluate the baseline design and iterate material properties 
and geometric dimensions to develop an improved torque wrench.

#### FEM Results