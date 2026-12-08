program Soal2;
var
  nilai : array[1..50] of integer;
  rata : real;
  max, min, n, i : integer;
  total : longint;
begin
  repeat
    write('Masukkan Banyak Mahasiswa: ');
    readln(n);
  until(n >= 1) and (n <= 50);

  total := 0;
  for i := 1 to n do
    begin
      write('Nilai Siswa Ke-', i, ': ');
      readln(nilai[i]);
      total := total + nilai[i];
    end;

  max := nilai[1];
  min := nilai[1];
  rata := total/n;

  for i := 1 to n do
    begin
      if nilai[i] > max then
        max := nilai[i];
      if nilai[i] < min then
        min := nilai[i]
    end;

  writeln('Rata-rata kelas: ', rata:0:2);
  writeln('Nilai tertinggi: ', max);
  writeln('Nilai terendah: ', min);
end.
