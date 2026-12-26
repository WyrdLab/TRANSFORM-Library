---
title: Control valves with a flow coefficient
class: TRANSFORM.Fluid.Valves.ValveIncompressible
kind: component
summary: These models give the mass flow through a control valve from its flow coefficient, its opening and the pressures on both sides. There is one model for liquids, one for gases and steam, and one for liquids that may boil in the valve.
limit: Only two of the three models calculate choking, the point from which a lower outlet pressure gives no more flow. With `ValveIncompressible` a choked valve passes too much, without a message.
scope:
  code: Water, air and hot water, choked and not choked
not_applicable:
  calculation: The valves are formulas. Nothing is divided in space.
none:
  validation: The equations are those of the standards for valve sizing [IEC60534]. No measurement of a valve has been compared yet. Compare the flow with the data sheet of your valve at two openings.
checks:
- kind: code
  what: "Mass flow through `ValveIncompressible`, water from 5 to 1 bar, opening 0 to 1, with an equal percentage, a quadratic and a constant characteristic"
  reference: Flow coefficient times the characteristic, by hand
  test: TRANSFORMTest.Fluid.Valves.Characteristics_OnOff
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]"]
  page: check-stop-valves
- kind: code
  what: "Mass flow through `ValveCompressible`, air of 6 bar against 1 to 8 bar: choked, not choked and backward; one valve with `Av`, one sized from an operating point"
  reference: Equations of the standard, by hand [IEC60534]
  test: TRANSFORMTest.Fluid.Valves.ValveCompressible_Choking
  vars: ["unitTests.x[1]", "unitTests.x[3]"]
  page: vaporizing-valve
- kind: code
  what: "The same with `Kv` and a critical ratio set by the opening, forward flow only"
  reference: The same
  test: TRANSFORMTest.Fluid.Valves.ValveCompressible_Choking
  vars: ["unitTests.x[2]"]
  page: vaporizing-valve
- kind: code
  what: "Mass flow through `ValveVaporizing` with `Av`, water of 20 bar and 450 K against 15 to 2 bar, not choked and choked"
  reference: Equations of the standard with the steam tables IAPWS-IF97, by hand [IEC60534]
  test: TRANSFORMTest.Fluid.Valves.ValveVaporizing_Choking
  vars: ["unitTests.x[1]"]
  page: vaporizing-valve
- kind: code
  what: "The same with `Kv` and a pressure recovery factor of 0.8"
  reference: The same
  test: TRANSFORMTest.Fluid.Valves.ValveVaporizing_Choking
  vars: ["unitTests.x[2]"]
  page: vaporizing-valve
- kind: code
  what: "Air through a `ValveCompressible` that closes, stays closed and opens, with a critical ratio that falls with the opening, almost to zero"
  reference: "Equations of the standard, by hand [IEC60534]"
  note: "Limit of the open valve. Half open it is 0.2 %, closed 10⁻⁹ kg/s."
  test: TRANSFORMTest.Fluid.Valves.Valves_Closing
  vars: ["unitTests.x[1]"]
  page: vaporizing-valve
- kind: code
  what: "Water through a `ValveVaporizing` with `use_Re = true`, same openings"
  reference: "The same"
  note: "Limit of the open valve. Half open it is 0.2 %, closed 10⁻⁹ kg/s."
  test: TRANSFORMTest.Fluid.Valves.Valves_Closing
  vars: ["unitTests.x[2]"]
  page: vaporizing-valve
- kind: code
  what: "Water through a `ValveIncompressible` without a value for `Av`, sized for an opening of 0.4, same openings"
  reference: "Flow coefficient times the opening, by hand"
  note: "Limit of the open valve. Half open it is 0.2 %, closed 10⁻⁹ kg/s."
  test: TRANSFORMTest.Fluid.Valves.Valves_Closing
  vars: ["unitTests.x[3]"]
  page: vaporizing-valve
not_covered: |
  - Measurements of a valve.
  - Two-phase fluid or steam at the inlet.
  - The flow coefficient `Cv`.
  - The delayed opening (`filteredOpening`), and `use_Re` in the two other models.
  - Reverse flow in `ValveVaporizing`, and blocked flow with `checkValve = true`.
references:
- {key: IEC60534, text: "IEC 60534-2-1 (earlier IEC 534) and ISA S.75, standards for the sizing of control valves."}
---
## Choosing

| Case | Class |
| --- | --- |
| Liquid that stays liquid; gas with a pressure drop below 20 % of the inlet pressure | `ValveIncompressible` |
| Gas or steam at any pressure drop, as long as nothing condenses | `ValveCompressible` |
| Liquid that may boil in the valve, such as hot water let down to a low pressure | `ValveVaporizing` |

For a valve without data see the [simple valves](ValveLinear.html), for one that only stops reverse flow the [check valve](CheckValve.html).

## Equations

All three models use

$$\dot m = \phi\, A_v \sqrt{\rho_1\, \Delta p}$$

$\dot m$ is the mass flow, $A_v$ the flow coefficient of the open valve, $\phi$ the characteristic of the opening (`valveCharacteristic`), $\rho_1$ the density at the inlet and $\Delta p = p_1 - p_2$ the pressure drop.

`ValveCompressible` limits the pressure drop ratio $x = \Delta p/p_1$ to its critical value $F_{xt}$, given by `Fxt_full`, and corrects for the expansion of the gas [IEC60534]:

$$\dot m = \phi\, A_v\, Y \sqrt{\rho_1\, p_1 \min(x, F_{xt})}, \qquad Y = 1 - \frac{\min(x, F_{xt})}{3\, F_{xt}}$$

`ValveVaporizing` limits the pressure drop to the value at which the liquid boils in the narrowest part of the flow [IEC60534]:

$$\Delta p_{max} = F_l^2 \left(p_1 - F_f\, p_{sat}\right), \qquad F_f = 0.96 - 0.28 \sqrt{p_{sat}/p_{crit}}$$

$F_l$ is the pressure recovery factor (`Fl_nominal`), $p_{sat}$ the saturation pressure at the inlet temperature and $p_{crit}$ the critical pressure of the fluid.

The equations are written for flow from `port_a` to `port_b`. In reverse flow, `ValveIncompressible` and `ValveCompressible` take pressure and density from `port_b` instead. The fluid leaves with the enthalpy it had at the inlet.

## Assumptions and limits

| Quantity | Range | Outside |
| --- | --- | --- |
| Gas in `ValveIncompressible` | Pressure drop below 20 % of the inlet pressure | The formula goes on. At 20 % it gives 15 % more flow than `ValveCompressible` with `Fxt_full = 0.5` |
| Fluid at `port_a` of `ValveVaporizing` | Liquid | With steam the flow is wrong and can go against the pressure. A warning says so. |
| Reverse flow | `ValveIncompressible`, `ValveCompressible` | `ValveVaporizing` lets fluid back without choking |
| Opening | 0 to 1 | Not limited. With a linear characteristic, 1.2 gives 20 % more flow than the open valve, and a negative opening turns the flow around |

- **One size on both sides.** The change of velocity between inlet and outlet is left out, and so are reducers.
- **Adiabatic, without a volume.** The valve stores neither mass nor heat.

## Use

### Choking

{{figure valve-choking | Flow against pressure drop at a fixed inlet pressure and opening. The lines follow the equations above; for water, the pressure recovery factor is 0.9, the default. 100 % stands for φ A_v √(ρ₁ p₁).}}

`Fxt_full` and `Fl_nominal` are on the data sheet of a valve, often as $x_T$ and $F_L$. The defaults are 0.5 and 0.9. For a gas, `Fxt_full` is $x_T$ times the ratio of its isentropic exponent to 1.4. `xtCharacteristic` and `FlCharacteristic` make the two values depend on the opening.

### Flow coefficient

`CvData` says which one you give:

| `CvData` | Set | Unit |
| --- | --- | --- |
| `Kv` | `Kv` | m³/h of cold water at 1 bar |
| `Cv` | `Cv` | US gallons per minute of water at 1 psi |
| `Av` | `Av` | m² |
| `OpPoint` (default, not for `ValveVaporizing`) | One operating point | |

- **`Kv`, `Cv` or `Av`:** without the chosen `Kv` or `Cv` the valve passes nothing, and a warning says so. Do not leave out `Av`: the valve then gets the size that `OpPoint` gives for a liquid, and a gas valve passes too little, by a third at a nominal $x$ of $F_{xt}$. `ValveVaporizing` stops with a message if its coefficient is missing. `dp_nominal` and `m_flow_nominal` are still needed; they set start values and the smoothing near zero flow, not the flow.
- **`OpPoint`:** the model finds the coefficient from `m_flow_nominal`, `dp_nominal`, `opening_nominal` and `rho_nominal`, and for `ValveCompressible` also from `p_nominal`.
- **Always set `rho_nominal` for steam and for gas under pressure.** Its default is the density at the default state of the medium, for water that of cold liquid. A steam valve sized for 10 kg/s at 60 bar and 300 °C then passes only 1.7 kg/s. While you use the default, a warning at the start says when the density at the inlet is more than 5 times larger or smaller:

```modelica
TRANSFORM.Fluid.Valves.ValveCompressible valve(
  redeclare package Medium = Medium,
  m_flow_nominal=10, dp_nominal=10e5, p_nominal=60e5,
  rho_nominal=Medium.density_pT(60e5, 573.15));
```

### Opening

| `valveCharacteristic` | Share of the flow coefficient at the opening $y$ |
| --- | --- |
| `linear` (default) | $y$ |
| `quadratic` | $y^2$ |
| `equalPercentage` | $R^{\,y-1}$ with the rangeability $R$ (20), and a straight line to zero below `delta` (0.01) |

All are in `TRANSFORM.Fluid.Valves.BaseClasses.ValveCharacteristics`. Change a value in the redeclaration: `equalPercentage(rangeability=50)`.

- **Slow drive:** `filteredOpening = true` delays the opening. A step is 99.6 % complete after `riseTime`. The valve then stays open by at least `leakageOpening` (0.001).
- **No reverse flow:** set `checkValve = true`. `allowFlowReversal = false` does not block it: the run stops with a message when the flow turns.
- **A closed valve** can cut a part of the circuit off from every given pressure. Give each part a boundary, or a volume if the density of the medium depends on the pressure.

## Example

A valve with a flow coefficient of 36 m³/h feeds a line that loses 2 bar at 10 kg/s. After 5 s it closes to half.

{{code valves.mo}}

The flow falls from 9.98 to 7.05 kg/s. At half opening the valve passes 71 % and not 50 %, because the smaller flow leaves it more of the 3 bar.

## Implementation

- **Near zero flow** the root is replaced by a smooth curve below `dp_small`, which is 0.0001 of `dp_nominal` by default. With `use_Re = true` the smooth range is widened to a Reynolds number of 4000. If the valve is sized from an operating point that lies in this range, a warning says so. Raise `dp_small` if the solver has trouble at a small pressure drop.
- **Conversion.** The factors for `Kv` and `Cv` are rounded; the flow is 0.3 % below the exact value for `Kv` and less than 0.1 % for `Cv`.
