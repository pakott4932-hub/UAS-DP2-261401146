program KalkulatorSederhana;
uses crt;

var
  pilihan: integer;
  a, b, hasil: real;
  ulang: char;
  x, y: integer;

begin
  clrscr;

  repeat
    writeln('===== KALKULATOR SEDERHANA =====');
    writeln('1. Penjumlahan');
    writeln('2. Pengurangan');
    writeln('3. Perkalian');
    writeln('4. Pembagian Real');
    writeln('5. DIV dan MOD');
    writeln('================================');
    write('Pilih operasi (1-5): ');
    readln(pilihan);

    case pilihan of
      1:
        begin
          write('Masukkan angka pertama: ');
          readln(a);
          write('Masukkan angka kedua: ');
          readln(b);

          hasil := a + b;
          writeln('Hasil penjumlahan = ', hasil:0:2);
        end;

      2:
        begin
          write('Masukkan angka pertama: ');
          readln(a);
          write('Masukkan angka kedua: ');
          readln(b);

          hasil := a - b;
          writeln('Hasil pengurangan = ', hasil:0:2);
        end;

      3:
        begin
          write('Masukkan angka pertama: ');
          readln(a);
          write('Masukkan angka kedua: ');
          readln(b);

          hasil := a * b;
          writeln('Hasil perkalian = ', hasil:0:2);
        end;

      4:
        begin
          write('Masukkan angka pertama: ');
          readln(a);
          write('Masukkan angka kedua: ');
          readln(b);

          if b <> 0 then
          begin
            hasil := a / b;
            writeln('Hasil pembagian = ', hasil:0:2);
          end
          else
            writeln('Error! Pembagian dengan nol tidak diperbolehkan.');
        end;

      5:
        begin
          write('Masukkan bilangan bulat pertama: ');
          readln(x);
          write('Masukkan bilangan bulat kedua: ');
          readln(y);

          if y <> 0 then
          begin
            writeln('Hasil DIV = ', x div y);
            writeln('Hasil MOD = ', x mod y);
          end
          else
            writeln('Error! DIV dan MOD dengan nol tidak diperbolehkan.');
        end;

    else
      writeln('Pilihan tidak valid! Pilih angka 1 sampai 5.');
    end;

    writeln;
    write('Apakah ingin melakukan perhitungan lagi? (Y/T): ');
    readln(ulang);
    writeln;

  until (ulang = 'T') or (ulang = 't');

  writeln('Terima kasih telah menggunakan kalkulator!');
  readln;
end.