program ej1vectores;

const
DIAS = 7;
type
Vector= array [1..DIAS] of integer;

var
minutos_entrenados : Vector;
i: integer;
total_minutos: integer;
promedio: real;
dia_masentreno, dia_menosentreno: integer;
horas, minutos: integer;
diferencia : Integer;
begin
total_minutos:= 0;
for i:= 1 to DIAS do
    begin
    Write('Dia: ',i,' Ingrese los numeros entrenados: ');
    readln(minutos_entrenados[i]);
    total_minutos := total_minutos + minutos_entrenados[i];
    end;

dia_masentreno:= minutos_entrenados[1];
dia_menosentreno:= minutos_entrenados[1];

for i:= 1 to DIAS do
    begin
    if minutos_entrenados[i] > dia_masentreno then
        dia_masentreno := minutos_entrenados[i];

    if minutos_entrenados[i] < dia_menosentreno then
        dia_menosentreno:= minutos_entrenados[i];
    end;
diferencia := dia_masentreno - dia_menosentreno;


promedio := total_minutos / DIAS;

{horas}
horas := total_minutos div 60;
minutos := total_minutos mod 60;


Writeln('Total de minutos entrenados: ',total_minutos);
Writeln('Horas entrenadas: ',horas);
Writeln('Minutos entrenados: ',minutos);
Writeln('Promedio semanal: ',promedio:0:2);
WriteLn('Diferencia de minutos: ',diferencia);
end.
