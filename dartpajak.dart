/// Menghitung pajak tahunan berdasarkan gaji bulanan.
double hitungPajak(double gajiBulanan) {
  const double ptkp = 54000000; // Penghasilan Tidak Kena Pajak (per tahun)
  double pkp = (gajiBulanan * 12) - ptkp;

  if (pkp <= 0) return 0;

  double pajak = 0;

  // Lapisan pajak progresif (PMK 112/PMK.03/2022)
  if (pkp > 5000000000) {
    pajak += (pkp - 5000000000) * 0.35;
    pkp = 5000000000;
  }
  if (pkp > 500000000) {
    pajak += (pkp - 500000000) * 0.30;
    pkp = 500000000;
  }
  if (pkp > 250000000) {
    pajak += (pkp - 250000000) * 0.25;
    pkp = 250000000;
  }
  if (pkp > 60000000) {
    pajak += (pkp - 60000000) * 0.15;
    pkp = 60000000;
  }
  pajak += pkp * 0.05;

  return pajak;
}

void main() {
  //Masukkan gaji bulanan di sini 
  double gajiBulanan = 15000000; // Contoh Rp 15.000.000 per bulan
  double pajakTahunan = hitungPajak(gajiBulanan);

  print("\n--- Ringkasan Perhitungan Pajak ---");
  print("Gaji bulanan Anda  : Rp ${gajiBulanan.toStringAsFixed(0)}");
  print("Pajak tahunan Anda : Rp ${pajakTahunan.toStringAsFixed(0)}");
}
