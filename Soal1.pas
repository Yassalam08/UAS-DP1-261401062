program Soal1;
var
  n, i, j, k : integer;
begin
  repeat
    write('Masukkan N: ');
    readln(n);
  until (n >= 1) and (n <= 120);

  for i := 1 to n do
  begin
      for j := 1 to i do
        begin
          write('1');
          for k := 1 to 1 do
            write('0');
        end;
    writeln;
  end;
end.
