program ej1;

const
FILAS = 2;
COLUMNAS = 3;
type
Matriz = array [1..FILAS, 1..COLUMNAS] of integer;
var
tabla: Matriz;
f,c :integer;
suma: integer;

begin
suma := 0;
for f:= 1 to FILAS do
    begin
    for c:= 1 to COLUMNAS do
        begin
        Write('Fila ', f, ', Columna ', c, ': ');
        readln(tabla[f,c]);
        suma := suma + tabla[f,c];
        end;
    end;
for f:= 1 to FILAS do
    begin
    for c:= 1 to COLUMNAS do
        Write(tabla[f,c]:4);
    WriteLn;
    end;

Write('La suma total es: ',suma);
end.