program ej6;

const
CANTIDAD = 5;

type
Vector = array [1..CANTIDAD] of integer;

var
numeros: Vector;

procedure cargar(var v: Vector);
var
i: integer;

begin
    for i:= 1 to CANTIDAD do
        begin
        write(i, ' - Introduce un numero: ');
        readln(v[i]);
        end;
end;

procedure mostrar(v: Vector);
var
i: integer;

begin
    for i:= 1 to CANTIDAD do
        WriteLn(v[i]);
end;

function calcular_promedio(v: Vector): real;
var
i, suma: integer;
begin
    suma := 0;
    for i:= 1 to CANTIDAD do
        suma := suma + v[i];

    calcular_promedio := suma / CANTIDAD;

end;
begin
    cargar(numeros);
    mostrar(numeros);
    WriteLn('El promedio es: ', calcular_promedio(numeros):0:2);
end.