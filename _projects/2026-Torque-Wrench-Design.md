---
layout: project
title: Torque Wrench Design
description: End of the class materials torque wrench design project for university fifth semester engineering course
technologies: [MATLAB, Granta, Ansys, Fusion 360]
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

**Team:** I completed this assignment on my own   
<br>

[Baseline Design](#baseline-design)<br>
[Personal Design](#personal-design)<br>
<br>


## Baseline Design
For the initial analytical design, the torque wrench handle was 
modeled as a cantilever beam with a uniform rectangular cross 
section, fixed at the drive and subjected to a transverse point 
load at a distance $L$ from the drive.    

<br>   

#### Hand Calculation Results
**<u>Static Stress and Deflection Analysis</u>**

The applied force, area moment of inertia, and maximum 
bending moment are defined as

$$
P = \frac{T}{L}, \qquad
I = \frac{bh^3}{12}, \qquad
M_{\max} = PL = T
$$

Maximum bending stress:

$$
\sigma_{\max} = \frac{M_{\max}c}{I}
\quad \xrightarrow{c=h/2} \quad
\boxed{\sigma_{\max} = \frac{6T}{bh^2}}
$$

Load point deflection:

$$
u = \frac{PL^3}{3EI}
\quad \Longrightarrow \quad
\boxed{u = \frac{4TL^2}{Ebh^3}}
$$

Static safety factor:

$$
\boxed{
X_o = \frac{\sigma_{\mathrm{failure}}}{\sigma_{\max}}
}
\quad \geq 2
$$

where the failure strength corresponds to the yield strength 
for ductile materials or the appropriate fracture strength 
for brittle materials.

<br>

**<u>Fracture Mechanics Analysis</u>**

Assuming an initial crack depth of $a = 0.04$ in and an 
approximate geometry correction factor of $F = 1.12$:

$$
K_I = F\sigma_{\max}\sqrt{\pi a}
$$

$$
X_K = \frac{K_{IC}}{K_I}
\quad \Longrightarrow \quad
\boxed{
X_K = \frac{K_{IC}}
{1.12\sigma_{\max}\sqrt{\pi a}}
}
\quad \geq 2
$$

<br>

**<u>Fatigue Analysis</u>**

The wrench must withstand fully reversed loading of 
$T = \pm 600$ in-lbf for $10^5$ cycles.

$$
R = \frac{\sigma_{\min}}{\sigma_{\max}} = -1
$$

$$
\sigma_m =
\frac{\sigma_{\max}+\sigma_{\min}}{2} = 0
$$

$$
\sigma_a =
\frac{\sigma_{\max}-\sigma_{\min}}{2}
\quad \Longrightarrow \quad
\sigma_a = \sigma_{\max}
$$

$$
X_S = \frac{\sigma_{\mathrm{fatigue}}}{\sigma_a}
\quad \Longrightarrow \quad
\boxed{
X_S = \frac{\sigma_{\mathrm{fatigue}}}{\sigma_{\max}}
}
\quad \geq 1.5
$$

<br>

**<u>Environmental and Economic Analysis</u>**

In addition to mechanical performance, the weight and material 
cost of the wrench were evaluated to account for practical 
manufacturing and economic considerations.

The volume of the rectangular wrench handle is

$$
V = Lbh
$$

The weight of the wrench handle is

$$
W = \rho V
\quad \Longrightarrow \quad
\boxed{W = \rho Lbh}
$$

The total material cost is

$$
C = c_m W
\quad \Longrightarrow \quad
\boxed{C = c_m \rho Lbh}
$$

where $\rho$ is the material density and $c_m$ is the material 
cost per unit weight. Recyclability, machinability, and 
resistance to fresh water corrosion are also considered 
during material selection.

<br>

**<u>Design Objective and Constraints</u>**

The primary design objective is to maximize the load point 
deflection at the rated torque while maintaining sufficient 
resistance to static failure, fracture, and fatigue.

$$
\boxed{
\text{Maximize} \quad u = \frac{4TL^2}{Ebh^3}
}
$$

Subject to the following mechanical constraints:

$$
\begin{aligned}
u   &\geq 1 \ \mathrm{in} \\
X_o &\geq 2 \\
X_K &\geq 2 \\
X_S &\geq 1.5
\end{aligned}
$$

Beyond these mechanical requirements, the design also aims 
to minimize weight and material cost while maintaining 
favorable machinability, recyclability, and corrosion 
resistance. These additional considerations introduce 
engineering trade-offs between mechanical performance, 
manufacturability, economic feasibility, and environmental 
impact.   

<br>

**<u>MATLAB Evaluation</u>**   

The governing equations were implemented in MATLAB to evaluate the baseline design's mechanical performance, safety factors, and environmental and economic considerations.

**------INPUT------**
<pre style="max-height: 450px; overflow: auto; border-radius: 8px;"><code id="matlab-code" class="language-matlab"></code></pre>

**To download the MATLAB script:** <a href="{{ '/assets/TorqueWrench_MAE3270.m' | relative_url }}" download>Click Here</a>

**------OUTPUT------**
<pre id="matlab-output" style="padding: 20px; border-radius: 8px; overflow: auto;"></pre>

<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/highlight.js/11.11.1/styles/atom-one-dark.min.css">

<script src="https://cdnjs.cloudflare.com/ajax/libs/highlight.js/11.11.1/highlight.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/highlight.js/11.11.1/languages/matlab.min.js"></script>

<script>
fetch("{{ '/assets/TorqueWrench_MAE3270.m' | relative_url }}")
  .then(response => {
    if (!response.ok) throw new Error("File not found");
    return response.text();
  })
  .then(data => {
    const code = document.getElementById("matlab-code");
    code.textContent = data;
    if (window.hljs) hljs.highlightElement(code);
  })
  .catch(() => {
    document.getElementById("matlab-code").textContent =
      "MATLAB script could not be loaded.";
  });

fetch("{{ '/assets/TorqueWrench_Output.txt' | relative_url }}")
  .then(response => {
    if (!response.ok) throw new Error("File not found");
    return response.text();
  })
  .then(data => {
    document.getElementById("matlab-output").textContent = data;
  })
  .catch(() => {
    document.getElementById("matlab-output").textContent =
      "MATLAB output could not be loaded.";
  });
</script>

As seen above, Tthe maximum normal stress and load point deflection obtained from the analytical hand calculations are:

$$
\boxed{\sigma_{\max} = 35.56 \ \text{ksi}}
\qquad
\boxed{u = 0.421 \ \text{in}}
$$

<br>


#### Finite Element Analysis (FEM)

A static structural analysis was conducted in ANSYS to evaluate 
the load point deflection and normal stress distribution of 
the baseline torque wrench design under the rated torque.

**<u>Load Point Deflection</u>**

<div style="display: flex; justify-content: center; margin-bottom: 20px;">

  <div style="width: 96%; text-align: center;">
    <img src="{{ '/assets/images/Baseline_Torque_Wrench_Deflection.png' | relative_url }}" style="width: 100%; display: block; margin-bottom: 8px;">
    <span style="font-weight: bold; font-size: 0.75em; display: block; line-height: 1.2;">
      Figure 1: Baseline Model ANSYS Deflection
    </span>
  </div>

</div>

Maximum load point deflection obtained from ANSYS:

$$
\boxed{u_{\mathrm{FEM}} = 0.4667 \ \text{in}}
$$

<br>

**<u>Normal Stress Analysis</u>**

<div style="display: flex; justify-content: center; margin-bottom: 20px;">

  <div style="width: 96%; text-align: center;">
    <img src="{{ '/assets/images/Baseline_Torque_Wrench_Stress.png' | relative_url }}" style="width: 100%; display: block; margin-bottom: 8px;">
    <span style="font-weight: bold; font-size: 0.75em; display: block; line-height: 1.2;">
      Figure 2: Probed Baseline Model ANSYS Stress
    </span>
  </div>

</div>

<div style="display: flex; justify-content: center; margin-bottom: 20px;">

  <div style="width: 96%; text-align: center;">
    <img src="{{ '/assets/images/Baseline_Torque_Wrench_ZoomStress.png' | relative_url }}" style="width: 100%; display: block; margin-bottom: 8px;">
    <span style="font-weight: bold; font-size: 0.75em; display: block; line-height: 1.2;">
      Figure 3: Zoomed Baseline Model ANSYS Stress
    </span>
  </div>

</div>

Maximum normal stress obtained from ANSYS:

$$
\boxed{\sigma_{\max,\mathrm{FEM}} = 96.156 \ \text{ksi}}
$$

Probed normal stress along the wrench handle:

$$
\boxed{\sigma_{\mathrm{probe,FEM}} = 35.511 \ \text{ksi}}
$$

<br>

#### Comparison of Analytical and FEM Results

**<u>Maximum Normal Stress</u>**

*How do the FEM and hand calculated maximum normal stresses 
compare? If they differ significantly, why?*

The FEM analysis predicted a significantly larger maximum 
normal stress than the analytical hand calculations. The 
percent difference between the two results is

$$
\%\text{ Difference} =
\frac{|96.156-35.56|}
{\frac{96.156+35.56}{2}}\times100
$$

$$
\boxed{\%\text{ Difference} = 92.01\%}
$$

This discrepancy is primarily attributed to the geometric 
simplifications made in the analytical model. The hand 
calculations treat the wrench handle as a uniform rectangular 
cantilever beam, whereas ANSYS applies three-dimensional 
elasticity theory to the actual geometry. As seen in Figure 3, 
the abrupt change in geometry at the interface between the 
square drive and handle introduces a localized stress 
concentration that is not captured by conventional beam theory.

However, probing the normal stress along the handle near the 
drive yields a value of 35.511 ksi. Comparing this value to 
the analytical prediction gives

$$
\%\text{ Difference} =
\frac{|35.511-35.56|}
{\frac{35.511+35.56}{2}}\times100
$$

$$
\boxed{\%\text{ Difference} = 0.14\%}
$$

The close agreement between these values demonstrates that 
the analytical model accurately predicts the nominal bending 
stress away from the localized stress concentration. This 
also highlights the importance of incorporating a fillet 
between the square drive and handle in the improved design 
to reduce the maximum local stress.

<br>

**<u>Load Point Deflection</u>**

*How do the FEM and hand calculated displacements compare? 
If they differ, why?*

The FEM analysis predicted a slightly larger load point 
deflection than the analytical hand calculations. The 
percent difference between the two results is

$$
\%\text{ Difference} =
\frac{|0.4667-0.421|}
{\frac{0.4667+0.421}{2}}\times100
$$

$$
\boxed{\%\text{ Difference} = 10.30\%}
$$

The difference can be attributed to several assumptions made 
in the analytical beam model. Euler-Bernoulli beam theory 
assumes that plane sections remain plane and perpendicular 
to the neutral axis, neglecting deformation due to transverse 
shear. In contrast, ANSYS utilizes three-dimensional elasticity 
theory and accounts for these additional deformation effects.

Furthermore, the analytical model assumes an ideally fixed 
cross-section at the base of the cantilever, whereas the FEM 
model constrains the upper portion of the square drive. This 
allows for additional deformation near the drive-handle 
interface, contributing to the larger predicted displacement.

Despite these differences, the relatively close agreement 
suggests that the analytical model provides a reasonable 
approximation of the wrench's overall deflection and is 
suitable for preliminary design iterations.

<br>

## Personal Design
