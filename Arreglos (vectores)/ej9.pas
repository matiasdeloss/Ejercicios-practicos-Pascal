program ej9;

const
MAXIMO = 10;
type
Vector = array [1..MAXIMO] of integer;
var
lista: Vector;
contador: integer;
num : integer;
i: integer;
numero_buscado,numero_nuevo : integer;
encontrado : Boolean;
begin
contador := 0;

    Write('Ingrese el primer numero: ');
    ReadLn(num);

    while (num > 0 ) and (contador < 10) do
    begin
    contador := contador +1;
    lista[contador] := num;

        if contador < MAXIMO then
            begin
            write('Ingrese un numero (0 para salir): ');
            readln(num);
            end;
    end;
    if contador = 0 then
            Writeln('El vector esta vacio');

Writeln('Lista completa: ');
for i:= 1 to contador do
    Writeln(lista[i]);

Write('Ingrese un numero a buscar: ');
readln(numero_buscado);

i:= 1;
encontrado := false;
while (i <= contador) and (encontrado = false) do
    begin
        if lista[i] = numero_buscado then
            encontrado := True
        else
        i:= i+1;
    end;
    if encontrado = true then
        begin
        Write('Ingrese el nuevo numero: ');
        readln(numero_nuevo);
        lista[i] := numero_nuevo;
        end
        else
        Write('No se encontro el numero');


Write('Lista actualizada: ');
for i:= 1 to contador do
    writeln(lista[i]);

end.