model HeatedBody "Body that starts at the steady temperature of its heater power"
  parameter Real P_start=150 "Heater power at the start in W";
  TRANSFORM.Blocks.DataTable data(
    table=[0,20; 100,45; 200,80; 400,170]) "Power in W, steady temperature in degC";
  TRANSFORM.Blocks.Tables.CombiTable1Ds_start first(
    u_start=P_start, table=data.table) "Read once, for the start value";
  Modelica.Blocks.Tables.CombiTable1Ds steady(
    table=data.table) "Read during the run";
  Real T(start=first.y_start[1], fixed=true) "Temperature in degC";

equation
  steady.u = if time < 100 then P_start else 300;
  300*der(T) = steady.y[1] - T;
  annotation (experiment(StopTime=400, Tolerance=1e-6));
end HeatedBody;
