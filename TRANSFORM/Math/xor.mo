within TRANSFORM.Math;
function xor "1 where two lists of zeros and ones differ, else 0"
  input Integer x1[:] "First list of zeros and ones";
  input Integer x2[size(x1, 1)] "Second list of zeros and ones";
  output Integer y[size(x1, 1)] "1 where the lists differ, else 0";
protected
  Integer n=size(x1, 1);
algorithm
  for i in 1:n loop
    assert(x1[i] == 1 or x1[i] == 0, "u1 has non-binary (1/0) values");
    assert(x2[i] == 1 or x2[i] == 0, "u2 has non-binary (1/0) values");
  end for;
  for i in 1:n loop
    y[i] := if not x1[i] ==x2 [i] then 1 else 0;
  end for;
  annotation (Documentation(info="<html>
<p>Compares two lists of zeros and ones element by element: 1 where they differ, 0 where they are equal. Any other number stops the run with a message.</p>
<p>For <code>x1 = {1,0,1,0,0}</code> and <code>x2 = {0,1,1,0,1}</code> the result is <code>{1,1,0,0,1}</code>.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Math/xor.html\">Functions for arrays and test sequences</a> (web page).</p>
</html>"));
end xor;
