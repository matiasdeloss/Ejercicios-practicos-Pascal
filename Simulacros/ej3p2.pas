program ej3p2;

const
MAX_PAQUETES = 8;
type
Pturisticos = record
    codigo: integer;
    destino: String[30];
    dias: integer;
    precio : real;
    end;
Listaviajes = array [1..MAX_PAQUETES] of Pturisticos;
var
viajes : Listaviajes;
contador,i : integer;
codigo_ingreso: integer;
mas_caro: real;
destino_caro : String[30];
codigo_buscado : integer;
encontrado : Boolean;
cant_nuevadias : integer;
begin

Write('Ingrese el codigo: ');
readln(codigo_ingreso);
contador:= 0;
i:= 1;
while (codigo_ingreso <> 0) and (contador < MAX_PAQUETES) do
    begin
        contador := contador+1;
        viajes[contador].codigo := codigo_ingreso;
        Write('Ingrese el destino: ');
        readln(viajes[contador].destino);
        Write('Ingrese los dias: ');
        readln(viajes[contador].dias);
        Write('Ingrese precio: ');
        readln(viajes[contador].precio);

    if contador < MAX_PAQUETES then
        begin
        Write('Ingrese el codigo (0 para salir): ');
        readln(codigo_ingreso);
        end;
    end;
if contador = 0 then 
    WriteLn('No se cargaron paquetes')
    else
    for i := 1 to contador do
        Write('Codigo: ',viajes[i].codigo, ' Destino: ',viajes[i].destino, ' Dias: ',viajes[i].dias,
        ' Precio: ',viajes[i].precio:0:2);

{mas caro}
mas_caro := viajes[1].precio;
destino_caro := viajes[1].destino;

for i:= 1 to contador do
    begin
    if viajes[i].precio > mas_caro then
        begin
        mas_caro := viajes[i].precio;
        destino_caro := viajes[i].destino;
        end;

    end;
WriteLn('Precio mas caro: ',mas_caro:0:2, 'Destino: ',destino_caro);

{codigo a buscar}


Write('Ingrese un codigo a buscar: ');
readln(codigo_buscado);

i := 1;
encontrado:= false;

while (i<= contador) and (not encontrado) do
    begin
    if codigo_buscado = viajes[i].codigo then
        encontrado := true
    else
        i := i + 1;
    end;
if encontrado = true then
    begin
    Write('ingrese cantidad nueva de dias: ');
    readln(cant_nuevadias);
    viajes[i].dias := cant_nuevadias;

    Write('Codigo: ',viajes[i].codigo, ' Destino: ',viajes[i].destino, ' Dias: ',viajes[i].dias,
    ' Precio: ',viajes[i].precio:0:2);
    end
    
    else
    Write('No encontrado');





end.