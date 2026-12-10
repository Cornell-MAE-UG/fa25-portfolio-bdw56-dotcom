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

## Personal Design

### Material Selection – Ansys Granta EduPack

The initial M42 steel design failed to satisfy the minimum deflection and fracture safety factor requirements. Therefore, I used Ansys Granta EduPack (Level 3) to identify alternative materials that would increase the sensitivity of the torque wrench while maintaining sufficient resistance to yielding, fracture, and fatigue.

#### Establishing Material Performance Indices

The primary objective of the torque wrench is to maximize elastic deflection while satisfying the established mechanical constraints. Using the material selection methodology discussed in lecture, the first two material performance indices were derived for static failure and fracture.

**<u>Material Index 1 – Static Failure</u>**

Starting with the deflection and maximum bending stress equations:

$$
u=\frac{TL^2}{3EI}
\quad \Longrightarrow \quad
I=\frac{TL^2}{3Eu}
$$

$$
\sigma_{\max}=\frac{Th}{2I}
\quad \Longrightarrow \quad
\sigma_{\max}=\frac{3Euh}{2L^2}
$$

Applying the static safety factor constraint:

$$
\sigma_{\max}\leq\frac{\sigma_y}{X_o}
\quad \Longrightarrow \quad
u\leq\frac{2L^2}{3hX_o}
\left(\frac{\sigma_y}{E}\right)
$$

Therefore, to maximize deflection while preventing yielding, the following material index should be maximized:

$$
\boxed{M_1=\frac{\sigma_y}{E}}
$$

**<u>Material Index 2 – Fracture</u>**

Following a similar approach using the fracture mechanics constraint:

$$
K_I=1.12\sigma_{\max}\sqrt{\pi a}
\leq\frac{K_{IC}}{X_K}
$$

Substituting the maximum bending stress expression and rearranging:

$$
u\leq
\frac{2L^2}{3hX_K(1.12)\sqrt{\pi a}}
\left(\frac{K_{IC}}{E}\right)
$$

Therefore, to maximize deflection while preventing crack growth under the assumed fracture model:

$$
\boxed{M_2=\frac{K_{IC}}{E}}
$$

**<u>Material Index 3 – Fatigue</u>**

Although the first two material indices were established in lecture, an additional material index was developed to account for the fatigue constraint. Since the torque wrench experiences fully reversed loading ($R=-1$), the alternating stress is equivalent to the maximum bending stress.

$$
\sigma_a=\sigma_{\max}
\leq\frac{\sigma_f}{X_S}
$$

Following the same substitution and rearrangement process:

$$
u\leq\frac{2L^2}{3hX_S}
\left(\frac{\sigma_f}{E}\right)
$$

Therefore, the third material index to maximize is:

$$
\boxed{M_3=\frac{\sigma_f}{E}}
$$

where $\sigma_f$ represents the fatigue strength at the required design life of $10^5$ cycles.

Collectively, these three material indices favor materials capable of undergoing significant elastic deformation without experiencing yielding, fracture, or fatigue failure. They serve as initial material screening criteria before further geometric optimization.

#### Material Screening Process

Using Ansys Granta EduPack, I progressively narrowed the material database through three types of selection stages:

- **Tree Selection:** Restricted the material database to relevant metallic material families suitable for the structural application.
- **Limit Selection:** Filtered materials based on practical design considerations, including corrosion resistance, machinability, and recyclability.
- **Graphical Selection:** Compared the remaining materials using the three established material performance indices.

Since each material index takes the form of a mechanical strength property divided by Young's modulus, rearranging and taking the logarithm produces:

$$
M=\frac{Y}{E}
\quad \Longrightarrow \quad
\log(Y)=\log(E)+\log(M)
$$

Consequently, each material index can be represented by a selection line with a slope of 1 on a logarithmic material property chart. Materials located above the selection line possess higher material index values and are therefore more desirable for maximizing elastic deflection relative to the corresponding failure constraint.

#### Graphical Material Selection

**<u>Stage 1 – Resistance to Yielding</u>**

$$
M_1=\frac{\sigma_y}{E}
\quad \Longrightarrow \quad
\sigma_y=M_1E
$$

<div style="text-align:center; margin:20px 0;">
  <img src="{{ '/assets/images/torque_granta_yield.png' | relative_url }}"
       alt="Yield strength versus Young's modulus"
       style="width:95%; border-radius:6px;">
  <p style="font-size:0.9em; color:gray;">
    Figure: Yield strength versus Young's modulus with a
    slope-1 material selection line and six labeled candidate materials.
  </p>
</div>

Materials above the selection line exhibit a greater ratio of yield strength to Young's modulus, allowing for increased elastic deflection before yielding.

**<u>Stage 2 – Resistance to Fracture</u>**

$$
M_2=\frac{K_{IC}}{E}
\quad \Longrightarrow \quad
K_{IC}=M_2E
$$

<div style="text-align:center; margin:20px 0;">
  <img src="{{ '/assets/images/torque_granta_fracture.png' | relative_url }}"
       alt="Fracture toughness versus Young's modulus"
       style="width:95%; border-radius:6px;">
  <p style="font-size:0.9em; color:gray;">
    Figure: Fracture toughness versus Young's modulus with a
    slope-1 material selection line and six labeled candidate materials.
  </p>
</div>

Materials above the selection line possess greater fracture toughness relative to their stiffness, allowing for increased deflection while maintaining resistance to crack growth.

**<u>Stage 3 – Resistance to Fatigue</u>**

$$
M_3=\frac{\sigma_f}{E}
\quad \Longrightarrow \quad
\sigma_f=M_3E
$$

<div style="text-align:center; margin:20px 0;">
  <img src="{{ '/assets/images/torque_granta_fatigue.png' | relative_url }}"
       alt="Fatigue strength versus Young's modulus"
       style="width:95%; border-radius:6px;">
  <p style="font-size:0.9em; color:gray;">
    Figure: Fatigue strength at 10<sup>7</sup> cycles versus
    Young's modulus with a slope-1 material selection line
    and six labeled candidate materials.
  </p>
</div>

Materials above the selection line exhibit greater fatigue strength relative to their stiffness. Fatigue strength at $10^7$ cycles was used for initial graphical screening, while the fatigue strength model at $10^5$ cycles and $R=-1$ was used for the subsequent quantitative comparison to match the actual design requirements.

#### Candidate Material Comparison

Following the graphical screening process, six promising candidate materials were identified, consisting of three aluminum alloys and three titanium alloys. Their mechanical, physical, and economic properties were extracted from the Granta material database for further comparison.

<div style="overflow-x:auto;" markdown="1">

| Material | Young's Modulus (Mpsi) | Yield Strength (ksi) | Fracture Toughness (ksi√in) | Fatigue Strength at 10⁵ Cycles (ksi) | Density (lb/in³) | Price ($/lb) |
|:---|:---:|:---:|:---:|:---:|:---:|:---:|
| Al 7475-T7351 | 10.3–10.8 | 50–61.9 | 42.2–52 | ~34–46 | 0.100–0.102 | 2.57–2.87 |
| Al 7055-T7751 | 9.72–10.3 | 80.1–89.2 | 24–30 | ~45–56 | 0.103–0.105 | 2.64–2.93 |
| Al 7010-T7451 | 10.2–10.7 | 52.1–61.9 | 22.8–31.9 | ~39–51 | 0.101–0.103 | 2.59–2.89 |
| Ti-6Al-7Nb | 14.5–16.0 | 130–131 | 61.9–68.3 | ~96–102 | 0.163–0.164 | 15.6–17.9 |
| Ti-13Nb-13Zr | 11.1–11.8 | 114–133 | 58–59.6 | ~79–104 | 0.168–0.184 | 22.3–25.0 |
| Ti-12Mo-6Zr-2Fe | 9.16–13.1 | 130–157 | 80.1–83.7 | ~85–117 | 0.180–0.181 | 13.9–15.2 |

</div>

<p style="text-align:center; font-size:0.9em; color:gray;">
  Table: Mechanical, physical, and economic properties of the
  six candidate materials obtained from Ansys Granta EduPack.
  Fatigue strengths at 10<sup>5</sup> cycles were estimated
  from the corresponding fatigue strength model curves.
</p>

#### Final Material Selection

Although the titanium alloys demonstrated superior overall mechanical performance, their higher densities and material costs make them less economically attractive for this application. In particular, Ti-12Mo-6Zr-2Fe exhibited an excellent combination of high yield strength, fracture toughness, fatigue resistance, and relatively low Young's modulus.

However, the aluminum alloys provide substantial advantages in terms of weight and cost. Among the aluminum candidates, 7055-T7751 demonstrated the highest yield and fatigue strengths, while 7475-T7351 exhibited significantly greater fracture toughness.

Since fracture resistance was one of the primary limitations of the original M42 steel design, and considering the importance of minimizing weight and material cost, **Aluminum 7475-T7351** was selected as the initial material for further geometric optimization.

Its relatively low Young's modulus promotes elastic deflection, while its high fracture toughness provides improved resistance to crack growth. Furthermore, its low density and material price make it an economically attractive alternative to the original steel design.

The selected material will subsequently be evaluated using MATLAB to determine appropriate wrench dimensions that satisfy all deflection and safety factor requirements. The resulting geometry will then be modeled in Fusion 360 and validated through finite element analysis in Ansys.

