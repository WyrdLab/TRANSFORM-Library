within TRANSFORM.Math.ComplexMath;
function csqrt
  "Square root of a real number of any sign, as a complex number"
  input Real x "Real number, of any sign";
  output Complex y "Square root";
algorithm
  if x < 0 then
    y :=Complex(0, sqrt(abs(x)));
  else
    y :=Complex(sqrt(x), 0);
  end if;
  annotation (Documentation(info="<html>
<p>Square root of a real number: <code>sqrt(x)</code> as the real part for a positive <code>x</code>, <code>sqrt(-x)</code> as the imaginary part for a negative one.</p>
</html>"));
end csqrt;
