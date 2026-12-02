v {xschem version=3.4.4 file_version=1.2
* Copyright 2021 Stefan Frederik Schippers
* 
* Licensed under the Apache License, Version 2.0 (the "License");
* you may not use this file except in compliance with the License.
* You may obtain a copy of the License at
*
*     https://www.apache.org/licenses/LICENSE-2.0
*
* Unless required by applicable law or agreed to in writing, software
* distributed under the License is distributed on an "AS IS" BASIS,
* WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
* See the License for the specific language governing permissions and
* limitations under the License.

}
G {}
K {}
V {}
S {}
E {}
N 400 -350 400 -320 {
lab=Vout}
N 400 -290 410 -290 {
lab=GND}
N 410 -290 410 -260 {
lab=GND}
N 400 -260 410 -260 {
lab=GND}
N 400 -320 480 -320 {
lab=Vout}
N 400 -430 400 -410 {
lab=VDD}
N 410 -260 480 -260 {
lab=GND}
C {sky130_fd_pr/nfet_01v8.sym} 380 -290 0 0 {name=M1
W=1
L=1
nf=1 
mult=1
ad="'int((nf+1)/2) * W/nf * 0.29'" 
pd="'2*int((nf+1)/2) * (W/nf + 0.29)'"
as="'int((nf+2)/2) * W/nf * 0.29'" 
ps="'2*int((nf+2)/2) * (W/nf + 0.29)'"
nrd="'0.29 / W'" nrs="'0.29 / W'"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {lab_pin.sym} 360 -290 0 0 {name=p1 sig_type=std_logic lab=Vin
}
C {lab_pin.sym} 400 -430 2 0 {name=p2 sig_type=std_logic lab=VDD
}
C {vsource.sym} 230 -340 0 0 {name=VDD value=1.8 savecurrent=false}
C {gnd.sym} 230 -310 0 0 {name=l1 lab=GND}
C {gnd.sym} 400 -260 0 0 {name=l2 lab=GND}
C {lab_pin.sym} 230 -370 2 0 {name=p3 sig_type=std_logic lab=VDD
}
C {vsource.sym} 220 -220 0 0 {name=Vin value="1.3 AC 1" savecurrent=false}
C {gnd.sym} 220 -190 0 0 {name=l3 lab=GND}
C {lab_pin.sym} 220 -250 2 0 {name=p4 sig_type=std_logic lab=Vin
}
C {lab_pin.sym} 480 -320 2 0 {name=p5 sig_type=std_logic lab=Vout}
C {code_shown.sym} 470 -190 0 0 {name=spice only_toplevel=false value=".ac dec 100 1 100Meg"}
C {sky130_fd_pr/corner.sym} 580 -340 0 0 {name=CORNER only_toplevel=false corner=tt}
C {res.sym} 400 -380 0 0 {name=R1
value=18k
footprint=1206
device=resistor
m=1}
C {capa.sym} 480 -290 0 0 {name=Cload
m=1
value=1p
footprint=1206
device="ceramic capacitor"}
