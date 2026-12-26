within TRANSFORM.Math;
function exists
  "Return true or false for if element is found in the vector"
  extends Modelica.Icons.Function;
  input Real e "Search for e";
  input Real v[:] "Real vector";
  input Real eps(min=0) = 0
    "Element e is equal to a element v[i] of vector v if abs(e-v[i]) <= eps";
  output Boolean result "=true if e in v else false";
protected
  Integer i;
algorithm
  result := false;
  i := 1;

  while i <= size(v, 1) and result == false loop
    if abs(v[i] - e) <= eps then
      result := true;
    else
      i := i + 1;
    end if;
  end while;

  annotation (Documentation(info="<html>
<p>Tells whether a value is in a vector. Two numbers count as equal if they differ by not more than <code>eps</code>.</p>
<p>For <code>v = {1,2,3}</code>: <code>exists(2, v)</code> is true, <code>exists(3.01, v)</code> is false and <code>exists(3.01, v, eps=0.1)</code> is true.</p>
<h4>Assumptions and limits</h4>
<ul>
<li>With the default <code>eps = 0</code> a calculated number is often not found, because of its rounding.</li>
</ul>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Math/exists.html\">Functions for arrays and test sequences</a> (web page).</p>
</html>"));
end exists;
