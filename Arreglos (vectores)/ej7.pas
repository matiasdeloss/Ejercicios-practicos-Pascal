program ej7;

const
MAXIMO = 10;

type
Vector= array [1..MAXIMO] of integer;
var
num: Vector;
i: integer;
contador_mayores: integer;
contador: integer;
valor: integer;

begin
contador_mayores:= 0;
contador:= 0;

Write('Ingrese el primer numero: ');
ReadLn(valor);

while (valor <> 0) and (contador < MAXIMO) do
    begin
        contador := contador+1;
        num[contador] := valor;

        if valor > 10 then
            contador_mayores := contador_mayores +1;
        if contador < MAXIMO then
            begin
                Write('Ingrese un numero (o 0 para terminar): ');
                readln(valor);
            end;

        end;

if contador >= 1 then
    for i:= 1 to contador do
    begin
        WriteLn('Numeros cargados: ',num[i]);
    end
        else
        WriteLn('No se agregaron numeros');
WriteLn('Los numeros mayores a 10 son: ',contador_mayores)

end.