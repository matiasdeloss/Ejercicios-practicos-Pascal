program ej1p2;

{vectores}
const
MAX_DORSALES = 8;

type
Vector = array [1..MAX_DORSALES] of integer;
var
lista: Vector;
contador : integer;
carga_dorsal: integer;
i: integer;
dorsal_eliminar : integer;
j: integer;
encontrado : Boolean;
begin
contador := 0;
Write('ingrese el primer dorsal: ');
readln(carga_dorsal);

while (carga_dorsal <> 0) and (contador < MAX_DORSALES) do
    begin
    contador:= contador+1;
    lista[contador] := carga_dorsal;
    if contador < MAX_DORSALES then
        begin
        Write('ingrese dorsal (0 para salir): ');
        readln(carga_dorsal);
        end;
        
    end;

if contador = 0 then
    WriteLn('Lista vacia');

Write('Ingrese un dorsal a eliminar:');
readln(dorsal_eliminar);

encontrado := false;
i := 1;

while ( i <= contador) and ( encontrado = false) do
    begin
    if dorsal_eliminar = lista[i] then
        encontrado := true
        else
        i:= i+1;
    end;
if encontrado = True then
    begin
    for j := i to contador -1 do
        lista[j] := lista[j+1];
    contador := contador-1
    end
    else
    Write('No existe');

Writeln('Lista de dorsales: ');
for i:= 1 to contador do
    Writeln(lista[i]);
end.