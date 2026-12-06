# NACA 4415 Airfoil — 2D CFD Aerodynamic Performance & Stall Flow Analysis

![Ansys Fluent](https://img.shields.io/badge/Solver-Ansys%20Fluent-0072BD?style=flat-square)
![Turbulence Model](https://img.shields.io/badge/Model-SST%20k--%CF%89%20(2D%20RANS)-0099CC?style=flat-square)
![Reynolds Number](https://img.shields.io/badge/Re-6%20%C3%97%2010%E2%81%B6-0D223A?style=flat-square)
![MATLAB](https://img.shields.io/badge/Post--Processing-MATLAB-D95319?style=flat-square)
![License](https://img.shields.io/badge/License-MIT-green?style=flat-square)

Two-dimensional steady RANS Computational Fluid Dynamics (CFD) investigation of the cambered **NACA 4415** airfoil across six angles of attack (α = 0°–22°) at Re = 6 × 10<sup>6</sup>, covering linear lift characteristics, maximum lift (C<sub>L,max</sub>), surface pressure (C<sub>p</sub>) recovery, trailing-edge boundary-layer separation, and deep stall recirculation dynamics.

📄 **[Read the Full Technical Report (PDF)](NACA_4415_Aerodynamic_Analysis_Report_Yakup_Mert-v3%20%281%29.pdf)**

---

## Numerical Setup

| Parameter | Specification |
| :--- | :--- |
| **Airfoil & Chord (c)** | NACA 4415 (4% camber at 40% chord, 15% thickness), c = 1.0 m |
| **Flow Conditions** | Re = 6 × 10<sup>6</sup>, V<sub>∞</sub> = 87.64 m/s, M ≈ 0.26 (Incompressible) |
| **Air Properties (Sea Level)** | ρ = 1.225 kg/m<sup>3</sup>, μ = 1.7894 × 10<sup>−5</sup> Pa·s |
| **Domain & Mesh** | 2D C-type structured quadrilateral mesh — 360,000 cells (361,700 nodes) |
| **Solver & Turbulence Model** | Ansys Fluent, Double-Precision, Pressure-Based, Coupled, SST k–ω |
| **Convergence Criterion** | 10<sup>−6</sup> residuals (last 100-iteration mean for post-stall vortex shedding) |

---

## Key Aerodynamic Results

| Angle of Attack, α (°) | Lift Coefficient (C<sub>L</sub>) | Drag Coefficient (C<sub>D</sub>) | L/D Ratio | Flow Regime |
| :---: | :---: | :---: | :---: | :--- |
| 0 | 0.4005 | 0.00953 | 42.0 | Linear attached (low α) |
| 8 | 1.2041 | 0.01534 | **78.5** | Linear attached (peak tested L/D) |
| 12 | 1.5257 | 0.02276 | 67.0 | End of linear regime / separation onset |
| **16** | **1.7036** | **0.03914** | **43.5** | **C<sub>L,max</sub> (Stall limit)** |
| 20\* | 1.5513 | 0.07896 | 19.6 | Post-stall |
| 22\* | 1.4017 | 0.11719 | 12.0 | Deep stall |

*\*Arithmetic mean of the last 100 iterations due to periodic post-stall vortex shedding.*

### Main Findings
- **Linear Lift & Camber Effect:** Positive zero-incidence lift (C<sub>L,0</sub> = 0.4005) and a linear lift slope (≈ 0.100 deg<sup>−1</sup>) through α = 8°, peaking at α = 16° (C<sub>L,max</sub> = 1.7036).
- **Surface Pressure (C<sub>p</sub>) Collapse:** Deep stall at α = 22° triggers complete separation near x/c ≈ 0.32, flattening the upper-surface distribution into a constant-pressure plateau (C<sub>p</sub> ≈ −0.40) and driving a >5× surge in pressure drag relative to α = 12°.
- **Recirculation Zone Growth:** CFD-Post streamlines capture progressive trailing-edge stall—evolving from a compact aft bubble at α = 16° (x/c ≈ 0.70–1.00) into a massive dual-vortex structure spanning two-thirds of the upper surface and ≈ 1c downstream at α = 22°.

---

## Visual Highlights

### Aerodynamic Polars (C<sub>L</sub>–α & C<sub>D</sub>–α)
| Lift Polar (C<sub>L</sub>–α) | Drag Polar (C<sub>D</sub>–α) |
| :---: | :---: |
| ![CL vs Alpha](CL_alpha.png) | ![CD vs Alpha](CD_alpha.png) |

### Surface Pressure Distributions (C<sub>p</sub>)
| Linear Regime (α = 0° vs. 8°) | Pre-Stall vs. Post-Stall (α = 12° vs. 22°) |
| :---: | :---: |
| ![Cp Linear](Cp_linear_0_8.png) | ![Cp Stall](Cp_stall_12_22.png) |

### Velocity Contours & Streamlines (0–250 m/s)
| Stall Limit (α = 16°) — Velocity Contour | Deep Stall (α = 22°) — Velocity Contour |
| :---: | :---: |
| ![Velocity 16 deg](velocity_countur/velocity_16.png) | ![Velocity 22 deg](velocity_countur/velocity_22.png) |

| Stall Limit (α = 16°) — Streamlines | Deep Stall (α = 22°) — Streamlines |
| :---: | :---: |
| ![Streamline 16 deg](streamline/streamline_16.png) | ![Streamline 22 deg](streamline/streamline_22.png) |

*(Contours and streamlines for all six angles α = 0°, 8°, 12°, 16°, 20°, 22° are available in [`velocity_countur/`](velocity_countur/) and [`streamline/`](streamline/).)*

---

## Repository Structure

```text
naca4415-cfd-aerodynamic-analysis/
├── NACA_4415_Aerodynamic_Analysis_Report_Yakup_Mert-v3 (1).pdf
├── velocity_countur/        # Fluent velocity magnitude contours (0°–22°, 0–250 m/s)
├── streamline/              # CFD-Post streamline visualizations (0°–22°)
├── Cl_Cd_alpha.m            # MATLAB script for CL–α and CD–α polars
├── plot_Cp.m                # MATLAB script for surface Cp distribution comparisons
├── naca4415-il.txt          # NACA 4415 airfoil coordinate dataset
├── CL_alpha.png             # Lift coefficient curve
├── CD_alpha.png             # Drag coefficient curve
├── Cp_linear_0_8.png        # Surface Cp plot (linear regime)
├── Cp_stall_12_22.png       # Surface Cp plot (pre-stall vs. post-stall)
├── LICENSE                  # MIT License
└── README.md
```

---

## Author

**Yakup Mert** — Aerospace Engineer  
Faculty of Aeronautics and Astronautics, Tarsus University
