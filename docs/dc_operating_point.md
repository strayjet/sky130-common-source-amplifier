# DC Operating-Point Analysis

## 1. Objective

The objective of the DC operating-point analysis is to establish a suitable bias condition for the NMOS common-source amplifier.

A valid operating point is necessary for small-signal amplification and subsequent AC analysis.

## 2. Circuit Conditions

| Parameter | Value |
|---|---:|
| Technology | SKY130 |
| NMOS model | `sky130_fd_pr__nfet_01v8` |
| Supply voltage | 1.8 V |
| Input DC bias | 1.3 V |
| Drain resistance | 18 kΩ |
| NMOS width | 1 µm |
| NMOS length | 1 µm |
| Temperature | 27 °C |
| Process corner | TT |

The NMOS source and bulk terminals are connected to ground.

## 3. Simulated Operating-Point Parameters

The following values were extracted from the ngspice operating-point analysis.

| Parameter | Symbol | Simulated value |
|---|---|---:|
| Drain current | $I_D$ | 49.6397 µA |
| Transconductance | $g_m$ | 122.794 µS |
| Output conductance | $g_{ds}$ | 4.53664 µS |
| Body transconductance | $g_{mbs}$ | 28.9177 µS |
| Gate-source voltage | $V_{GS}$ | 1.29233 V |
| Drain-source voltage | $V_{DS}$ | 0.891152 V |
| Threshold voltage | $V_{TH}$ | 0.61705 V |
| Saturation voltage | $V_{DSAT}$ | 0.509503 V |

## 4. Operating Region Verification

The transistor overdrive voltage is:

$$
V_{OV} = V_{GS} - V_{TH}
$$

$$
V_{OV} = 1.29233 - 0.61705
$$

$$
V_{OV} \approx 0.67528 \ \text{V}
$$

The simulator reports:

$$
V_{DS} = 0.891152 \ \text{V}
$$

$$
V_{DSAT} = 0.509503 \ \text{V}
$$

Since:

$$
V_{DS} > V_{DSAT}
$$

the transistor is operating in saturation according to the SKY130 compact model.

This is the desired operating region for the common-source amplifier.

## 5. Small-Signal Parameters

### Transconductance

$$
g_m = 122.794 \ \mu\text{S}
$$

Transconductance determines the change in drain current for a small change in gate-source voltage.

A larger transconductance generally allows greater voltage gain for a given effective drain resistance.

### Output Resistance

$$
r_o = \frac{1}{g_{ds}}
$$

$$
r_o = \frac{1}{4.53664 \times 10^{-6}}
$$

$$
r_o \approx 220.43 \ \text{k}\Omega
$$

The transistor's finite output resistance reduces the effective drain load. This affects the voltage gain.

## 6. Device Capacitances

The simulator also reported the following capacitance-matrix entries:

| Parameter | Value |
|---|---:|
| $c_{gg}$ | 5.76724 fF |
| $c_{gs}$ | -5.40523 fF |
| $c_{gd}$ | -0.02954 fF |
| $c_{gb}$ | -0.33247 fF |
| $c_{dd}$ | 0.03282 fF |
| $c_{ds}$ | 2.47565 fF |
| $c_{db}$ | -0.48107 fF |

These are entries of the compact model's capacitance matrix. They are not all independent positive physical capacitors. Negative signs arise from the charge-derivative and terminal-current convention.

The values show that transistor capacitances matter when you analyse high-frequency behaviour.

## 7. Conclusion

The operating-point analysis confirms that the NMOS is biased in saturation, with a drain current of approximately 49.64 µA and a transconductance of approximately 122.79 µS.

These values were subsequently used to estimate the small-signal voltage gain and compare analytical predictions with AC simulation results.

The operating-point analysis therefore provides the foundation for the amplifier's small-signal characterization.
