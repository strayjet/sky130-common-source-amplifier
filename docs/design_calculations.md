# Common-Source Amplifier — Design Calculations

## 1. Circuit Topology

The circuit implements a resistively loaded NMOS common-source amplifier.

### Design Parameters

| Parameter | Value |
|---|---:|
| Supply voltage ($V_{DD}$) | 1.8 V |
| Drain resistance ($R_D$) | 18 kΩ |
| NMOS width ($W$) | 1 µm |
| NMOS length ($L$) | 1 µm |
| Input DC bias | 1.3 V |
| Output load capacitance ($C_L$) | 1 pF |

The source and bulk terminals are connected to ground.

## 2. DC Bias and Drain Current

The drain resistor converts the transistor drain current into an output voltage.

Applying Kirchhoff's voltage law:

$$
V_{DD} = I_D R_D + V_{out}
$$

Therefore:

$$
I_D = \frac{V_{DD} - V_{out}}{R_D}
$$

Using the simulated drain current:

$$
I_D = 49.6397 \ \mu\text{A}
$$

The corresponding resistor voltage drop is:

$$
V_{RD} = I_D R_D
$$

$$
V_{RD} = 49.6397 \ \mu\text{A} \times 18 \ \text{k}\Omega
$$

$$
\boxed{V_{RD} \approx 0.8935 \ \text{V}}
$$

Thus:

$$
V_{out} \approx 1.8 - 0.8935
$$

$$
\boxed{V_{out} \approx 0.9065 \ \text{V}}
$$

## 3. Transistor Operating Region

The simulated operating-point parameters were:

$$
V_{GS} = 1.29233 \ \text{V}
$$

$$
V_{TH} = 0.61705 \ \text{V}
$$

The gate overdrive voltage is approximately:

$$
V_{OV} = V_{GS} - V_{TH}
$$

$$
V_{OV} \approx 0.6753 \ \text{V}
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

the transistor operates in saturation according to the compact model's reported operating point.

## 4. Small-Signal Transconductance

Transconductance describes how much the drain current changes in response to a small change in gate-source voltage.

$$
g_m = \frac{\partial I_D}{\partial V_{GS}}
$$

The simulator reports:

$$
\boxed{g_m = 122.794 \ \mu\text{S}}
$$

This parameter directly influences the voltage gain of the common-source amplifier.

## 5. Output Resistance

The output resistance of the MOSFET can be estimated from its output conductance:

$$
r_o = \frac{1}{g_{ds}}
$$

Using:

$$
g_{ds} = 4.53664 \ \mu\text{S}
$$

$$
r_o = \frac{1}{4.53664 \times 10^{-6}}
$$

$$
\boxed{r_o \approx 220.43 \ \text{k}\Omega}
$$

The effective small-signal drain resistance is:

$$
R_{eff} = R_D \parallel r_o
$$

$$
R_{eff} = \frac{18 \times 220.43}{18 + 220.43} \ \text{k}\Omega
$$

$$
\boxed{R_{eff} \approx 16.64 \ \text{k}\Omega}
$$

## 6. Theoretical Voltage Gain

For a common-source amplifier with a resistive drain load:

$$
A_v \approx -g_m (R_D \parallel r_o)
$$

Substituting:

$$
A_v \approx -122.794 \times 10^{-6} \times 16.64 \times 10^{3}
$$

$$
\boxed{A_v \approx -2.04 \ \text{V/V}}
$$

The negative sign indicates phase inversion.

The corresponding gain magnitude in decibels is:

$$
A_v(\text{dB}) = 20 \log_{10} |A_v|
$$

$$
\boxed{A_v \approx 6.19 \ \text{dB}}
$$

The AC simulation measured:

$$
|A_v| = 1.997568 \ \text{V/V}
$$

$$
A_v = 6.010032 \ \text{dB}
$$

The analytical estimate and simulated result are in close agreement.

## 7. Estimated Output Pole and Bandwidth

The output load capacitor introduces a frequency-dependent impedance.

A first-order estimate of the output pole is:

$$
f_p \approx \frac{1}{2\pi R_{eff} C_L}
$$

Using:

$$
R_{eff} \approx 16.64 \ \text{k}\Omega
$$

$$
C_L = 1 \ \text{pF}
$$

$$
f_p \approx \frac{1}{2\pi (16.64 \times 10^{3})(1 \times 10^{-12})}
$$

$$
\boxed{f_p \approx 9.57 \ \text{MHz}}
$$

The simulated -3 dB bandwidth was approximately:

$$
\boxed{f_{-3\text{dB}} \approx 9.47 \ \text{MHz}}
$$

The estimate is close to the simulated result.

This calculation uses a simplified single-pole approximation. The actual circuit response depends on the transistor's capacitance matrix and other parasitic effects.

## 8. Conclusion

The analytical calculations predict a voltage gain of approximately 2.04 V/V and a characteristic output pole near 9.57 MHz.

The ngspice simulations measured approximately 2.00 V/V and a -3 dB bandwidth of 9.47 MHz.

The agreement demonstrates the usefulness of small-signal analysis for estimating circuit performance before relying on detailed SPICE simulation.
