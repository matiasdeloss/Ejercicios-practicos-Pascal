program ej2;

const
FILAS= 3;
COLUMNAS = 2;
type
Matriz = array  [1..FILAS, 1..COLUMNAS] of integer;
var
tabla: Matriz;
f,c : integer;
suma_fila : integer;
suma_col : integer;
begin
for f:= 1 to FILAS do
    begin
    for c:= 1 to COLUMNAS do
        begin
        Write('Fila: ',f, ' Columna: ',c, ': ');
        readln(tabla[f,c]);
        end;
    end;

for f:= 1 to FILAS do
    begin
        for c:= 1 to COLUMNAS do
            Write(tabla[f,c]:4);
        WriteLn();
    end;

for f:= 1 to FILAS do
    begin
        suma_fila:= 0;
        for c:= 1 to COLUMNAS do
            suma_fila:= suma_fila + tabla[f,c];
        WriteLn('La suma de la fila ',f, ': ',suma_fila);
    end;
for c := 1 to COLUMNAS do
    begin
      suma_col:= 0;
      for f:= 1 to FILAS do
            suma_col:= suma_col + tabla[f,c];
        WriteLn('La suma de la COLUMNA ',c, ': ',suma_col);
    end;
end.