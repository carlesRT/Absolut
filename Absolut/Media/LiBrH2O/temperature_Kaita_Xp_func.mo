within Absolut.Media.LiBrH2O;
function temperature_Kaita_Xp_func
  "Residual for solution equilibrium temperature at a given water mass fraction and pressure"
  extends Modelica.Math.Nonlinear.Interfaces.partialScalarFunction;
    //Based on SSC
  input MassFraction X_H2O "Water mass fraction in the solution";
  input Modelica.Units.SI.Pressure p "Saturated pressure of the solution";

algorithm
  y := Absolut.Media.LiBrH2O.References.saturationPressure_Kaita_TX(u, X_H2O)
     - p;

end temperature_Kaita_Xp_func;
