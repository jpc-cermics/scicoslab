 // calculation of PV module parameters
 // limitation: constant temperature
Ns = round(Voc / 0.61); // default number of cells in series
Vt = 26e-3; // thermal voltage
G = Isc / 1000; // irradiation to short-circuit current gain
Vmpc = Vr / Ns; // cell voltage at rated Pmax
Vocc = Voc / Ns; // cell open-circuit voltage
Rmpp = Vmpc / Ir; // cell load resistance at Pmax
 //
Rp = 100 * Vocc / Isc; // initial value for Rp
Vdm = Vocc; // initial value for Vdm
 //
 // iterative solution for model parameters: Io, Rs, Rp
for 
  i = 1: 10
   //
  Idm = Isc - Ir - Vdm / Rp; // pn-junction (diode) current at MPP
  Io = (Isc - Vocc / Rp) / (exp(Vocc / Vt) - 1);
   // pn-junction reverse saturation current
  Vdm = Vt * log(Idm / Io + 1); // pn-junction (diode) voltage at MPP
  Rs = (Vdm - Vmpc) / Ir; // cell series resistance
  Rd = (Rmpp - Rs) * Rp / (Rp - Rmpp + Rs);
   // diode incremental resistance at MPP
  Idm = Vt / Rd; // diode current at MPP based on incremental resistance
  Rp = Vdm / (Isc - Ir - Idm); // cell parallel resistance
   //
end
