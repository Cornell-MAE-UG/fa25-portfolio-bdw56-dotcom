---
layout: project
title: Sailboat Heading Control System
description: End of the class systems dynamics group project for university fifth semester engineering course
technologies: [MATLAB, Google Drawings, Google Docs]
image: /assets/images/sailboat2.png
published: true
---
**Class:** Cornell University MAE 3260 System Dynamics
<br>

**Team:** Bennett Wehibe, Ethan Moger, Alix Martini, and Flavia Capet

<br>
<br>
<br>
<br>

### Overview
We have selected to analyze sailboat autopilot via a heading control system. We chose this system because it incorporates many of the topics we have discussed in class: modeling a system with disturbance, developing closed loop control, and optimizing the control parameters for desired outcome. Furthermore, we found the topic interesting. To analyze the systems, we will derive the governing equations of motion, linearize them, determine the ideal controller logic, and formulate transfer-functions and state space for the closed system. Actuator constraints based on maximum angles will be implemented. From this, a block diagram, bode plot, and control optimization process will be completed utilizing MATLAB. The result will then be simulated in MATLAB to visualize the effectiveness of the control system.

<br>

### Project Report

<iframe
  src="{{ '/assets/MAE 3260 Final Group Work Report.pdf' | relative_url }}"
  width="100%"
  height="600px"
  style="border: none;">
</iframe>

**To open and download in PDF format:** [Click Here]({{ "/assets/MAE 3260 Final Group Work Report.pdf" | relative_url }})

<br>

### Simulation Result

<video width="100%" controls playsinline
  style="border-radius: 8px;">
  <source src="{{ '/assets/simulation.mp4' | relative_url }}"
    type="video/mp4">
  Your browser does not support this video.
</video>

**To download in MP4 format:** <a href="{{ '/assets/simulation.mp4' | relative_url }}" download>Click Here</a>

