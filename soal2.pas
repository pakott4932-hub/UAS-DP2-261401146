program Soal2_OmzetHarian;
uses crt;

var
  omzet: array[1..30] of longint;
  N, i: integer;
  total, maxOmzet: longint;
  rataRata: real;

begin
  clrscr;
  repeat
    write('Masukkan jumlah hari N (1..30): ');
    readln(N);
  until (N >= 1) and (N <= 30);

  total := 0;
  for i := 1 to N do
  begin
    write('Omzet hari ke-', i, ': Rp');
    readln(omzet[i]);
    total := total + omzet[i];

    if (i = 1) or (omzet[i] > maxOmzet) then
      maxOmzet := omzet[i];
  end;

  rataRata := total / N;

  writeln;
  writeln('Total Omzet Keseluruhan : Rp', total);
  writeln('Rata-rata Omzet Harian  : Rp', rataRata:0:2);
  writeln('Omzet Tertinggi         : Rp', maxOmzet);
  readln;
end.