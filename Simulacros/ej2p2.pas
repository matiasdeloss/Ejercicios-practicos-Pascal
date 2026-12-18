program ej2p2;

const
FILAS = 3;
COLUMNAS = 3;
type
Matriz = array [1..FILAS, 1..COLUMNAS] of integer;
var
f,c : integer;
tabla : matriz;
suma : integer;
suma_col : integer;
valor_minimo, fila_min, col_min : integer;
begin
for f:= 1 to FILAS do
    begin
        for c:= 1 to COLUMNAS do
            begin
            Write('Ingrese Fila ',f,' Col ',c, ': ');
            ReadLn(tabla[f,c]);
        end;
    end;
{impresion}
for f:= 1 to FILAS do
    begin
    for c:= 1 to COLUMNAS do
        Write(tabla[f,c]:4);
    Writeln;
    end;

suma := 0;
{diagonal principal}
Writeln('Diagonal principal: ');
for f:= 1 to FILAS do
    begin
    Writeln(tabla[f,f]);
    suma:= suma + tabla[f,f];
    end;
Writeln('La suma es: ',suma);

suma_col := 0;
{suma por columna}
for c:= 1 to COLUMNAS do
    begin
    suma_col:= 0;
    for f:= 1 to FILAS do
        suma_col := suma_col +tabla[f,c];
Writeln('La suma de sus columnas es: ',suma_col);
    end;


{valor minimo}
valor_minimo := tabla[1,1];
fila_min := 1;
col_min := 1;
for f:= 1 to FILAS Do
    begin
        for c:= 1 to COLUMNAS do
        begin
        if tabla[f,c] < valor_minimo then
            begin
                valor_minimo := tabla[f,c];
                fila_min := f;
                col_min := c;
            end;
        end;
    end;
Writeln('Valor minimo: ',valor_minimo, ' Esta en fila: ',fila_min, ' col: ',col_min);
end.