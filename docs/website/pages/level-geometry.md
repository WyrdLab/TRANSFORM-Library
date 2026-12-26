---
title: Shape of a vessel with a level
class: TRANSFORM.Fluid.ClosureRelations.Geometry.Models.TwoVolume_withLevel.Cylinder
kind: component
summary: These parameter sets describe a closed cylinder with flat ends, upright or lying, that holds liquid below vapor. From the volume of the liquid they find the level and the areas that liquid, vapor and wall share.
limit: The level is that of a calm, flat surface. Bubbles in the liquid do not raise it.
scope:
  code: Level, areas and wall volume, upright and lying
  validation: Does not apply, the shape is given
not_applicable:
  calculation: The level follows from an equation. Nothing is divided in space or time.
none:
  validation: A shape has no measurement of its own.
checks:
- kind: code
  what: "Upright vessel that fills: level and wetted wall"
  reference: Hand calculation
  test: TRANSFORMTest.Fluid.Volumes.Geometry_CylinderVessels
  vars: ["unitTests.x[1]", "unitTests.x[2]"]
  page: vessel-shapes
- kind: code
  what: "Lying vessel that fills: level, wetted wall and liquid surface"
  reference: Segment of a circle, solved for the level outside Modelica
  test: TRANSFORMTest.Fluid.Volumes.Geometry_CylinderVessels
  vars: ["unitTests.x[3]", "unitTests.x[4]", "unitTests.x[5]"]
  page: vessel-shapes
- kind: code
  what: "Outer surface and volume of the wall"
  reference: Hand calculation
  test: TRANSFORMTest.Fluid.Volumes.Geometry_CylinderVessels
  vars: ["unitTests.x[6]", "unitTests.x[7]", "unitTests.x[8]"]
  page: vessel-shapes
- kind: code
  what: "Lying vessel with tubes inside: level, wetted wall, liquid surface, volume of the vapor at the start and areas of the tubes"
  reference: Segment of a circle, solved for the level outside Modelica, and hand calculation
  tests: [TRANSFORMTest.Fluid.Volumes.Geometry_Cylinders, TRANSFORMTest.Fluid.Volumes.Geometry_CylinderVessels]
  vars: ["Geometry_Cylinders: unitTests.x[5]"]
  page: vessel-shapes
not_covered: |
  - Vessels with round or conical ends.
references: []
---
HOLD
