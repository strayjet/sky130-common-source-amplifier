# Simulation Results

## 1. Simulation Environment

| Parameter | Value |
|---|---|
| Process | SKY130 |
| PDK corner | TT (Typical-Typical) |
| Temperature | 27 °C |
| Simulator | ngspice 42 |
| Schematic editor | Xschem 3.4.4 |
| Supply voltage | 1.8 V |
| Input DC bias | 1.3 V |
| Input AC magnitude | 1 V |

## 2. DC Operating-Point Analysis

The input bias was set to 1.3 V to establish a suitable operating point for the NMOS common-source amplifier.

| Parameter | Simulated value |
|---|---:|
| Drain current ($I_D$) | 49.6397 µA |
| Transconductance ($g_m$) | 122.794 µS |
| Output conductance ($g_{ds}$) | 4.53664 µS |
| Gate-source voltage ($V_{GS}$) | 1.29233 V |
| Drain-source voltage ($V_{DS}$) | 0.891152 V |
| Threshold voltage ($V_{TH}$) | 0.61705 V |
| Saturation voltage ($V_{DSAT}$) | 0.509503 V |

The operating point satisfies $V_{DS} > V_{DSAT}$. This indicates saturation-region operation.

## 3. DC Transfer Characteristic

A DC sweep was performed by varying the input voltage from 0 V to 1.8 V in 10 mV increments.

Selected results:

| Input voltage | Output voltage |
|---:|---:|
| 0.50 V | 1.79915 V |
| 0.75 V | 1.73813 V |
| 1.00 V | 1.45609 V |
| 1.25 V | 1.00633 V |
| 1.30 V | 0.90649 V |
| 1.50 V | 0.58040 V |
| 1.80 V | 0.42192 V |

The output voltage decreases as the input voltage increases. This demonstrates the inverting behaviour of the common-source configuration.

![DC transfer characteristic](dc/dc_sweep.png)

## 4. AC Analysis

An AC sweep was performed from 1 Hz to 100 MHz using 100 points per decade.

The input source was assigned an AC magnitude of 1 V.

### Low-Frequency Gain

| Measurement | Result |
|---|---:|
| Voltage gain magnitude | 1.997568 V/V |
| Gain in decibels | 6.010032 dB |
| Phase | 3.141593 rad |
| Phase in degrees | 180° |

The measured phase confirms the expected inversion of the common-source amplifier.

### -3 dB Bandwidth

The reference gain was:

$$
A_{v0} = 6.010032 \ \text{dB}
$$

The -3 dB target was:

$$
A_{-3\text{dB}} = 3.010032 \ \text{dB}
$$

Two measured points around the crossing were:

| Frequency | Gain |
|---:|---:|
| 7.943282 MHz | 3.722506 dB |
| 10 MHz | 2.790070 dB |

Log-frequency interpolation gives an estimated bandwidth of:

$$
\boxed{f_{-3\text{dB}} \approx 9.47 \ \text{MHz}}
$$

![AC gain response](ac/gain_response.png)

![AC phase response](ac/phase_response.png)

## 5. Summary

| Performance parameter | Result |
|---|---:|
| Low-frequency gain | 6.010 dB |
| Voltage gain magnitude | 1.998 V/V |
| Phase inversion | 180° |
| Estimated -3 dB bandwidth | 9.47 MHz |
| Drain current | 49.64 µA |

The results demonstrate successful DC biasing, small-signal amplification, and frequency-response characterization of the SKY130 NMOS common-source amplifier.

## 6. Simulation Artifacts

- DC transfer characteristic: `dc/dc_sweep.png`
- AC gain response: `ac/gain_response.png`
- AC phase response: `ac/phase_response.png`
