program ej2p3;

const
FILAS= 3;
COLUMNAS = 3;
type
Matriz = array [1..FILAS, 1..COLUMNAS] of integer;
var
tabla : matriz;
f,c : integer;
pares : integer;
suma_diag: integer;
begin
pares := 0;
for f:= 1 to FILAS do
    begin
        for c:= 1 to filas do
        begin
        Write('Ingrese un num para fila: ',f, ' col: ',c, ': ');
        readln(tabla[f,c]);
        if (tabla[f, c] mod 2) = 0 then
            pares:= pares +1;
        end;
    end;
for f:= 1 to FILAS do
    begin
        for c:= 1 to filas do
        Write(tabla[f,c]:4);
    Writeln;
    end;

{diagonal principal}
suma_diag:= 0;
for f:= 1 to FILAS do
    begin
        Write(tabla[f,f]);
        suma_diag := suma_diag + tabla[f, f];
    end;
    
WriteLn;
Write('Suma de la diagonal: ',suma_diag);
WriteLn;
Writeln('Canditad de pares: ',pares);
end.