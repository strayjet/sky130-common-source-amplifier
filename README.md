# SKY130 NMOS Common-Source Amplifier

A transistor-level common-source amplifier designed and simulated using the SKY130 process design kit (PDK), Xschem, and ngspice.

This project is an introductory analog IC design exercise focused on MOSFET biasing, small-signal analysis, voltage gain, and frequency response. It serves as a foundation for a larger two-stage CMOS operational amplifier design.

## Table of Contents

- [Project Overview](#project-overview)
- [Circuit Specifications](#circuit-specifications)
- [Schematic](#schematic)
- [Simulation Environment](#simulation-environment)
- [DC Operating-Point Analysis](#dc-operating-point-analysis)
- [Small-Signal Analysis](#small-signal-analysis)
- [Frequency Response](#frequency-response)
- [Design Insights](#design-insights)
- [Project Status and Limitations](#project-status-and-limitations)
- [Future Work](#future-work)
- [Repository Structure](#repository-structure)
- [Acknowledgements](#acknowledgements)

## Project Overview

The circuit implements a resistively loaded NMOS common-source amplifier using a SKY130 transistor model.

The design process covers:

- Schematic capture using Xschem
- SKY130 PDK integration
- DC operating-point analysis
- DC transfer characteristic
- Small-signal parameter extraction
- AC gain and phase analysis
- Frequency-response and bandwidth characterization

## Circuit Specifications

| Parameter | Value |
|---|---:|
| Process | SKY130 |
| Supply voltage | 1.8 V |
| Topology | NMOS common-source |
| NMOS model | `sky130_fd_pr__nfet_01v8` |
| NMOS width | 1 µm |
| NMOS length | 1 µm |
| Drain resistance | 18 kΩ |
| Input DC bias | 1.3 V |
| Output load capacitance | 1 pF |

## Schematic

![Common-source amplifier schematic](schematic/cs_amplifier.png)

The NMOS transistor operates in a common-source configuration. A drain resistor converts changes in drain current into output voltage variations. The output capacitor represents a capacitive load.

## Simulation Environment

| Tool | Purpose |
|---|---|
| [Xschem](https://xschem.sourceforge.io/) | Schematic capture and SPICE netlist generation |
| [ngspice](https://ngspice.sourceforge.io/) | Circuit simulation |
| [SKY130 PDK](https://github.com/google/skywater-pdk) | Transistor models and process technology |

The simulations use the SKY130 transistor model at the typical-typical (TT) corner and a nominal temperature of 27 °C.

## DC Operating-Point Analysis

The input bias was selected to establish a suitable operating point in the saturation region.

| Parameter | Simulated value |
|---|---:|
| Drain current, $I_D$ | 49.64 µA |
| Transconductance, $g_m$ | 122.79 µS |
| Output conductance, $g_{ds}$ | 4.537 µS |
| Gate-source voltage, $V_{GS}$ | 1.292 V |
| Drain-source voltage, $V_{DS}$ | 0.891 V |
| Threshold voltage, $V_{TH}$ | 0.617 V |
| Saturation voltage, $V_{DSAT}$ | 0.510 V |

The simulated operating point satisfies:

$$
V_{DS} > V_{DSAT}
$$

This indicates saturation-region operation.

## Small-Signal Analysis

The low-frequency voltage gain was measured using AC analysis.

$$
A_v = \frac{V_{out}}{V_{in}}
$$

The measured gain magnitude was approximately:

$$
|A_v| = 1.998 \ \text{V/V}
$$

In decibels:

$$
A_v(\text{dB}) = 6.010 \ \text{dB}
$$

The phase at the lowest simulated frequency was approximately 180°, which shows the expected inversion of a common-source amplifier.

## Frequency Response

A 1 pF capacitive load was connected between the output and ground to investigate the effect of output loading.

The measured low-frequency gain was approximately 6.010 dB.

The -3 dB bandwidth was estimated by interpolating between two simulated points:

| Frequency | Gain |
|---:|---:|
| 7.943 MHz | 3.723 dB |
| 10 MHz | 2.790 dB |

This gives an estimated bandwidth of approximately:

$$
f_{-3\text{dB}} \approx 9.47 \ \text{MHz}
$$

![AC gain response](simulations/ac/gain_response.png)

## Design Insights

This exercise provided practical experience with several fundamental analog IC design concepts:

1. MOSFET DC biasing and saturation-region operation.
2. Transconductance and output conductance extraction.
3. Small-signal voltage gain estimation.
4. Phase inversion in common-source amplifiers.
5. Parasitic capacitances and frequency-dependent behaviour.
6. Capacitive loading and its influence on bandwidth.
7. Verification of analytical estimates using SPICE simulations.

## Project Status and Limitations

This project is an introductory transistor-level schematic and simulation exercise.

The following items have **not** been performed:

- [ ] Custom transistor-level layout
- [ ] Design Rule Check (DRC)
- [ ] Layout Versus Schematic (LVS)
- [ ] Parasitic extraction
- [ ] Post-layout simulation
- [ ] PVT corner analysis
- [ ] Monte Carlo analysis
- [ ] Noise characterization

These items will be explored in subsequent analog IC design projects.

## Future Work

This common-source amplifier serves as a starting point for a more comprehensive analog IC design project:

**Two-Stage CMOS Operational Amplifier using SKY130**

Planned work includes:

- Differential input stage
- Current-mirror biasing
- Active loads
- Miller compensation
- Stability analysis
- Layout
- Post-layout verification

## Repository Structure

```text
.
├── schematic/     # Xschem schematic and exported image
├── simulations/   # DC and AC simulation results
└── docs/          # Design calculations and analysis
```

## Acknowledgements

- [SkyWater SKY130 PDK](https://github.com/google/skywater-pdk)
- [Xschem](https://xschem.sourceforge.io/)
- [ngspice](https://ngspice.sourceforge.io/)

---

*Designed and simulated as part of an ongoing exploration of full-custom analog CMOS IC design.*
