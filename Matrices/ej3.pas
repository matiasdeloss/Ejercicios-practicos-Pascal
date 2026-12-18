program ej3;

const
FILAS = 3;
COLUMNAS = 3;

type
Matriz = Array [1..FILAS, 1..COLUMNAS] of integer;

var
tabla: Matriz;
f,c : integer;
suma_diag: integer;
col_max, fila_max, valor_max : integer;
begin
for f:= 1 to FILAS do
    begin
        for c:= 1 to COLUMNAS do
        begin
            Write('ingrese numero de Fila ',f, ' Col ',c, ': ');
            readln(tabla[f,c]);
        end;
    end;

for f:=1 to FILAS do
    begin
    for c:= 1 to COLUMNAS do
        begin
            Write(tabla[f,c]:4);
        end;
    WriteLn();
    end;

{diagonal principal: }
suma_diag:= 0;
WriteLn('Diagonal principal: ');
for f:= 1 to FILAS do
    begin
    Writeln(tabla[f,f]:4);
    suma_diag:= suma_diag + tabla[f,f];
    end;
Writeln('La suma de su diagonal principal es: ',suma_diag);

{valor maximo y su fila -columna}
valor_max := tabla[1,1];
fila_max := 1;
col_max := 1;

for f:= 1 to FILAS Do
    begin
      for c:= 1 to COLUMNAS do
        begin
        if tabla[f,c] > valor_max then
            begin
            valor_max := tabla[f,c];
            fila_max := f;
            col_max := c;
            end;
        end;
    end;
WriteLn('El valor maximo es: ',valor_max);
WriteLn('Se encuentra en fila: ',fila_max, ' y columna: ',col_max);
end.