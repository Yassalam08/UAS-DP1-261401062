program Soal3;
function HitungNilaiAkhir(tugas, uas: real): real;
begin
  HitungNilaiAkhir := (tugas*40/100) + (uas*60/100);
end;

procedure CekKelulusan(nama : string; nilai : real);
begin
  write(nama, ' anda ');
  writeln('Nilai Akhir: ', nilai:0:2);
  if nilai >= 65 then
    writeln('LULUS')
  else
    writeln('Tidak LULUS');
end;

var
  nama : string;
  tugas, uas : real;
begin
  write('Masukkan Nama: ');
  readln(nama);
  write('Masukkan Nilai Tugas: ');
  readln(tugas);
  write('Masukkan Nilai UAS: ');
  readln(uas);

  CekKelulusan(nama, HitungNilaiAkhir(tugas, uas));
end.
