program Soal3_SubprogramKasir;
uses crt;

var
  namaBrg: string;
  totalBelanja, besarDiskon: longint;

function HitungDiskon(total: longint): longint;
begin
  if total >= 200000 then
    HitungDiskon := total div 10
  else
    HitungDiskon := 0;
end;

procedure CetakStruk(namaBarang: string; total, diskon: longint);
var
  totalAkhir: longint;
begin
  totalAkhir := total - diskon;
  writeln;
  writeln('--- STRUK PEMBAYARAN ---');
  writeln('Nama Barang  : ', namaBarang);
  writeln('Total Awal   : Rp', total);
  writeln('Diskon       : Rp', diskon);
  writeln('Total Akhir  : Rp', totalAkhir);
end;

begin
  clrscr;
  write('Masukkan Nama Barang  : ');
  readln(namaBrg);
  write('Masukkan Total Harga  : Rp');
  readln(totalBelanja);

  besarDiskon := HitungDiskon(totalBelanja);
  CetakStruk(namaBrg, totalBelanja, besarDiskon);
  readln;
end.