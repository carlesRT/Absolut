within Absolut.Media.LiBrH2O;
function specificEnthalpy_SSC_TXp_inv
  "Solution temperature as a function of specific enthalpy, water mass fraction and pressure"
  input SpecificEnthalpy h "Specific enthalpy of the solution";
  input MassFraction X_H2O "Water mass fraction in the solution";
  input Modelica.Units.SI.Pressure p "Pressure";
  output Temperature T "Temperature in K of the solution";

algorithm
  T:=temperature(setState_phX(
    p,h,{X_H2O}));

end specificEnthalpy_SSC_TXp_inv;
