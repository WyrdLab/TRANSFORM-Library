---
title: Reactor core channel with fuel rods and kinetics
class: TRANSFORM.Nuclear.CoreSubchannels.Regions_3
kind: component
summary: These models join a coolant channel, the fuel rods it cools and the point kinetics of the reactor. They calculate the power, the temperatures in the rods and the coolant, and the feedback of both on the reactivity. The three classes differ in the layers of the rod.
limit: By default the cladding has the temperature of the coolant, because `HeatTransfer` is an ideal model. Choose a heat transfer model that calculates the film.
scope:
  code: Nominal power, water temperature, absorbers in the coolant
  calculation: No refinement recorded
  validation: No measurement compared yet
none:
  calculation: No refinement has been recorded. Repeat your case with twice the volumes `nV` and twice the nodes `nRs[1]` in the fuel, and compare the power and the highest fuel temperature.
  validation: No measurement of a reactor has been compared yet. The pages of the kinetics, the fuel rod and the pipe show what has been checked for the parts.
checks:
- kind: code
  what: "Power of cores with cladding, without and with a gap, 1 GW: steady start, and again 750 s after a control rod of 0.001 is back"
  reference: Nominal power
  test: TRANSFORMTest.Nuclear.CoreSubchannels.Regions_NominalPower
  vars: ["unitTests.x[2]", "unitTests.x[3]"]
  page: reactor-kinetics
- kind: code
  what: "Power of a core with bare fuel, 1 MW: steady start, and the first 2 s after a step of 0.001"
  reference: Nominal power, and point kinetics without feedback, integrated separately
  test: TRANSFORMTest.Nuclear.CoreSubchannels.Regions_NominalPower
  vars: ["unitTests.x[1]"]
  page: reactor-kinetics
- kind: code
  what: "Water temperature in the last volume of the two cores of 1 GW, and power of one rod"
  reference: Energy balance with the steam tables, by hand
  test: TRANSFORMTest.Nuclear.CoreSubchannels.Regions_NominalPower
  vars: ["unitTests.x[4]", "unitTests.x[5]", "unitTests.x[6]"]
  page: reactor-kinetics
- kind: code
  what: "Rise of the water temperature along seven volumes, with equal shares of the power and with a sine shape, bare fuel"
  reference: Energy balance, by hand
  test: TRANSFORMTest.Nuclear.CoreSubchannels.Regions_SevenVolumes
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]", "unitTests.x[4]", "unitTests.x[5]"]
  page: reactor-kinetics
- kind: code
  what: "Reactivity of two absorbers that enter with the water, and the loss of one of them, all three classes"
  reference: Number of atoms in the water, by hand
  test: TRANSFORMTest.Nuclear.CoreSubchannels.CoolantAbsorber_Channels
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]", "unitTests.x[4]", "unitTests.x[5]", "unitTests.x[6]", "unitTests.x[7]", "unitTests.x[8]", "unitTests.x[9]"]
  page: reactor-kinetics
not_covered: |
  - Measurements of a reactor.
  - A transient with feedback from fuel and coolant, against an independent calculation.
  - Decay heat and fission products inside these models. The pages of the [kinetics](../ReactorKinetics/PointKinetics_L1_powerBased.html) and the [fission products](../ReactorKinetics/Reactivity/FissionProducts.html) show their checks.
  - A coolant that boils.
---
## Choosing

| Rod | Class |
| --- | --- |
| Fuel, gap and cladding | `Regions_3` |
| Fuel and cladding, without a gap | `Regions_2` |
| Bare fuel, or a block that is heated and cooled at its surface | `Regions_1` |

For fuel that flows, build the core from a [pipe](../../Fluid/Pipes/GenericPipe_MultiTransferSurface.html) and `PointKinetics_L1_atomBased_external` of the [point kinetics](../ReactorKinetics/PointKinetics_L1_powerBased.html).

## Equations

{{figure core-loop | The parts of the model. All of them are inside one component.}}

The parts have their own pages: [point kinetics](../ReactorKinetics/PointKinetics_L1_powerBased.html), [fuel rod](../FuelModels/Regions_3_FD2DCyl.html), [pipe](../../Fluid/Pipes/GenericPipe_MultiTransferSurface.html) for the coolant, and [channel geometry](../ClosureRelations/Geometry/Models/CoreSubchannels/Assembly.html). This is how they are joined:

$$P_i = s_i\, Q_{total}, \qquad \sum_i s_i = 1$$

$$\rho = \rho_{input} + \alpha_f (\bar T_f - T_{f,ref}) + \alpha_c (\bar T_c - T_{c,ref}) + \rho_{abs}$$

$P_i$ is the power in the volume $i$ of all rods together, $s_i$ its share (`SF_start_power`) and $Q_{total}$ the power from fission and decay. $\bar T_f$ is the average temperature of the fuel by volume and $\bar T_c$ that of the coolant by mass. $\alpha_f$ and $\alpha_c$ are the coefficients `alpha_fuel` and `alpha_coolant`, and the reference temperatures are `Teffref_fuel` and `Teffref_coolant`. $\rho_{abs}$ stands for fission products and for substances in the coolant that absorb neutrons.

## Assumptions and limits

- **One power for the whole core.** The profile of the power along the channel does not change during a run.
- **Equal channels.** All channels have the same flow and the same power, and they do not exchange coolant. The hottest rod needs a second model, see [Use](#use).
- **Heat only in the fuel.** All power, also that of gamma rays, is made in region 1, evenly over its cross section.
- **Boiling.** The feedback follows the temperature of the coolant. Steam that forms at a constant boiling temperature changes no reactivity.
- **Gap.** Region 2 of `Regions_3` is a solid that conducts. Radiation and contact have to be part of the conductivity of its material.
- **Fuel in place.** The fuel and its precursors do not move.

## Use

### Rods, channels and power

- `nPins` in the geometry is the number of heated rods that **one** channel cools, `nParallel` the number of channels. Their product is the number of rods in the core. Give flow area and perimeter for one channel; the flow at the ports is that of all channels.
- `Q_nominal` and all other powers are those of the whole core. `Q_nominal` contains the decay heat.
- `SF_start_power` has one share for each volume, the first at `port_a`. A sum other than 1 stops the run with a message. The page on the [power profile](../PowerProfiles/GenericPowerProfile.html) shows how to calculate the shares.
- The channel is horizontal by default. For a vertical core with flow upward set `angle = Modelica.Constants.pi/2` in the geometry.

### Heat transfer

Choose `HeatTransfer`, for example [`Nus_SinglePhase_2Region`](../../Fluid/ClosureRelations/HeatTransfer/Models/DistributedPipe_1D_MultiTransferSurface/Nus_SinglePhase_2Region.html). In the example below the film adds 22 K in the hottest volume; with the default `Ideal` this part is missing, and the fuel is colder by the same amount. No message appears.

### Feedback

- `Teffref_fuel` and `Teffref_coolant` have no default. The feedback is zero at these temperatures.
- The average fuel temperature depends on the number of nodes in the fuel. With the default of 3 it is too low by 12.5 % of the average rise above the surface of the fuel, with 6 nodes by 2 %. Set `nRs`, for example `{6,3,3}`. In the example, 3 nodes give an average fuel temperature 18 K lower.

### Steady start

A core without a neutron source is steady only at a total reactivity of 0. The temperatures at nominal power are not known before the run, so let the tool find the reactivity that belongs to them, as in the example:

1. Declare `parameter Real rho_0(fixed=false, start=0)` and add it to `rho_input`.
2. Set `energyDynamics` and `energyDynamics_fuel` to `SteadyStateInitial`. The kinetics follow the fuel.
3. Add the initial equation `core.kinetics.Q_total = core.Q_nominal`. Without it nothing sets the level of the power, and it can start at zero.

Give start temperatures of the fuel, gap and cladding near those of operation. Their defaults are 20 °C.

### Decay heat, fission products and absorbers

- Decay heat and fission products are off by default. For a shutdown choose `Data_DH`, for xenon `Data_FP` with `SigmaF_start`. The volume of the fuel comes from the geometry.
- Trace substances of the coolant absorb neutrons with the cross-sections `sigmasA_add_start`. Their concentrations must be in atoms per kg.

### The hottest channel

Use a second model with `nParallel = 1` and `specifyPower = true`. Set `Q_fission_input` to the fission power of the core, divided by the number of channels and multiplied by the peak factor. Give both the same `Data_DH`.

## Example

A water-cooled core of 50 000 rods makes 3000 MW. At 100 s the control rods add a reactivity of 0.001. Copy the model into a new file and run it.

{{code core-subchannel.mo}}

The power settles at 3160 MW. The average fuel temperature rises from 967.1 K to 990.8 K and that of the water from 585.2 K to 586.2 K. By hand: these rises give a feedback of −0.000711 and −0.000288, together the 0.001 that the control rods added.
