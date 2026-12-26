within TRANSFORM.Math;
function besselI "Modified Bessel function of the first kind, integer order"
  extends TRANSFORM.Icons.Function;
  input Integer n "Order (n >= 0)";
  input Real x "Argument";
  output Real y "I_n(x)";
protected
  Real term "Current term of the series";
  Integer k "Index of the current term";
  constant Real big=2.0^800 "Scale that keeps small terms in the range of numbers";
  Integer m=0 "Times that term and y are multiplied by big, negative: divided";
algorithm
  assert(n >= 0, "besselI: the order n must be >= 0");
  term := 1;
  for j in 1:n loop
    term := term*(abs(x)/2)/j;
    if term < 1/big then
      term := term*big;
      m := m + 1;
    elseif term > big then
      term := term/big;
      m := m - 1;
    end if;
  end for;
  y := term;
  k := 0;
  while abs(term) > 1e-17*abs(y) loop
    k := k + 1;
    term := term*((x/2)^2/(k*(k + n)));
    y := y + term;
    if y > big and m > 0 then
      y := y/big;
      term := term/big;
      m := m - 1;
    end if;
  end while;
  for i in 1:m loop
    y := y/big;
  end for;
  for i in 1:-m loop
    y := y*big;
  end for;
  // I_n(-x) = (-1)^n*I_n(x)
  if x < 0 and mod(n, 2) == 1 then
    y := -y;
  end if;
  annotation (derivative=besselI_der, Documentation(info="<html>
<p>Returns the modified Bessel function of the first kind, I_n(x), for integer order n &ge; 0 and any real x, with I_n(-x) = (-1)^n I_n(x). It sums the power series (Abramowitz and Stegun, Handbook of Mathematical Functions, chapter 9, equation 9.6.10) until a term is below 1e-17 of the sum.</p>
<h4>Assumptions and limits</h4>
<ul>
<li>A negative order stops the run with a message.</li>
<li>The function grows with <code>exp(abs(x))</code>. For the order 0 the result is infinite above <code>abs(x) = 713.9</code>, without a message.</li>
</ul>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Math/besselI.html\">Bessel, gamma and other special functions</a> (web page).</p>
</html>"));
end besselI;
