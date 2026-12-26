within TRANSFORM.Nuclear.ReactorKinetics.Data.Tritium;
record FLiBe "Li-6, Li-7, Be-9 and He-6 of FLiBe salt"
  extends PartialTritium(
    extraPropertiesNames={"Li-6","Li-7","Be-9","He-6"},
    C_nominal=fill(1e14, nC),
    lambdas={0,0,0,log(2)/0.8},
    // Li-6: 148.032 b in all, of which sigmasT makes tritium; sigmasA is the rest
    sigmasA=1e-28*{0.006,0,3.63e-3,0},
    sigmasT=1e-28*{148.026,1e-3,0,0},
    parents=[[0,0,0,1]; [0,0,0,0]; [0,0,0,0]; [0,0,0,0]],
    parentsA=[[0,0,0,0]; [0,0,0,0]; [0,0,0,0]; [0,0,1,0]]);
  annotation (defaultComponentName="data",Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(
        coordinateSystem(preserveAspectRatio=false)),
    Documentation(info="<html>
<p>Substances that form tritium in lithium beryllium fluoride salt (FLiBe):</p>
<ul>
<li>Li-6 makes tritium with 148.026 barn, Li-7 with 0.001 barn.</li>
<li>Be-9 absorbs neutrons with 0.00363 barn and becomes He-6.</li>
<li>He-6 decays to Li-6 with a half-life of 0.8 s.</li>
</ul>
<h4>Assumptions and limits</h4>
<ul>
<li>The cross-sections are averages over the neutron energy and the coolant volume of a pebble bed reactor cooled by FLiBe [Stempien2015]. They are not values for 2200 m/s, for which Li-6 has about 940 barn. For another reactor, enter its own.</li>
<li>The amounts of lithium and beryllium are not part of the record. The kinetics model asks for them.</li>
</ul>
<h4>References</h4>
<p>[Stempien2015] Stempien, J. D. <i>Tritium Transport, Corrosion, and Fuel Performance Modeling in the Fluoride Salt-Cooled High-Temperature Reactor (FHR)</i>, Table 2.1. PhD thesis, Massachusetts Institute of Technology, 2015.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Nuclear/ReactorKinetics/Data/Tritium/FLiBe.html\">Fission products and tritium in flowing salt</a> (web page).</p>
</html>"));
end FLiBe;
