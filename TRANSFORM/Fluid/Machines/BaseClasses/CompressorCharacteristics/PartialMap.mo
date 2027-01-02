within TRANSFORM.Fluid.Machines.BaseClasses.CompressorCharacteristics;
partial record PartialMap "Base of performance maps of compressors"
  extends TRANSFORM.Icons.Record;
  parameter Real N[:] "Corrected speed of each speed line, rising, in any unit";
  parameter Real m_flow[size(N, 1),:] "Corrected mass flow rate in any unit; rows: speed lines, columns: from surge to choke";
  parameter Real p_ratio[size(N, 1),size(m_flow, 2)] "Outlet to inlet pressure ratio";
  parameter SI.Efficiency eta_is[size(N, 1),size(m_flow, 2)] "Isentropic efficiency";
  parameter Integer i_nominal(min=1) "Row of the nominal point";
  parameter Integer j_nominal(min=1) "Column of the nominal point";
  parameter Real gamma(min=1)=1.4 "Ratio of the heat capacities of the gas the map was made with";
  annotation (Documentation(info="<html>
<p>The performance map of a compressor as it is published: corrected mass flow rate, pressure ratio and isentropic efficiency along lines of constant corrected speed. <code>Compressor</code> uses it relative to its nominal point, so the units do not matter and one map serves machines of other sizes.</p>
<h4>Use</h4>
<ul>
<li>For a map of your own, extend this record and give the three tables. Each row is a speed line, with the same number of points from surge (first column) to choke (last column). Points of the same column lie on a line beside the surge line. End each line where its pressure ratio is still above 1.</li>
<li><code>i_nominal</code> and <code>j_nominal</code> name the point of the tables that is the nominal point of the compressor.</li>
</ul>
</html>"));
end PartialMap;
