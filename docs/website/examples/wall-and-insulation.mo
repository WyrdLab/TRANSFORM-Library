model InsulatedShell "Shell of 2 m length with insulation, heated by a fluid at 500 K"
  package Steel = TRANSFORM.Media.Solids.CustomSolids.Lambda_20_d_8000_cp_500;
  package Insulation = TRANSFORM.Media.Solids.CustomSolids.Lambda_0_33_d_1200_cp_500;
  import Modelica.Constants.pi;
  import Modelica.Fluid.Types.Dynamics;
  parameter Modelica.Units.SI.Area area = 2*pi*0.15*1 "Inner surface of one volume";

  TRANSFORM.HeatExchangers.Components.WallAndInsulationHX shell(
    nV=2,
    dlengths={1, 1},
    surfaceAreas={area, area},
    ths_wall={0.01, 0.01},
    ths_insulation={0.1, 0.1},
    Ts_ambient={293.15, 293.15},
    alphas_ambient={10, 10},
    redeclare package Material_wall = Steel,
    redeclare package Material_insulation = Insulation,
    energyDynamics_wall=Dynamics.FixedInitial,
    energyDynamics_insulation=Dynamics.FixedInitial,
    T_wall_start={293.15, 293.15});

  TRANSFORM.HeatAndMassTransfer.Resistances.Heat.Convection film[2](
    each surfaceArea=area, each alpha=500);
  TRANSFORM.HeatAndMassTransfer.BoundaryConditions.Heat.Temperature fluid[2](each T=500);

equation
  connect(fluid.port, film.port_a);
  connect(film.port_b, shell.port);
  annotation (experiment(StopTime=200000, Interval=100, Tolerance=1e-6));
end InsulatedShell;
