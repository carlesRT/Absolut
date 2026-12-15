within Absolut.Media.LiBrH2O;
function specificGibbsEnergy_TXp_derX_der
  "Time derivative of the Gibbs energy partial derivative with respect to LiBr mass percent"
  input Temperature T "Temperature [K] of the solution";
  input MassFraction X_H2O "Water mass fraction in the solution";
  input Modelica.Units.SI.Pressure p "Pressure in pascals";
  input Real der_T "Temperature difference of the solution";
  input Real der_X_H2O "Derivative of water mass fraction in the solution";
  input Real der_p "Pressure";
  output Real der_gderX "Time derivative of the Gibbs energy partial derivative with respect to LiBr mass percent";
protected
  MassFraction X_LiBr = 1 - X_H2O "LiBr mass fraction in the solution";
  Real pkPa = p/1000 "Pressure in kPa";
  Real der_X_LiBr = -der_X_H2O;
  Real der_pkPa = der_p/1000;

algorithm
  der_gderX:= specificGibbsEnergy_TXp_derX_derT(T,X_H2O,p)*der_T
  + specificGibbsEnergy_TXp_derX_derX(T,X_H2O,p)*(der_X_LiBr*100)
  + specificGibbsEnergy_TXp_derX_derp(T,X_H2O,p)*der_pkPa;
  annotation(smoothOrder = 10);
end specificGibbsEnergy_TXp_derX_der;
