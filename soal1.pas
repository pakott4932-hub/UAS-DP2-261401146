program validasi;

var 
    N, i, j: integer;

begin
    repeat
        write('Masukkan panjang sisi N(3<=N<=20): ');
        readln(N);
    until (N >= 3) and (N <= 20);

    writeln;
    for i := 1 to N do
    begin
        for j := 1 to N do
        begin
            if (i=1) or (N=i) or (j=1) or (j=N) then
             write('*')
            else
             write('-');
        end;
        writeln;
        readln;
    end;
end.
