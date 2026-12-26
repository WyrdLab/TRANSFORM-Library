within TRANSFORM.PeriodicTable;
record SimpleTable "Atomic number, symbol, name and molar mass of the elements"
  constant Integer z[:]={1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,
      23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,
      48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,64,65,66,67,68,69,70,71,72,
      73,74,75,76,77,78,79,80,81,82,83,84,85,86,87,88,89,90,91,92,93,94,95,96,97,
      98,99,100,101,102,103,104,105,106,107,108,109,110,111,112}
    "Atomic number";
  constant String symbol[:]={"H","He","Li","Be","B","C","N","O","F","Ne","Na","Mg","Al","Si",
      "P","S","Cl","Ar","K","Ca","Sc","Ti","V","Cr","Mn","Fe","Co","Ni","Cu","Zn","Ga","Ge",
      "As","Se","Br","Kr","Rb","Sr","Y","Zr","Nb","Mo","Tc","Ru","Rh","Pd","Ag","Cd","In",
      "Sn","Sb","Te","I","Xe","Cs","Ba","La","Ce","Pr","Nd","Pm","Sm","Eu","Gd","Tb","Dy",
      "Ho","Er","Tm","Yb","Lu","Hf","Ta","W","Re","Os","Ir","Pt","Au","Hg","Tl","Pb","Bi",
      "Po","At","Rn","Fr","Ra","Ac","Th","Pa","U","Np","Pu","Am","Cm","Bk","Cf","Es","Fm",
      "Md","No","Lr","Rf","Db","Sg","Bh","Hs","Mt","Ds","Rg","Cn"}
    "Element symbol";
  constant String name[:]={"hydrogen","helium","lithium","beryllium","boron","carbon","nitrogen",
      "oxygen","fluorine","neon","sodium","magnesium","aluminum","silicon","phosphorus","sulfur",
      "chlorine","argon","potassium","calcium","scandium","titanium","vanadium","chromium",
      "manganese","iron","cobalt","nickel","copper","zinc","gallium","germanium","arsenic",
      "selenium","bromine","krypton","rubidium","strontium","yttrium","zirconium","niobium",
      "molybdenum","technetium","ruthenium","rhodium","palladium","silver","cadmium","indium",
      "tin","antimony","tellurium","iodine","xenon","cesium","barium","lanthanum","cerium",
      "praseodymium","neodymium","promethium","samarium","europium","gadolinium","terbium",
      "dysprosium","holmium","erbium","thulium","ytterbium","lutetium","hafnium","tantalum",
      "tungsten","rhenium","osmium","iridium","platinum","gold","mercury","thallium","lead",
      "bismuth","polonium","astatine","radon","francium","radium","actinium","thorium","protactinium",
      "uranium","neptunium","plutonium","americium","curium","berkelium","californium","einsteinium",
      "fermium","mendelevium","nobelium","lawrencium","rutherfordium","dubnium","seaborgium",
      "bohrium","hassium","meitnerium","darmstadtium","roentgenium","copernicium"}
    "Element name";
  constant Integer isotopesNatural[:]={2,2,2,1,2,2,2,3,1,3,1,3,1,3,1,4,2,3,3,6,
      1,5,2,4,1,4,1,5,2,5,2,5,1,6,2,6,2,4,1,5,1,7,0,7,1,6,2,8,2,10,2,8,1,9,1,7,2,
      4,1,7,0,7,2,7,1,7,1,6,1,7,2,6,2,5,2,7,2,6,1,7,2,4,1,0,0,0,0,0,0,1,1,3,0,0,
      0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0} "Naturally occuring isotopes";
  constant SI.MolarMass MM[:]={0.00100794,0.004002602,0.006941,0.009012182,0.010811,
      0.0120107,0.0140067,0.0159994,0.0189984032,0.0201797,0.02298976928,0.024305,
      0.0269815386,0.0280855,0.030973762,0.032065,0.035453,0.039948,0.0390983,0.040078,
      0.044955912,0.047867,0.0509415,0.0519961,0.054938045,0.055845,0.058933195,0.0586934,
      0.063546,0.06538,0.069723,0.07263,0.0749216,0.078971,0.079904,0.083798,0.0854678,
      0.08762,0.08890585,0.091224,0.09290638,0.09595,999,0.10107,0.1029055,0.10642,
      0.1078682,0.112411,0.114818,0.11871,0.12176,0.1276,0.12690447,0.131293,0.1329054519,
      0.137327,0.13890547,0.140116,0.14090765,0.144242,999,0.15036,0.151964,0.15725,
      0.15892535,0.1625,0.16493032,0.167259,0.16893421,0.17304,0.174967,0.17849,
      0.18094788,0.18384,0.186207,0.19023,0.192217,0.195084,0.196966569,0.20059,0.2043833,
      0.2072,0.2089804,999,999,999,999,999,999,0.23203806,0.23103588,0.23802891,999,999,
      999,999,999,999,999,999,999,999,999,999,999,999,999,999,999,999,999,999} "Molar mass";
  annotation (Documentation(info="<html>
<p>Data of the elements from hydrogen to copernicium as arrays. The place in each array is the atomic number.</p>
<p>Elements without a standard atomic weight (Tc, Pm, Po to Ac, Np to Cn) have the placeholder 999 kg/mol.</p>
<p>Source, inside cover of:</p>
<p>Baum EM, Ernesti MC, Knox HD, Miller TR, Watson AM (2009) Chart of the Nuclides: Nuclides and Isotopes 17th Edition, Seventeenth. Bechtel Marine Propulsion Corporation</p>
<p>Molar masses: standard atomic weights of 2005, Wieser ME (2006) Pure and Applied Chemistry 78:2051-2066. For Zn, Ge, Se and Mo, whose values were revised since by more than their uncertainty: standard atomic weights of 2021, Commission on Isotopic Abundances and Atomic Weights, https://www.ciaaw.org/atomic-weights.htm.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/PeriodicTable/SimpleTable.html\">Periodic table and molar masses</a> (web page).</p>
</html>"));
end SimpleTable;
