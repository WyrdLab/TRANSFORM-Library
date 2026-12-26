within TRANSFORM.Math;
function hypergeometric2F1 "Gauss hypergeometric function 2F1(a, b; c; z)"
  //https://en.wikipedia.org/wiki/Hypergeometric_function
  input Real a "First upper parameter";
  input Real b "Second upper parameter";
  input Real c "Lower parameter";
  input Real z "Argument";
  input Integer n=10 "# of terms after the first";
  output Real y "Sum of the series";

protected
  Real term "Current term of the series";
  Real term_last "Term before it";

algorithm
  // The margins of 1e-10 are for inputs that are rounded
  assert(abs(z) < 1 or a < 1e-10 and abs(a - integer(a + 0.5)) < 1e-10 or b < 1e-10 and abs(b - integer(b + 0.5)) < 1e-10
     or abs(z) < 1 + 1e-10 and c > a + b + (if z < 0 then -1 else 0),
    "hypergeometric2F1: the series has no sum for abs(z) > 1, for z = 1 with c <= a + b and for z = -1 with c <= a + b - 1, unless a or b is zero or a negative whole number");

  // term_last: OpenModelica 1.27 differentiates term := term*f(z) with the new value of term in place of the old one
  y :=1;
  term :=1;
  for i in 1:n loop
    // From the term before: the products of (a)_i, (b)_i and i! alone overflow with many terms
    term_last :=term;
    term :=term_last*((a + i - 1)*(b + i - 1)/((c + i - 1)*i)*z);
    y :=y + term;
  end for;

  annotation (smoothOrder=2, Documentation(info="<html>
<p>Gauss hypergeometric function <code>2F1(a, b; c; z)</code>, as the first <code>n + 1</code> terms of its series.</p>
<h4>Equations</h4>
<pre>y = 1 + sum((a)_i*(b)_i/(c)_i*z^i/i! for i in 1:n)</pre>
<p><code>(a)_i</code> is the rising factorial, <a href=\"modelica://TRANSFORM.Math.pochhammer\">pochhammer</a>.</p>
<h4>Assumptions and limits</h4>
<ul>
<li><code>abs(z)</code> must be below 1. The series also has a sum at <code>z = 1</code> if <code>c &gt; a + b</code>, and at <code>z = -1</code> if <code>c &gt; a + b - 1</code>. If <code>a</code> or <code>b</code> is zero or a negative whole number <code>-m</code>, the series ends by itself and <code>z</code> may have any value: give <code>n</code> at least the value <code>m</code>.</li>
<li>The closer <code>abs(z)</code> is to 1, the more terms are needed. For <code>2F1(1, 1; 2; z)</code>, <code>n = 10</code> gives a result that is 0.005 % too small at <code>z = 0.5</code> and 7 % too small at <code>z = 0.9</code>.</li>
<li><code>c</code> must not be zero or a negative whole number: the terms are then divided by zero.</li>
</ul>
</html>"));
end hypergeometric2F1;
