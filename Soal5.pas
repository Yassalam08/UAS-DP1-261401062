program Soal5;
function HitungFaktorial(n : integer) : longint;
begin
  if (n = 0) or (n = 1) then
    HitungFaktorial := 1
  else
    HitungFaktorial := n * HitungFaktorial(n - 1);
end;

procedure Faktorial;
var
  n : integer;
begin
  write('Masukkan Nilai: ');
  readln(n);
  writeln('Hasil Faktorial: ', HitungFaktorial(n));
  writeln;
end;

procedure gangen;
var
  n : integer;
begin
  write('Masukkan Nilai: ');
  readln(n);
  if n mod 2 = 0 then
    writeln('Nilai Genap')
  else
    writeln('Nilai Ganjil');
  writeln;
end;

procedure rata;
var
  n, i, nilai : integer;
  rerata : real;
begin
  write('Masukkan Banyak Nilai: ');
  readln(n);
  rerata := 0;
  for i := 1 to n do
    begin
      write('Masukkan Nilai Ke-', i, ': ');
      readln(nilai);
      rerata := rerata + nilai;
    end;
  rerata := rerata/n;
  writeln('Rata-rata = ', rerata:0:2);
  writeln;
end;

var
  pilih : integer;
begin
  repeat
    writeln('=== MENU ===');
    writeln('1. Hitung Faktorial N');
    writeln('2. Cek Bilangan Ganjil/Genap');
    writeln('3. Hitung Rata-rata Nilai');
    writeln('4. Keluar');
    write('Pilih: ');
    readln(pilih);
    case pilih of
      1 : Faktorial;
      2 : gangen;
      3 : rata;
      4 : writeln('Terima kasih');
    else
      writeln('Pilihan tidak valid');
    end;
  until pilih = 4;
end.
