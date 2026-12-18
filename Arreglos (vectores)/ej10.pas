program ej10;

const
MAXIMO=10;

type
Vector= array [1..MAXIMO] of integer;
var
lista: Vector;
num: Integer;
contador,i : integer;
j: integer;
num_eliminar: integer;
encontrado: Boolean;
begin
contador := 0;

Write('Ingrese el primer numero: ');
readln(num);

while (num <> 0) and (contador < MAXIMO) do
    begin
    contador:= contador+1;
    lista[contador] := num;

    if contador < MAXIMO then
        begin
        Write('Ingrese otro numero: (0 para salir): ');
        readln(num);
        end;
    end;

if contador = 0 then
    WriteLn('La lista esta vacia');

if contador > 0 then
Writeln('Lista completa: ');
    for i:= 1 to contador do
        WriteLn(lista[i]);

i:= 0;
encontrado := false;

Write('Ingrese un numero a eliminar: ');
readln(num_eliminar);

while (i<= contador) and (encontrado= false) do
    if lista[i] = num_eliminar then
        encontrado := True
        else
        i:= i+1;
    
    if encontrado = true then
        begin
        for j := i to contador -1 do
            lista[j] := lista[j+1];
            contador := contador -1
        end;
        
if contador > 0 then
Writeln('Lista actualizada: ');
    for i:= 1 to contador do
        WriteLn(lista[i]);
    
end.