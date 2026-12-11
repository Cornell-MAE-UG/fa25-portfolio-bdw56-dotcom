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
<br>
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


#### Finite Element Analysis (FEM) Results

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

#### Questions
***How do the FEM and hand calculated displacements compare? 
If they differ, why?***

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
in the analytical beam model. For one, it assumes that plane sections remain plane and perpendicular to the neutral axis, neglecting deformation due to transverse shear. In contrast, ANSYS utilizes three-dimensional elasticity theory and accounts for these additional deformation effects.   

Furthermore, the analytical model assumes a fixed cross-section at the base of the cantilever whereas the FEM model constrains the upper portion of the square drive. This allows for additional deformation near the drive-handle interface, contributing to the larger predicted displacement.   

Despite these differences, the relatively close agreement 
suggests that the analytical model provides a reasonable 
approximation of the wrench's overall deflection and is 
suitable for preliminary design iterations.   

***How do the FEM and hand calculated maximum normal stresses 
compare? If they differ significantly, why?***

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


<br>


<br>

### Personal Design

After evaluating the baseline torque wrench, I sought to 
develop an improved design that satisfies all mechanical 
requirements while reducing weight and material cost. 
This process involved selecting a more suitable material 
using Granta EduPack, optimizing the wrench's dimensions 
using MATLAB, developing a three-dimensional CAD model 
in Fusion 360, and validating the final design through 
finite element analysis in ANSYS.

<br>

#### Material Selection

The first step in improving the baseline design was 
identifying a material that provides an appropriate balance 
between elastic deformation, resistance to yielding, fracture 
toughness, fatigue resistance, weight, cost, and 
manufacturability.

Using the Level 3 material database in Granta EduPack, 
I progressively narrowed the available materials through 
tree selection, property restrictions, and graphical 
material selection.

**<u> Material Performance Indices</u>**

The torque wrench must undergo sufficient elastic deflection 
while maintaining adequate resistance to yielding, fracture, 
and fatigue failure.

The first two material performance indices, obtained from 
course lecture material, relate yield strength and fracture 
toughness to Young's modulus:

$$
\boxed{M_1=\frac{\sigma_y}{E}}
\qquad
\boxed{M_2=\frac{K_{IC}}{E}}
$$

Maximizing these indices favors materials capable of 
undergoing greater elastic deformation while maintaining 
resistance to yielding and fracture.

Because the torque wrench must also withstand repeated, 
fully reversed loading, a third material performance 
index was developed based on the fatigue constraint.

For fully reversed loading:

$$
R=-1
\quad \Longrightarrow \quad
\sigma_m=0,\qquad \sigma_a=\sigma_{\max}
$$

The fatigue safety factor is therefore:

$$
X_S=\frac{\sigma_f}{\sigma_{\max}}
$$

Combining the governing equations for bending stress 
and elastic deflection:

$$
\sigma_{\max}=\frac{6T}{bh^2}
\qquad
u=\frac{4TL^2}{Ebh^3}
$$

$$
\frac{\sigma_{\max}}{E}
=\frac{3uh}{2L^2}
$$

Substituting into the fatigue safety factor equation:

$$
X_S=
\frac{\sigma_f}{E}
\left(\frac{2L^2}{3uh}\right)
$$

For a given geometry and deflection, maximizing the 
fatigue safety factor requires maximizing the ratio of 
fatigue strength to Young's modulus:

$$
\boxed{M_3=\frac{\sigma_f}{E}}
$$

The three material performance indices used for graphical 
selection were therefore:

$$
\boxed{
M_1=\frac{\sigma_y}{E},
\qquad
M_2=\frac{K_{IC}}{E},
\qquad
M_3=\frac{\sigma_f}{E}
}
$$   

**<u>Granta Material Screening Process</u>**

Using the established material performance indices and 
additional design requirements, I conducted a three-step 
material screening process in Granta EduPack. Each step 
progressively narrowed the material database to identify 
the most promising candidates for the redesigned torque wrench.

***Step 1 – Tree Selection***

The initial material database was narrowed to metals and 
alloys due to their suitability for load-bearing mechanical 
applications and their ability to withstand repeated loading.

***Step 2 – Limit Selection***

Additional restrictions were applied based on the 
environmental and manufacturing requirements of the 
torque wrench:

- Recyclability: Yes
- Freshwater resistance: Acceptable or better
- Machinability: Average or better

These restrictions eliminated materials that were unsuitable 
for the intended application before evaluating their 
mechanical performance.

***Step 3 – Graphical Selection***

Following the tree and limit selection stages, the remaining 
materials were evaluated graphically using the three 
previously established material performance indices.

Each material performance index was evaluated using a 
logarithmic material property chart in Granta. Rearranging 
each index into the general form:

$$
M=\frac{y}{x}
\quad \Longrightarrow \quad
y=Mx
$$

Taking the logarithm of both sides:

$$
\log(y)=\log(x)+\log(M)
$$

This produces a straight selection line with a slope of 1 
on a log-log chart. Materials above the line possess higher 
material performance indices, while materials entirely 
below the line were eliminated during graphical screening.    

*<u>Stage 1 – Resistance to Yielding</u>*

$$
M_1=\frac{\sigma_y}{E}
\quad \Longrightarrow \quad
\sigma_y=M_1E
$$

A selection line with a slope of 1 was positioned at 
approximately:

$$
(E,\sigma_y)=(20\text{ Mpsi},100\text{ ksi})
$$

This established a minimum screening index of:

$$
M_{1,\min}
=\frac{100\times10^3}{20\times10^6}
\quad \Longrightarrow \quad
\boxed{M_{1,\min}=0.005}
$$

Materials above this line provide greater yield strength 
relative to their stiffness, allowing for greater elastic 
deformation before yielding.

<div style="display: flex; justify-content: center; margin-bottom: 20px;">

  <div style="width: 96%; text-align: center;">
    <img src="{{ '/assets/images/torque_granta_yield.png' | relative_url }}" style="width: 100%; display: block; margin-bottom: 8px;">
    <span style="font-weight: bold; font-size: 0.75em; display: block; line-height: 1.2;">
      Figure 4: Granta Yield Strength vs. Young's Modulus
    </span>
  </div>

</div>   

*<u>Stage 2 – Resistance to Fracture</u>*

$$
M_2=\frac{K_{IC}}{E}
\quad \Longrightarrow \quad
K_{IC}=M_2E
$$

A selection line with a slope of 1 was positioned at 
approximately:

$$
(E,K_{IC})=
(10\text{ Mpsi},30\text{ ksi}\sqrt{\text{in}})
$$

This established a minimum screening index of:

$$
M_{2,\min}
=\frac{30\times10^3}{10\times10^6}
\quad \Longrightarrow \quad
\boxed{M_{2,\min}=0.003\sqrt{\text{in}}}
$$

Materials above this line provide greater fracture 
toughness relative to their stiffness, improving resistance 
to fracture in the presence of an existing crack.

<div style="display: flex; justify-content: center; margin-bottom: 20px;">

  <div style="width: 96%; text-align: center;">
    <img src="{{ '/assets/images/torque_granta_fracture.png' | relative_url }}" style="width: 100%; display: block; margin-bottom: 8px;">
    <span style="font-weight: bold; font-size: 0.75em; display: block; line-height: 1.2;">
      Figure 5: Granta Fracture Toughness vs. Young's Modulus
    </span>
  </div>

</div>   

*<u>Stage 3 – Resistance to Fatigue</u>*

$$
M_3=\frac{\sigma_f}{E}
\quad \Longrightarrow \quad
\sigma_f=M_3E
$$

A selection line with a slope of 1 was positioned at 
approximately:

$$
(E,\sigma_f)=(10\text{ Mpsi},30\text{ ksi})
$$

This established a minimum screening index of:

$$
M_{3,\min}
=\frac{30\times10^3}{10\times10^6}
\quad \Longrightarrow \quad
\boxed{M_{3,\min}=0.003}
$$

Materials above this line provide greater fatigue strength 
relative to their stiffness, improving their ability to 
withstand repeated elastic loading.

<div style="display: flex; justify-content: center; margin-bottom: 20px;">

  <div style="width: 96%; text-align: center;">
    <img src="{{ '/assets/images/torque_granta_fatigue.png' | relative_url }}" style="width: 100%; display: block; margin-bottom: 8px;">
    <span style="font-weight: bold; font-size: 0.75em; display: block; line-height: 1.2;">
      Figure 6: Granta Fatigue Strength at 10⁷ Cycles vs. Young's Modulus
    </span>
  </div>

</div>

Fatigue strength at $10^7$ cycles was used for initial 
graphical screening. Fatigue strength at $10^5$ cycles 
was subsequently estimated using the corresponding 
fatigue strength model curves (from Granta database) to match the actual design 
requirements.

Following the tree, limit, and graphical selection stages, 
six promising candidate materials were highlighted and 
labeled, as shown in Figures 4–6.

**<u>Candidate Material Comparison</u>**

The six candidate materials consisted of three aluminum 
alloys and three titanium alloys. Their mechanical, physical, 
economic, and manufacturing properties were obtained from 
Granta for further comparison.

<style>
.material-table-container {
  overflow-x: auto;
  margin: 20px 0 8px 0;
}

.material-table-container table {
  width: 100%;
  border-collapse: collapse;
  font-size: 0.80em;
}

.material-table-container th,
.material-table-container td {
  border: 1px solid #999 !important;
  padding: 10px 8px;
  text-align: center;
  vertical-align: middle;
}

.material-table-container th {
  font-weight: bold;
  background-color: rgba(128, 128, 128, 0.15);
}

.material-table-container td {
  font-weight: normal;
  background-color: transparent;
}

.material-table-container td:first-child {
  text-align: left;
}

.material-table-container td strong {
  font-weight: bold;
}
</style>

<div class="material-table-container" markdown="1">

| Material | Young's Modulus (Mpsi) | Yield Strength (ksi) | Fracture Toughness (ksi√in) | Fatigue Strength at 10⁵ Cycles (ksi) | Density (lb/in³) | Price ($/lb) | Machinability Speed (sfm) |
|:---|:---:|:---:|:---:|:---:|:---:|:---:|:---:|
| Al 7475-T7351 | 10.3–10.8 | 50–61.9 | 42.2–52 | ~34–46 | 0.100–0.102 | 2.57–2.87 | 250 |
| Al 7055-T7751 | 9.72–10.3 | 80.1–89.2 | 24–30 | ~45–56 | 0.103–0.105 | 2.64–2.93 | 210 |
| Al 7010-T7451 | 10.2–10.7 | 52.1–61.9 | 22.8–31.9 | ~39–51 | 0.101–0.103 | 2.59–2.89 | 300 |
| Ti-6Al-7Nb | 14.5–16.0 | 130–131 | 61.9–68.3 | ~96–102 | 0.163–0.164 | 15.6–17.9 | 60 |
| Ti-13Nb-13Zr | 11.1–11.8 | 114–133 | 58–59.6 | ~79–104 | 0.168–0.184 | 22.3–25.0 | 100 |
| Ti-12Mo-6Zr-2Fe | 9.16–13.1 | 130–157 | 80.1–83.7 | ~85–117 | 0.180–0.181 | 13.9–15.2 | 50 |

</div>

<span style="font-weight: bold; font-size: 0.75em; display: block; line-height: 1.2; text-align: center;">
  Table 1: Candidate Material Property Comparison
</span>   

Fatigue strengths at $10^5$ cycles were estimated from 
the corresponding fatigue strength model curves. 
Machinability speeds were obtained directly from the 
processing properties of each material in Granta.    

**<u>Density Comparison</u>**

Although the titanium alloys generally exhibited superior 
mechanical properties, the aluminum alloys possessed 
significantly lower densities. Selecting an aluminum alloy 
therefore provides an opportunity to reduce the overall 
weight of the torque wrench.

The weight of the redesigned wrench will depend on both 
material density and the optimized geometry:

$$
V=Lbh
\quad \Longrightarrow \quad
\boxed{W=\rho Lbh}
$$

where $\rho$ represents the material weight density in 
lb/in³.    

**<u>Material Cost Comparison</u>**

The aluminum alloys were also substantially less expensive 
than the titanium alloys. In addition to their lower 
price per pound, their lower densities further reduce 
the potential material cost of the wrench.

$$
C_{\text{material}}=C_mW
\quad \Longrightarrow \quad
\boxed{C_{\text{material}}=C_m\rho Lbh}
$$

where $C_m$ represents the material price per pound.    

**<u>Machinability Comparison</u>**

Machinability speed, expressed in surface feet per minute 
(sfm), was also considered when comparing the manufacturing 
properties of the candidate materials.

For relative comparison within this group of materials, 
the following approximate classifications were used:

- Poor: Below 100 sfm
- Moderate: 100 to below 200 sfm
- Good: 200–300 sfm
- Very good: Above 300 sfm

These classifications are intended for relative comparison 
rather than universal machining standards, as recommended 
cutting speeds depend on tooling, machining operations, 
and cutting conditions.

The aluminum alloys exhibited considerably higher 
machinability speeds than the titanium alloys, indicating 
the potential for shorter machining times and lower 
manufacturing costs under comparable machining conditions.    

**<u>Final Material Selection</u>**

After comparing the mechanical, physical, economic, 
and manufacturing properties of the six candidate materials, 
I selected **Aluminum 7475-T7351** for further design optimization.

Although Aluminum 7055-T7751 exhibited greater yield 
strength and Aluminum 7010-T7451 exhibited a higher 
machinability speed, Aluminum 7475-T7351 provided 
substantially greater fracture toughness than both 
aluminum alternatives.

This was particularly important because insufficient 
fracture resistance was one of the primary limitations 
identified in the baseline design.

Furthermore, **Aluminum 7475-T7351** possessed the lowest 
reported density range among the six candidate materials, 
a relatively low material cost, and favorable machinability.

The titanium alloys offered greater overall mechanical 
strength and fracture resistance; however, their higher 
densities, material costs, and lower machinability speeds 
made them less attractive for the intended redesign.

Aluminum 7475-T7351 was therefore selected as the most 
promising balance between mechanical performance, weight, 
cost, and manufacturability.

The following conservative values were selected from the reported material property ranges to avoid overestimating mechanical performance or underestimating material weight and cost.

<div class="material-table-container" markdown="1">

| Material Property | Design Value |
|:---|:---:|
| Young's Modulus | 10.8 × 10⁶ psi |
| Yield Strength | 50,000 psi |
| Fracture Toughness | 42,200 psi√in |
| Fatigue Strength at 10⁵ Cycles | 34,000 psi |
| Density | 0.102 lb/in³ |
| Material Price | $2.87/lb |
| Machinability Speed | Good (250 sfm) |

</div>

<span style="font-weight: bold; font-size: 0.75em; display: block; line-height: 1.2; text-align: center;">
  Table 2: Aluminum 7475-T7351 Design Properties
</span>   

<br>

#### Geometric Optimization Using MATLAB

Following material selection, the analytical MATLAB script 
developed for the baseline design was reused with the 
material properties of Aluminum 7475-T7351 to determine 
appropriate dimensions for the redesigned torque wrench.

The primary geometric design variables are:

$$
\boxed{L,\quad b,\quad h}
$$

The redesigned geometry must satisfy the following 
requirements at the rated torque:

$$
T=600\text{ in-lbf}
$$

$$
\boxed{
u\geq1\text{ in},
\qquad
X_o\geq2,
\qquad
X_K\geq2,
\qquad
X_S\geq1.5
}
$$

While satisfying these requirements, the geometry was 
also evaluated with respect to its overall weight and 
material cost.

**<u>Geometric Design Iterations</u>**

Several combinations of length, width, and thickness 
were evaluated using MATLAB to identify a geometry that 
satisfies the established design requirements while 
maintaining reasonable safety margins.

Increasing the length of the wrench increases its load 
point deflection without increasing the maximum nominal 
bending stress at a constant applied torque. Increasing 
the cross-sectional dimensions, however, reduces both 
the maximum bending stress and load point deflection.

These relationships introduce a geometric design trade-off 
between elastic deflection, mechanical safety factors, 
weight, and material cost.

Following several analytical design iterations, the 
following dimensions were selected:

$$
\boxed{
L=22\text{ in},
\qquad
h=0.50\text{ in},
\qquad
b=0.80\text{ in}
}
$$

**<u>MATLAB Evaluation</u>**

The same MATLAB script used to evaluate the baseline design 
was implemented with the updated material properties and 
geometric dimensions to evaluate the redesigned wrench's 
mechanical performance, safety factors, and environmental 
and economic considerations.

**------INPUT------**
<pre style="max-height: 450px; overflow: auto; border-radius: 8px;"><code id="matlab-design-code" class="language-matlab"></code></pre>

**To download the MATLAB script:** <a href="{{ '/assets/TorqueWrenchDesign_3270.m' | relative_url }}" download>Click Here</a>

**------OUTPUT------**
<pre id="matlab-design-output" style="padding: 20px; border-radius: 8px; overflow: auto;"></pre>

<script>
fetch("{{ '/assets/TorqueWrenchDesign_3270.m' | relative_url }}")
  .then(response => {
    if (!response.ok) throw new Error("File not found");
    return response.text();
  })
  .then(data => {
    const code = document.getElementById("matlab-design-code");
    code.textContent = data;
    if (window.hljs) hljs.highlightElement(code);
  })
  .catch(() => {
    document.getElementById("matlab-design-code").textContent =
      "MATLAB script could not be loaded.";
  });

fetch("{{ '/assets/TorqueWrenchDesign_Output.txt' | relative_url }}")
  .then(response => {
    if (!response.ok) throw new Error("File not found");
    return response.text();
  })
  .then(data => {
    document.getElementById("matlab-design-output").textContent = data;
  })
  .catch(() => {
    document.getElementById("matlab-design-output").textContent =
      "MATLAB output could not be loaded.";
  });
</script>

As seen above, the maximum normal stress and load point 
deflection obtained from the analytical calculations are:

$$
\boxed{\sigma_{\max}=18.00\ \text{ksi}}
\qquad
\boxed{u=1.076\ \text{in}}
$$

The corresponding mechanical safety factors are:

$$
\boxed{X_o=2.8}
\qquad
\boxed{X_K=5.90}
\qquad
\boxed{X_S=1.89}
$$

Furthermore, the estimated weight and material cost of 
the redesigned wrench handle are:

$$
\boxed{W=0.90\ \text{lb}}
\qquad
\boxed{C_{\text{material}}=\$2.58}
$$

The redesigned geometry satisfies all four mechanical 
design requirements according to the analytical model 
while reducing both weight and material cost relative 
to the baseline design.

Unlike the baseline design, which failed to satisfy the 
minimum deflection and fracture safety factor requirements, 
the redesigned wrench provides sufficient elastic 
deflection while maintaining adequate analytical safety 
factors against yielding, fracture, and fatigue.

The selected dimensions were therefore carried forward 
into Fusion 360 for three-dimensional CAD modeling and 
subsequent finite element analysis in ANSYS to evaluate 
the effects of the actual geometry and localized stress 
concentrations.

<br>

#### Final Torque Wrench Design

Following material selection and geometric optimization in MATLAB, the final torque wrench design was modeled in Fusion 360 using Aluminum 7475. The optimized geometry was selected to satisfy the established analytical design requirements while reducing the overall weight and material cost of the wrench.

A 0.03-inch fillet was incorporated at the transition between the square drive and handle to reduce localized stress concentrations. Small fillets were also incorporated along the longitudinal edges of the handle.

<strong><u>CAD Model</u></strong>

<div style="display: flex; justify-content: center; margin-bottom: 20px;">

  <div style="width: 96%; text-align: center;">
    <img src="{{ '/assets/images/torque_wrench_CAD.png' | relative_url }}" style="width: 100%; display: block; margin-bottom: 8px;">
    <span style="font-weight: bold; font-size: 0.75em; display: block; line-height: 1.2;">
      Figure 7: Final Torque Wrench CAD Model
    </span>
  </div>

</div>

<div style="display: flex; justify-content: center; margin-bottom: 20px;">

  <div style="width: 96%; text-align: center;">
    <img src="{{ '/assets/images/torque_wrench_CAD_zoomed.png' | relative_url }}" style="width: 100%; display: block; margin-bottom: 8px;">
    <span style="font-weight: bold; font-size: 0.75em; display: block; line-height: 1.2;">
      Figure 8: Zoomed View of Square Drive and Fillet
    </span>
  </div>

</div>

<div style="display: flex; justify-content: center; margin-bottom: 20px;">

  <div style="width: 96%; text-align: center;">
    <img src="{{ '/assets/images/torque_wrench_CAD_dimensions.png' | relative_url }}" style="width: 100%; display: block; margin-bottom: 8px;">
    <span style="font-weight: bold; font-size: 0.75em; display: block; line-height: 1.2;">
      Figure 9: Dimensioned Drawing of Final Torque Wrench Design (inches)
    </span>
  </div>

</div>

The final design has the following geometric parameters:

<div class="material-table-container" markdown="1">

| Geometric Parameter | Value |
|---|---:|
| Effective Handle Length, $L$ | 22 in |
| Overall Handle Length | 23 in |
| Handle Height, $h$ (bending dimension) | 0.50 in |
| Handle Width, $b$ | 0.80 in |
| Square Drive Size | 0.375 in |
| Square Drive Height | 0.50 in |
| Drive-to-Handle Fillet Radius | 0.03 in |

</div>

<span style="font-weight: bold; font-size: 0.75em; display: block; line-height: 1.2; text-align: center; margin-bottom: 20px;">
  Table 3: Final Torque Wrench Geometry
</span>

The overall handle length is one inch greater than the effective handle length to accommodate the positioning of the square drive. The effective length is measured from the center of the square drive to the location of the applied force.

<br>

<strong><u>Material Properties</u></strong>

Aluminum 7475 was selected following material screening in Granta and geometric optimization in MATLAB. Its relatively low density, high strength, and favorable fracture toughness make it an attractive candidate for a lightweight torque wrench. Its lower elastic modulus relative to steel also allows for greater elastic deflection, which is desirable for a horizontally indicating torque wrench.

<div class="material-table-container" markdown="1">

| Material Property | Value |
|---|---:|
| Material | Aluminum 7475-T7351 |
| Elastic Modulus, $E$ | 10.8 × 10⁶ psi |
| Yield Strength | 50,000 psi |
| Fracture Toughness | 42,200 psi√in |
| Fatigue Strength at 10⁵ Cycles | 34,000 psi |
| Density, $\rho$ | 0.102 lb/in³ |
| Material Price | \$2.87/lb |

</div>

<span style="font-weight: bold; font-size: 0.75em; display: block; line-height: 1.2; text-align: center; margin-bottom: 20px;">
  Table 4: Final Design Material Properties
</span>

<br>

#### Finite Element Analysis of Final Design

The optimized CAD model was imported into ANSYS to evaluate its structural response under the rated torque of 600 in-lbf. Unlike the simplified analytical cantilever beam model, the finite element model accounts for the three-dimensional geometry of the square drive, handle, and filleted transitions.

<strong><u>Loads and Boundary Conditions</u></strong>

A displacement boundary condition was applied to the square drive to constrain translation in all three coordinate directions, representing the restraint provided by the fastener and socket during operation.

<div style="display: flex; justify-content: center; margin-bottom: 20px;">

  <div style="width: 96%; text-align: center;">
    <img src="{{ '/assets/images/torque_wrench_design_displacement.png' | relative_url }}" style="width: 100%; display: block; margin-bottom: 8px;">
    <span style="font-weight: bold; font-size: 0.75em; display: block; line-height: 1.2;">
      Figure 10: Final Design Displacement Boundary Condition
    </span>
  </div>

</div>

A force was applied to the end face of the handle in the positive global X-direction, perpendicular to the longitudinal axis of the wrench. The applied force was determined using the rated torque and effective handle length.

$$
T = PL
\quad \Longrightarrow \quad
P = \frac{T}{L}
$$

$$
P = \frac{600}{22}
\quad \Longrightarrow \quad
\boxed{P = 27.273 \text{ lbf}}
$$

<div style="display: flex; justify-content: center; margin-bottom: 20px;">

  <div style="width: 96%; text-align: center;">
    <img src="{{ '/assets/images/torque_wrench_design_force.png' | relative_url }}" style="width: 100%; display: block; margin-bottom: 8px;">
    <span style="font-weight: bold; font-size: 0.75em; display: block; line-height: 1.2;">
      Figure 11: Final Design Applied Force
    </span>
  </div>

</div>

<br>

<strong><u>FEM Normal Stress Results</u></strong>

The longitudinal normal stress was evaluated in the global Z-direction, corresponding to the longitudinal axis of the torque wrench in ANSYS.

<div style="display: flex; justify-content: center; margin-bottom: 20px;">

  <div style="width: 96%; text-align: center;">
    <img src="{{ '/assets/images/torque_wrench_design_stress.png' | relative_url }}" style="width: 100%; display: block; margin-bottom: 8px;">
    <span style="font-weight: bold; font-size: 0.75em; display: block; line-height: 1.2;">
      Figure 12: Final Design Longitudinal Normal Stress Distribution
    </span>
  </div>

</div>

<div style="display: flex; justify-content: center; margin-bottom: 20px;">

  <div style="width: 96%; text-align: center;">
    <img src="{{ '/assets/images/torque_wrench_design_zoomedstress.png' | relative_url }}" style="width: 100%; display: block; margin-bottom: 8px;">
    <span style="font-weight: bold; font-size: 0.75em; display: block; line-height: 1.2;">
      Figure 13: Zoomed View of Normal Stress Concentrations Near Square Drive
    </span>
  </div>

</div>

The maximum tensile and compressive longitudinal normal stresses obtained from ANSYS were:

$$
\boxed{\sigma_{\max,\text{FEM}} = 84,003 \text{ psi}}
$$

$$
\boxed{\sigma_{\min,\text{FEM}} = -80,627 \text{ psi}}
$$

The maximum normal stresses occur near the square drive, where the geometric transitions and applied displacement constraints contribute to localized stress concentrations.

<br>

<strong><u>FEM Deflection Results</u></strong>

<div style="display: flex; justify-content: center; margin-bottom: 20px;">

  <div style="width: 96%; text-align: center;">
    <img src="{{ '/assets/images/torque_wrench_design_deflection.png' | relative_url }}" style="width: 100%; display: block; margin-bottom: 8px;">
    <span style="font-weight: bold; font-size: 0.75em; display: block; line-height: 1.2;">
      Figure 14: Final Design Total Deformation
    </span>
  </div>

</div>

The maximum total deformation occurs at the free end of the torque wrench, as expected from the analytical cantilever beam model.

$$
\boxed{u_{\max,\text{FEM}} = 1.2712 \text{ in}}
$$

The FEM result exceeds the minimum required deflection of 1 inch, satisfying the established deflection requirement.

<br>

<strong><u>Comparison of Analytical and FEM Results</u></strong>

<div class="material-table-container" markdown="1">

| Parameter | Analytical Model | FEM Model |
|---|---:|---:|
| Maximum Normal Stress (psi) | 18,000 | 84,003 |
| Maximum Deflection (in) | 1.076 | 1.2712 |

</div>

<span style="font-weight: bold; font-size: 0.75em; display: block; line-height: 1.2; text-align: center; margin-bottom: 20px;">
  Table 5: Analytical and FEM Results Comparison
</span>

The analytical maximum normal stress was determined using the nominal bending stress equation derived previously.

$$
\sigma_{\max} = \frac{6T}{bh^2}
= \frac{6(600)}{(0.8)(0.5)^2}
$$

$$
\boxed{\sigma_{\max} = 18,000 \text{ psi}}
$$

The analytical deflection was similarly determined using the optimized geometric parameters and material properties.

$$
u = \frac{4TL^2}{Ebh^3}
= \frac{4(600)(22)^2}{(10.8 \times 10^6)(0.8)(0.5)^3}
$$

$$
\boxed{u = 1.076 \text{ in}}
$$

The FEM deflection is approximately 18.2% greater than the analytical prediction. This difference can be attributed to the simplified boundary conditions and uniform cross-sectional geometry assumed in the analytical model, which neglect the additional compliance associated with the square drive and its connection to the handle.

The FEM maximum normal stress is approximately 4.67 times greater than the nominal analytical bending stress. This difference is primarily associated with localized stress concentrations near the square drive that are not accounted for in the simplified cantilever beam model. The displacement constraints and interfaces between bodies may also influence the magnitude of the peak stress.

Although the optimized design satisfies the analytical design requirements and the FEM deflection requirement, the localized FEM stresses exceed the selected material's yield strength, indicating that further refinement and validation of the square drive geometry would be necessary before manufacturing. Additional mesh refinement, evaluation of von Mises stress, and investigation of the boundary conditions would help determine the significance of these localized stresses.

<br>

#### Environmental and Economic Considerations

<strong><u>Weight and Material Cost</u></strong>

Rather than approximating the volume of the torque wrench as a rectangular beam, the total volume of the final CAD model was obtained directly from the physical properties in Fusion 360. This accounts for the complete geometry of the handle, square drive, and fillets.

$$
\boxed{V = 9.263 \text{ in}^3}
$$

Using the density of Aluminum 7475 obtained from Granta, the total weight was calculated as follows:

$$
W = \rho V
\quad \Longrightarrow \quad
W = (0.102)(9.263)
$$

$$
\boxed{W = 0.945 \text{ lb}}
$$

Using the estimated material price of \$2.87 per pound, the total material cost was calculated as follows:

$$
C = W C_{\text{material}}
\quad \Longrightarrow \quad
C = (0.944826)(2.87)
$$

$$
\boxed{C = \$2.71}
$$

This cost represents the estimated raw material cost of the finished geometry and does not account for material waste, machining, labor, tooling, surface treatments, or assembly.

<br>

<strong><u>Recyclability, Machinability, and Corrosion Resistance</u></strong>

<div class="material-table-container" markdown="1">

| Property | Final Design |
|---|---|
| Recyclability | Recyclable |
| Machinability | Good (250 sfm) |
| Fresh Water Corrosion Resistance | Acceptable or better |
| Total Weight | 0.945 lb |
| Estimated Material Cost | \$2.71 |

</div>

<span style="font-weight: bold; font-size: 0.75em; display: block; line-height: 1.2; text-align: center; margin-bottom: 20px;">
  Table 6: Environmental and Economic Properties
</span>

Aluminum 7475 satisfies the environmental and manufacturing screening criteria established during material selection in Granta. Its recyclability allows the material to be recovered at the end of the product's service life, while its machinability makes conventional manufacturing methods feasible. Its corrosion resistance is also beneficial for maintaining the durability of the wrench when exposed to moisture during use.

Additional surface treatments could be considered to improve corrosion resistance and wear resistance, particularly around the square drive.

<br>

#### Reflection

<strong><u>1. What other environmental, economic, safety, or aesthetic factors would you consider in a design that you were going to manufacture and sell?</u></strong>

Beyond the factors considered in this project, I would evaluate the environmental impact of material extraction, manufacturing energy consumption, material waste, and the overall service life of the torque wrench. From an economic standpoint, I would consider machining costs, labor, tooling, production volume, and market competitiveness. I would also prioritize user safety through ergonomic handle design, reliable torque indication, and protection against unexpected failure. Surface finish, grip comfort, and overall appearance would also influence the marketability of the product.

<br>

<strong><u>2. What additional information, knowledge, and skills would you need to acquire to fully design, cost, and manufacture such a torque wrench?</u></strong>

I would need to develop a greater understanding of manufacturing processes, machining tolerances, heat treatments, and surface finishing techniques. Additionally, I would need to investigate the industry standards governing torque wrench accuracy, calibration, and safety. Further knowledge of fatigue testing, contact mechanics, and experimental validation would allow me to better evaluate the reliability of the square drive and handle. A more detailed understanding of manufacturing economics would also be necessary to accurately estimate the total production cost.

<br>

<strong><u>3. Beyond Google searching and AI queries, and if your job depended on it, how would you go about acquiring the requisite knowledge and skills and where might you find needed information?</u></strong>

I would seek guidance from experienced engineers, machinists, material suppliers, and other professionals with relevant industry experience. I would also consult engineering handbooks, peer-reviewed publications, manufacturer specifications, and industry standards published by organizations such as ASTM, ASME, and ISO. Additionally, I would pursue hands-on experience through prototyping, machining, and experimental testing to develop a better understanding of the relationship between theoretical engineering principles and practical manufacturing limitations.

<br>

<strong><u>4. As you consider the above questions, why do you think that lifelong learning is essential for engineers? How do you envision yourself approaching continuous learning throughout your career?</u></strong>

Lifelong learning is essential for engineers because technologies, materials, manufacturing processes, and industry standards are constantly evolving. This project demonstrated that even a seemingly simple mechanical component requires knowledge across multiple areas of engineering to develop a reliable and commercially viable product. Throughout my career, I envision myself continuously developing my technical skills by pursuing personal engineering projects, learning from experienced professionals, exploring new technologies, and seeking opportunities to apply my knowledge to unfamiliar problems. I believe that maintaining curiosity and a willingness to learn will be essential to my development as an engineer.