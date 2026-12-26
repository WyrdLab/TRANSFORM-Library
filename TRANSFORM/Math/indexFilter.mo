within TRANSFORM.Math;
function indexFilter "Elements of a list that are, or are not, in a second list"
  input Integer[:] source "List to select from";
  input Integer[:] target "Elements to look for";
  input Boolean contained = true "= true for the elements that are in target, false for the others";
  output Integer[if contained then size(target,1) else size(source,1)-size(target,1)] result "Selected elements of source";
protected
  Integer nS = size(source,1);
  Integer nT = size(target,1);
  Integer j = 0;
  Integer val;
  Integer n "# of times an element of target is in source";
  constant String message="indexFilter: every element of target must be in source, and none twice";
algorithm
  assert(nS>nT,"source array must be larger than target array");
  for i in 1:nT loop
    n := 0;
    for k in 1:nS loop
      if source[k] == target[i] then
        n := n + 1;
      end if;
    end for;
    assert(n == 1, message);
  end for;
  for i in 1:nS loop
    val := Modelica.Math.Vectors.find(source[i], target);
    if contained then
      if val > 0 then
        j := j + 1;
        assert(j <= size(result, 1), message);
        result[j] :=source[i];
      end if;
    else
      if val == 0 then
        j := j + 1;
        assert(j <= size(result, 1), message);
        result[j] :=source[i];
      end if;
    end if;
  end for;
  assert(j == size(result, 1), message);
  annotation (Documentation(info="<html>
<p>Elements of <code>source</code> that are in <code>target</code>, or with <code>contained = false</code> those that are not, in the order of <code>source</code>.</p>
<p>For <code>source = {1,2,4,8,3}</code> and <code>target = {3,1,8}</code> the result is <code>{1,8,3}</code>, and <code>{2,4}</code> with <code>contained = false</code>.</p>
<h4>Assumptions and limits</h4>
<ul>
<li>Every element of <code>target</code> must be in <code>source</code>, and none may be there twice: the length of the result follows from the lengths of the two lists alone.</li>
<li><code>source</code> must be longer than <code>target</code>.</li>
</ul>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Math/indexFilter.html\">Functions for arrays and test sequences</a> (web page).</p>
</html>"));
end indexFilter;
