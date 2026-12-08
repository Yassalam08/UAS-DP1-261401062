program Soal4;
type
  TMahasiswa = record
    nama, nim : string;
    tugas, uas, nilaiakhir : real;
  end;
var
  mhs : array[1..30] of TMahasiswa;
  n, i : integer;
begin
  repeat
    write('Masukkan Banyak Mahasiswa: ');
    readln(n);
  until (n >= 1) and (n <= 30);
  
  for i := 1 to n do
    with mhs[i] do
    begin
      writeln('Mahasiswa Ke-', i);
      write('Masukkan NIM: ');
      readln(nim);
      write('Masukkan Nama: ');
      readln(nama);
      write('Masukkan Nilai Tugas: ');
      readln(tugas);
      write('Masukkan Nilai UAS: ');
      readln(uas);
      nilaiakhir := (tugas*40/100) + (uas*60/100);
      writeln;
    end;

  for i := 1 to n do
    with mhs[i] do
    begin
      writeln('Mahasiswa Ke-', i);
      writeln('Nilai Akhir: ', nilaiakhir:0:2);
      if nilaiakhir >= 65 then
        writeln('Status: LULUS')
      else
        writeln('Status: Tidak LULUS');
    end;
end.
