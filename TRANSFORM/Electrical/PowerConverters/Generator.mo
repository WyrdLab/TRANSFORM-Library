within TRANSFORM.Electrical.PowerConverters;
model Generator "Synchronous generator driven by a shaft"
  parameter SI.Efficiency eta=1.0 "Power given out per power taken in, in both directions; with 0 there is no electrical power";
  parameter SI.MomentOfInertia J=0 "Moment of inertia, 0 to neglect it";
  parameter Integer nPoles(min=1)=2 "# of pole pairs, half the # of poles";
  parameter SI.Frequency f_start=60 "Start frequency, which gives the start speed of the shaft"
    annotation (Dialog(tab="Initialization"));
  /* Assumptions */
  parameter Modelica.Fluid.Types.Dynamics momentumDynamics=
    Modelica.Fluid.Types.Dynamics.DynamicFreeInitial
    "Formulation of the momentum balance of the shaft, SteadyState to neglect J"
    annotation(Evaluate=true, Dialog(tab = "Assumptions", group="Dynamics"));
  SI.Power Q_mech "Power from the shaft";
  SI.Power Q_elec "Electrical power delivered at the port";
  SI.Power Q_loss "Power that speeds up the inertia J";
  SI.Torque tau "Torque at the shaft";
  SI.AngularVelocity omega_m(start=2*Modelica.Constants.pi*
        f_start/nPoles) "Angular velocity of the shaft";
  SI.AngularVelocity omega_e "Angular frequency of the electrical side";
  Modelica.Units.NonSI.AngularVelocity_rpm shaft_rpm=
      Modelica.Units.Conversions.to_rpm(omega_m) "Shaft rotational speed";
  SI.Frequency f "Electrical frequency";
  Interfaces.ElectricalPowerPort_Flow port "Electrical port" annotation (Placement(transformation(
          extent={{90,-10},{110,10}}, rotation=0), iconTransformation(extent={{90,-10},
            {110,10}})));
  Modelica.Mechanics.Rotational.Interfaces.Flange_a shaft(phi(start=0)) "Shaft that drives the generator" annotation (Placement(
        transformation(extent={{-110,-10},{-90,10}}, rotation=0),
        iconTransformation(extent={{-110,-10},{-90,10}})));
protected
  parameter SI.Frequency f_initial(fixed=false, start=f_start) "Frequency at the start";
initial equation
  f_initial = f;
  if momentumDynamics == Modelica.Fluid.Types.Dynamics.SteadyStateInitial then
    der(omega_m) = 0;
  end if;
equation
  // A message and no initial equation for the speed: at a source of fixed frequency that is one too many, and Dymola then stops.
  // It reads f_initial: with the speed itself in an assert or algorithm at the start, tools can lose its start value and begin at 0.
  assert(momentumDynamics <> Modelica.Fluid.Types.Dynamics.FixedInitial or abs(f_initial - f_start) <= 1e-3*abs(f_start),
    "The generator starts at " + String(f_initial) + " Hz and not at f_start = " + String(f_start) + " Hz: another component or start value sets the speed.",
    level=AssertionLevel.warning);
  assert(eta >= 0 and eta <= 1, "The efficiency eta of the generator is " + String(eta) + ". Set it from 0 to 1.");
  assert(nPoles >= 1, "The number of pole pairs nPoles of the generator is " + String(nPoles) + ". Set it to 1 or more.");
  omega_m =der(shaft.phi)   "Mechanical boundary condition";
  omega_e = omega_m*nPoles;
  f = omega_e/(2*Modelica.Constants.pi) "Electrical frequency";
  Q_mech = omega_m*tau;
  if momentumDynamics == Modelica.Fluid.Types.Dynamics.SteadyState then
    Q_loss = 0;
  elseif J > 0 then
    Q_loss = J*der(omega_m)*omega_m;
  else
    Q_loss = 0;
  end if;
  // Energy balance: the power taken is larger than the power given by the factor 1/eta
  Q_elec = smooth(0, noEvent(if Q_mech - Q_loss >= 0 or eta <= 0 then eta*(Q_mech - Q_loss) else (Q_mech - Q_loss)/eta));
  // Boundary Conditions
  f =port.f;
  Q_elec =-port.W;
  tau =shaft.tau;
  annotation (defaultComponentName="generator",
    Icon(graphics={                          Line(points={{60,0},{90,0}},
          color={255,0,0},
          thickness=0.5),
        Rectangle(
          extent={{-102,6},{-60,-6}},
          lineColor={0,0,0},
          fillPattern=FillPattern.HorizontalCylinder,
          fillColor={160,160,164}),    Ellipse(
              extent={{60,-60},{-60,60}},
              lineColor={0,0,0},
              lineThickness=0.5,
              fillColor={255,255,255},
              fillPattern=FillPattern.Solid),
                         Text(
              extent={{-26,24},{28,-28}},
              textColor={0,0,0},
              textString="G"),
        Text(
          extent={{-149,-68},{151,-108}},
          textColor={238,46,47},
          textString="%name")}),
    Documentation(info="<html>
<p>Synchronous generator between a shaft and an electrical port, whose frequency is proportional to the shaft speed. Connected to a component that sets the frequency, such as <a href=\"modelica://TRANSFORM.Electrical.Grid\">Grid</a>, it holds the shaft at the matching speed. <a href=\"modelica://TRANSFORM.Electrical.PowerConverters.Generator_Basic\">Generator_Basic</a> holds a fixed speed and has no electrical port.</p>
<p>The frequency is <code>nPoles*omega_m/(2*pi)</code>, with <code>nPoles</code> the number of pole pairs: at 60 Hz a machine with 2 poles (<code>nPoles = 1</code>) turns at 3600 rpm, one with 4 poles (<code>nPoles = 2</code>) at 1800 rpm.</p>
<p>If the grid drives the shaft at a constant speed, both powers are negative and the grid gives more than the shaft takes: <code>Q_elec = Q_mech/eta</code>. An efficiency of 0 gives no electrical power and needs a grid without droop.</p>
<h4>Start and inertia</h4>
<p><code>momentumDynamics</code> chooses how the speed starts:</p>
<ul>
<li><code>DynamicFreeInitial</code> (default): the start speed is that of <code>f_start</code>, unless another component sets the speed or gives another start value.</li>
<li><code>FixedInitial</code>: the same, with a warning if the generator starts at another frequency.</li>
<li><code>SteadyStateInitial</code>: the speed does not change at the start.</li>
<li><code>SteadyState</code>: the inertia <code>J</code> is neglected all the time. The speed is then the one at which the powers of shaft, grid and load balance: that of the grid, or with a load alone the speed at which the shaft gives its power. A shaft of constant power and a load of constant power have no such speed.</li>
</ul>
<p>Where the grid fixes the frequency, it gives the start speed too: do not fix a speed with <code>fixed=true</code> there, neither <code>omega_m</code> nor that of a rotor on the shaft. At a load or a grid with droop, and with an inertia, <code>omega_m(fixed=true)</code> fixes the start speed.</p>
<h4>Use</h4>
<ul>
<li>Without a grid, connected to a load such as <a href=\"modelica://TRANSFORM.Electrical.Sources.PowerSource\">PowerSource</a>, the generator sets the frequency. Give it or its shaft an inertia, and a speed above zero at the start: at rest the torque is not defined.</li>
<li><code>J</code> is the inertia of the rotor. Leave it at 0 when the shaft holds an inertia that already includes it.</li>
</ul>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Electrical/PowerConverters/Generator.html\">Generator</a> (web page).</p>
</html>"));
end Generator;
