within TRANSFORM.Fluid.Machines.BaseClasses.CompressorCharacteristics;
function falling "Values that fall by at least a given step along each row"
  extends TRANSFORM.Icons.Function;
  input Real u[:,:] "Values";
  input Real step(min=0) "Smallest fall from one column to the next";
  output Real y[size(u, 1),size(u, 2)] "u, raised where it falls by less than step";
algorithm
  y := u;
  for i in 1:size(u, 1) loop
    for j in size(u, 2) - 1:-1:1 loop
      y[i, j] := max(u[i, j], y[i, j + 1] + step);
    end for;
  end for;
  annotation (Documentation(info="<html>
<p>Raises values of a table so that each row falls from the first column to the last. The pressure rise of a compressor at constant speed then belongs to one mass flow rate only.</p>
</html>"));
end falling;
