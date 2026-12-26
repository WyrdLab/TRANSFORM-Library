---
title: Power profile from given shares
class: TRANSFORM.Nuclear.PowerProfiles.GenericPowerProfile
kind: component
summary: This block splits a total power over the volumes of a rod or channel. Each volume gets a constant share.
limit: The shares must add up to 1. Otherwise the volumes together get more or less than the total power. A warning says so from a difference of 0.001 on.
scope:
  code: Two shares of a power that changes
  validation: Does not apply, the shares are given
not_applicable:
  calculation: The block multiplies two numbers. Nothing is divided in space or time.
  validation: You give the shares. The block predicts nothing that could be measured.
checks:
- kind: code
  what: "Second and fourth of four unequal shares, power that falls from 5 MW to below zero"
  reference: Hand calculation
  test: TRANSFORMTest.Nuclear.Assembly_PowerProfile
  vars: ["unitTests.x[8]", "unitTests.x[9]"]
  page: reactor-kinetics
not_covered: |
  - How well a given profile fits a real reactor.
---
## Equations

$$P_i = s_i\, Q_{total}$$

$P_i$ (`Q_totalshaped[i]`) is the power of the volume $i$, $s_i$ (`Q_shape[i]`) its share and $Q_{total}$ (`Q_total`) the total power.

## Assumptions and limits

- The shares are constant during a run. For a profile that moves, use [`Blocks.ShapeFactor`](../../Blocks/SmoothTransition.html) with its input `dSF`.
- A share is a fraction of the total, not a peak factor. For `nNodes` equal volumes the share is $F_i$/`nNodes`, when $F_i$ is the average power of the volume over that of all volumes.

## Use

- By default all volumes get the same share.
- **From a table or a formula of the power per length:** put the values at the centers of the volumes in a vector `x` and set `Q_shape = x/sum(x)`. The sum is then 1. For volumes of unequal height, multiply each value by its height first.
- **Order:** the first share goes to the first volume. In the [fuel rod](../FuelModels/Regions_3_FD2DCyl.html) this is the lowest one, in a pipe the one at `port_a`.
- **Core channels** have this split inside: set `SF_start_power` of the [core channel](../CoreSubchannels/Regions_3.html) instead.

{{figure power-shares | Shares of a cosine profile. The line is the smooth profile, the bars the average of each volume. With few volumes the highest bar is below the peak of the profile.}}

## Example

Water at 0.3 kg/s is heated in a channel with eight volumes. The power has the shape of half a sine wave and doubles from 30 kW to 60 kW at 10 s. Copy the model into a new file and run it.

{{code power-profile.mo}}

At 60 kW the first volume gets 2284 W and the fourth 11 481 W. The water leaves at 347.80 K. By hand: 60 kW warm 0.3 kg/s with 4184 J/(kg·K) by 47.80 K.
