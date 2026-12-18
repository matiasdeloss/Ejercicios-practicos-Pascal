program ej1p3;

const
MAXIMO= 5;
type
VectorA = array [1..MAXIMO] of integer;
VectorB = array [1..MAXIMO] of integer;
Vectorc = array [1..MAXIMO] of integer;
var
lista1 : VectorA;
lista2: VectorB;
lista3: Vectorc;
i: integer;
num: integer;

begin
for i:= 1 to MAXIMO Do
    begin
    Write('Ingresa un numero para la primer lista: ');
    Readln(num);
    lista1[i] := num;
    end;

for i:= 1 to MAXIMO Do
    begin
    Write('Ingresa un numero para la segunda lista: ');
    Readln(num);
    lista2[i] := num;
    end;

Writeln('Primera lista: ');
for i:= 1 to MAXIMO do
    Write(lista1[i]);
    
Writeln('Segunda lista: ');
for i:= 1 to MAXIMO do
    Write(lista2[i]);

for i:= 1 to MAXIMO do
    if lista1[i] > lista2[i] then
        lista3[i] := lista1[i]
        else
        lista3[i] := lista2[i];

Writeln('Tercera lista: ');
for i := 1 to MAXIMO do 
    Write(lista3[i], ' ');
end.

